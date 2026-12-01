# wiki 栏目（wiki/*.md，页面清单见 _data/wiki.yml）
#
# 读入后（post_read）：
#   wiki 页统一用 Chirpy 的 page 布局并打开目录（目录面板见 _layouts/page.html），
#   补上 page.data["wiki"]（wiki.yml 里这一页的条目）、["lead"]（导语纯文本）、["search_text"]（站内搜索用的全文）、["ref_posts"]（引用了几篇文章）、
#   ["wiki_meta"]（标题下的「类型 · 截至 · 素材」）。
#   site.data["wiki_pages"]：按 wiki.yml 顺序排好的 wiki 页，标签页用。
#   site.data["wiki_groups"] / ["wiki_companies"] / ["wiki_ungrouped"]：栏目首页按主题综述页分组用。
#
# 转成 HTML 后（post_convert，文章先于页面渲染，此时 post.data["sections"] 已就绪）：
#   正文里的引用编号 〔2026-06-09-daily#3〕（文件名#第几个 ###）换成指向那一节的小链接；
#   找不到的编号原样留下并打警告。页尾插入说明。页首「类型 · 截至 · 素材」一行（["wiki_meta"]）由 _layouts/page.html 放在标题下。
require "cgi"

module WikiRefs
  REF_RE = /〔(\d{4}-\d{2}-\d{2}-[\w.-]+)#(\d+)〕/
  KIND_LABEL = { "hub" => "综述", "model" => "模型", "tool" => "工具", "concept" => "概念" }.freeze

  module_function

  def wiki_page?(page)
    page.relative_path.start_with?("wiki/") && page.data["wiki_id"]
  end

  def plain(md)
    md.gsub(REF_RE, "").gsub(/!?\[([^\]]*)\]\([^)]*\)/, '\1').gsub(/[*_`>#]/, "").gsub(/\s+/, " ").strip
  end

  def prepare(site)
    entries = Array(site.data.dig("wiki", "pages"))
    by_id = {}
    site.pages.each do |page|
      next unless wiki_page?(page)

      id = page.data["wiki_id"].to_s
      page.data["layout"] = "page"
      page.data["permalink"] = "/wiki/#{id}/"
      page.data["toc"] = true
      page.data["wiki"] = entries.find { |e| e["id"] == id } || {}
      body = page.content.to_s
      first = body.split(/\n\s*\n/).map(&:strip).find { |p| !p.empty? && !p.start_with?("#", "-", ">", "|") }
      page.data["lead"] = first ? plain(first) : ""
      # 站内搜索（assets/js/data/search.json）用的纯文本：去掉 Liquid、表格竖线、引用编号和 Markdown 符号
      page.data["search_text"] = plain(body.gsub(/\{\{.*?\}\}|\{%.*?%\}/m, "").gsub(/^\|[-: |]+\|\s*$/, "").tr("|", " "))
      page.data["ref_posts"] = body.scan(REF_RE).map(&:first).uniq.size
      meta = [KIND_LABEL[page.data["kind"] || page.data["wiki"]["kind"]]]
      meta << "截至 #{page.data['updated']}" if page.data["updated"]
      meta << "综合 #{page.data['ref_posts']} 篇日报的讨论" if page.data["ref_posts"].positive?
      page.data["wiki_meta"] = meta.compact.join(" · ")
      by_id[id] = page
    end
    site.data["wiki_pages"] = entries.filter_map { |e| by_id[e["id"]] }

    # 栏目首页按主题综述页分组：每个综述页（kind: hub，公司综述 company: true 除外）带上它的成员页；
    # 公司综述页单列；不属于任何主题综述页的页面归到「其他」
    topic_hubs = entries.select { |e| e["kind"] == "hub" && !e["company"] && by_id[e["id"]] }
    site.data["wiki_groups"] = topic_hubs.map do |e|
      { "hub" => by_id[e["id"]], "members" => Array(e["members"]).filter_map { |m| by_id[m.to_s] } }
    end
    site.data["wiki_companies"] = entries.select { |e| e["company"] }.filter_map { |e| by_id[e["id"]] }
    grouped = topic_hubs.flat_map { |e| [e["id"], *Array(e["members"]).map(&:to_s)] }
    site.data["wiki_ungrouped"] = entries.reject { |e| e["kind"] == "hub" || grouped.include?(e["id"]) }.filter_map { |e| by_id[e["id"]] }
  end

  def post_index(site)
    @post_index = nil if @post_index_site != site.object_id
    @post_index_site = site.object_id
    @post_index ||= site.posts.docs.to_h { |p| [p.basename_without_ext, p] }
  end

  def link(site, stem, n, page)
    post = post_index(site)[stem]
    h3 = post && Array(post.data["sections"]).select { |s| s["level"] == 3 }[n - 1]
    unless h3
      Jekyll.logger.warn "wiki:", "#{page.path} 引用 #{stem}##{n} 找不到对应小节"
      return nil
    end

    day = stem[0, 10]
    label = "#{day[5, 2].to_i}/#{day[8, 2].to_i}"
    href = "#{site.baseurl}#{post.url}##{h3['id']}"
    title = CGI.escapeHTML("#{post.data['kind_label'] || '日报'} #{day}：#{h3['title']}")
    %(<a class="wiki-ref" href="#{href}" title="#{title}">#{label}</a>)
  end

  def convert(page)
    return unless wiki_page?(page)

    site = page.site
    html = page.content.gsub(REF_RE) { link(site, Regexp.last_match(1), Regexp.last_match(2).to_i, page) || Regexp.last_match(0) }
    html = html.gsub(%r{(</a>)(?=<a class="wiki-ref")}, '\1<span class="wiki-ref-sep"></span>')

    tags = Array(page.data.dig("wiki", "tags")).select { |t| site.tags.key?(t) }.map do |t|
      name = site.data.dig("tags", "names", t) || t
      %(<a href="#{site.baseurl}/tags/#{Jekyll::Utils.slugify(t)}/">#{CGI.escapeHTML(name)}</a>)
    end
    foot = <<~HTML
      <p class="wiki-note">本页由 AI 根据日报内容综合整理，每条结论后的日期链接指向原日报小节；如有出入，以原文为准。
      #{tags.empty? ? '' : "按日期查看全部讨论：#{tags.join('、')}"}</p>
    HTML
    page.content = html + foot
  end
end

Jekyll::Hooks.register(:site, :post_read) { |site| WikiRefs.prepare(site) }
Jekyll::Hooks.register(:pages, :post_convert) { |page| WikiRefs.convert(page) }
