# 构建时给文章和页面准备的派生数据（标签详情页、日历页、周报与实测页共用）。
#
# 生成阶段（Generator，渲染前）：
#   post.data["day"]       文件名里的日期 YYYY-MM-DD（front matter 带 -0800 时区，换算后会差一天）
#   post.data["weekday"]   周一…周日
#   post.data["kind"]      daily / weekly / review；post.data["kind_label"] 日报 / 周报 / 实测
#   site.data["calendar"]  按月的日历格子，新的月份在前
#   site.data["tag_related"][tag]  常一起出现的标签 [[name, count], ...]
#   post.data["section_tags"]  每个 ### 下一行 {: data-tags="a b"} 的标签（日报，wechat_daily/section_tags.py 写入）
#   post.data["top_tags"]  有小节标签的文章：front matter 原来的 tags（前 8 个，文章底部显示用）
#   post.data["tags"]      有小节标签的文章：并上所有小节标签，site.tags / 标签页 / 计数都按它算
#
# 渲染阶段（post_render，文章先于页面渲染，所以页面里的 Liquid 能读到）：
#   post.data["sections"]  [{ "id", "title", "level" }]，h2/h3
#   post.data["lead"]      正文第一段（导读）的纯文本，跳过引用块，截断到 ~90 字
#   post.data["cover"]     正文第一张图的地址
#   post.data["tag_hits"][tag] = { "hits" => [{ "id", "title", "in_title" }], "more" => n }
#     标签对应的小节，最多 3 个，按原文顺序排列。有小节标签的文章直接取打了这个标签的 h3；
#     没有的（周报、实测、未回填的旧文）退回文本匹配：标题或正文里出现了这个标签
#     （claude-code ↔ Claude Code）的小节，标题命中优先、再按出现次数
require "cgi"
require "date"

module PostIndex
  KINDS = { "daily" => %w[daily 日报], "weekly" => %w[weekly 周报], "reviews" => %w[review 实测] }.freeze
  WEEKDAYS = %w[周日 周一 周二 周三 周四 周五 周六].freeze
  MAX_HITS = 3
  IAL_RE = /\A\{:\s*data-tags="([^"]*)"\s*\}\s*\z/
  LEAD_LEN = 90

  module_function

  def plain(html)
    CGI.unescapeHTML(html.gsub(/<[^>]+>/, "")).gsub(/\s+/, " ").strip
  end

  def truncate(text, len)
    text.length > len ? "#{text[0, len].rstrip}…" : text
  end

  # claude-code → /(?<![a-z0-9])claude[\s\-_.·]*code(?![a-z0-9])/i
  def tag_regex(tag)
    parts = tag.to_s.split("-").reject(&:empty?).map { |p| Regexp.escape(p) }
    return nil if parts.empty?

    Regexp.new("(?<![a-z0-9])#{parts.join('[\s\-_.·]*')}(?![a-z0-9])", Regexp::IGNORECASE)
  end

  # 原始 Markdown 里每个 ### 小节的标签（没打的为 []）；跳过代码块
  def section_tag_lists(markdown)
    lines = markdown.to_s.split("\n")
    in_fence = false
    lists = []
    lines.each_with_index do |line, i|
      in_fence = !in_fence if line.match?(/\A\s*(```|~~~)/)
      next if in_fence || !line.match?(/\A###\s/)

      m = lines[i + 1].to_s.strip.match(IAL_RE)
      lists << (m ? m[1].split : [])
    end
    lists
  end

  def merge_section_tags(post)
    lists = section_tag_lists(post.content)
    post.data["section_tags"] = lists
    return if lists.all?(&:empty?)

    top = Array(post.data["tags"]).map(&:to_s)
    post.data["top_tags"] = top
    post.data["tags"] = (top + lists.flatten).uniq
  end

  # ── 渲染前 ──
  def prepare(site)
    site.posts.docs.each do |post|
      merge_section_tags(post)
      day = File.basename(post.path)[0, 10]
      post.data["day"] = day
      post.data["weekday"] = WEEKDAYS[Date.parse(day).wday]
      kind, label = KINDS[Array(post.data["categories"]).first.to_s.downcase]
      post.data["kind"] = kind || "other"
      post.data["kind_label"] = label || ""
    end
    site.data["calendar"] = build_calendar(site.posts.docs)
    site.data["tag_related"] = build_related(site)
  end

  def build_calendar(posts)
    by_day = posts.group_by { |p| p.data["day"] }
    days = by_day.keys.sort
    return [] if days.empty?

    first = Date.parse(days.first)
    last = Date.parse(days.last)
    months = []
    m = Date.new(first.year, first.month, 1)
    while m <= last
      month_end = m.next_month - 1
      cells = Array.new((m.cwday - 1)) { nil } # 周一开头
      (m..month_end).each do |d|
        key = d.strftime("%Y-%m-%d")
        list = (by_day[key] || []).sort_by { |p| %w[daily weekly review].index(p.data["kind"]) || 9 }
        cells << {
          "day" => d.day,
          "date" => key,
          "daily" => list.find { |p| p.data["kind"] == "daily" },
          "extras" => list.reject { |p| p.data["kind"] == "daily" },
        }
      end
      cells << nil until (cells.size % 7).zero?
      month_posts = (m..month_end).flat_map { |d| by_day[d.strftime("%Y-%m-%d")] || [] }
      months << {
        "id" => m.strftime("%Y-%m"),
        "label" => "#{m.year} 年 #{m.month} 月",
        "weeks" => cells.each_slice(7).to_a,
        "daily_count" => month_posts.count { |p| p.data["kind"] == "daily" },
        "extra_count" => month_posts.count { |p| p.data["kind"] != "daily" },
      }
      m = m.next_month
    end
    months.reverse
  end

  def build_related(site)
    related = Hash.new { |h, k| h[k] = Hash.new(0) }
    # 有小节标签的按小节算（同一节里一起出现才算），否则按整篇
    site.posts.docs.each do |post|
      lists = Array(post.data["section_tags"]).reject(&:empty?)
      lists = [Array(post.data["tags"])] if lists.empty?
      lists.each do |list|
        tags = list.map(&:to_s).uniq
        tags.each { |a| tags.each { |b| related[a][b] += 1 unless a == b } }
      end
    end
    related.transform_values do |counts|
      counts.select { |_, n| n >= 2 }.sort_by { |name, n| [-n, name] }.first(8)
    end
  end

  # ── 渲染后 ──
  def index_post(post)
    html = post.content.to_s
    heads = html.to_enum(:scan, %r{<h([23])\b([^>]*)>(.*?)</h\1>}m).filter_map do
      md = Regexp.last_match
      id = md[2][/\bid="([^"]+)"/, 1]
      next unless id

      { "level" => md[1].to_i, "id" => id, "title" => plain(md[3]), "start" => md.begin(0), "end" => md.end(0),
        "tags" => md[2][/\bdata-tags="([^"]*)"/, 1].to_s.split }
    end

    sections = heads.each_with_index.map do |h, i|
      stop = heads[i + 1] ? heads[i + 1]["start"] : html.length
      h.merge("text" => plain(html[h["end"]...stop]))
    end
    post.data["sections"] = sections.map { |s| s.slice("id", "title", "level") }

    # 导读：第一段正文，跳过引用块（周报 / 实测开头的「※ 素材来源」声明）
    body = html.gsub(%r{<blockquote\b.*?</blockquote>}m, "")
    lead = body.scan(%r{<p\b[^>]*>(.*?)</p>}m).map { |(p)| plain(p) }.find { |t| !t.empty? && !t.start_with?("※") }
    post.data["lead"] = lead ? truncate(lead, LEAD_LEN) : ""
    post.data["cover"] = html[/<img\b[^>]*\bsrc="([^"]+)"/, 1]

    tagged = sections.any? { |s| !s["tags"].empty? }
    post.data["tag_hits"] = Array(post.data["tags"]).each_with_object({}) do |tag, acc|
      if tagged
        hit = sections.select { |s| s["tags"].include?(tag.to_s) }
        acc[tag.to_s] = {
          "hits" => hit.first(MAX_HITS).map { |s| s.slice("id", "title").merge("in_title" => false) },
          "more" => [hit.size - MAX_HITS, 0].max,
        }
        next
      end

      re = tag_regex(tag)
      next unless re

      scored = sections.each_with_index.filter_map do |s, i|
        in_title = s["title"].match?(re)
        n = s["text"].scan(re).size + (in_title ? 1 : 0)
        next if n.zero?

        { "id" => s["id"], "title" => s["title"], "in_title" => in_title, "n" => n, "i" => i }
      end
      top = scored.sort_by { |s| [s["in_title"] ? 0 : 1, -s["n"], s["i"]] }.first(MAX_HITS).sort_by { |s| s["i"] }
      acc[tag.to_s] = {
        "hits" => top.map { |s| s.slice("id", "title", "in_title") },
        "more" => scored.size - top.size,
      }
    end
  end
end

Jekyll::Hooks.register(:site, :post_read) { |site| PostIndex.prepare(site) }
Jekyll::Hooks.register(:posts, :post_render) { |post| PostIndex.index_post(post) }
