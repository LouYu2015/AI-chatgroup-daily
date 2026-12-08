# wiki 栏目（wiki/*.md，页面清单见 _data/wiki.yml）
#
# 读入后（post_read）：
#   wiki 页统一用 Chirpy 的 page 布局并打开目录（目录面板见 _layouts/page.html），
#   补上 page.data["wiki"]（wiki.yml 里这一页的条目）、["lead"]（导语纯文本）、["ref_posts"]（引用了几篇文章）、
#   ["wiki_meta"]（标题下的「类型 · 截至 · 素材」）。
#   site.data["wiki_pages"]：按 wiki.yml 顺序排好的 wiki 页，标签页用。
#   site.data["wiki_groups"] / ["wiki_companies"] / ["wiki_ungrouped"]：栏目首页按主题综述页分组用。
#
# 转成 HTML 后（post_convert，文章先于页面渲染，此时 post.data["sections"] 已就绪）：
#   正文里的引用编号 〔2026-06-09-daily#3〕（文件名#第几个 ###）换成指向那一节的小链接；
#   找不到的编号原样留下并打警告。页尾插入说明。页首「类型 · 截至 · 素材」一行（["wiki_meta"]）由 _layouts/page.html 放在标题下。
#   英文版（site.i18n.alt_source 指向中文源目录）：英文文章还没有、或没有第 n 个 ### 时，链到中文版那篇文章的那一节
#   （锚点由中文 Markdown 用同一个 kramdown 转换得到，与中文版构建一致）。
# 界面文字见 _data/i18n.yml（_plugins/i18n.rb）。
require "cgi"

module WikiRefs
  REF_RE = /〔(\d{4}-\d{2}-\d{2}-[\w.-]+)#(\d+)〕/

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
      page.data["ref_posts"] = body.scan(REF_RE).map(&:first).uniq.size
      kind = page.data["kind"] || page.data["wiki"]["kind"]
      meta = [kind && SiteI18n.lookup(site, "wiki_kinds.#{kind}")]
      meta << SiteI18n.t(site, "wiki.updated", "date" => page.data["updated"]) if page.data["updated"]
      meta << SiteI18n.t(site, "wiki.sources", "n" => page.data["ref_posts"]) if page.data["ref_posts"].positive?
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

  # 另一种语言（中文）源目录里的文章：{ stem => 路径 }
  def alt_post_paths(site)
    src = site.config.dig("i18n", "alt_source")
    return {} unless src && site.config.dig("i18n", "fallback_links")

    @alt_post_paths ||= {}
    @alt_post_paths[site.object_id] ||= Dir[File.join(File.expand_path(src, site.source), "_posts", "**", "*.{md,markdown}")]
                                        .to_h { |f| [File.basename(f, ".*"), f] }
  end

  # 中文文章第 n 个 ### 的 { "url", "id", "title", "kind" }：用本站的 Markdown 转换器（同样的 kramdown 配置）转一遍取 h3
  def alt_h3(site, stem, n)
    path = alt_post_paths(site)[stem]
    return nil unless path

    @alt_heads ||= {}
    heads = @alt_heads[path] ||= begin
      fm, body = SiteI18n.front_matter(path)
      html = site.find_converter_instance(Jekyll::Converters::Markdown).convert(body)
      kind = PostIndex::KINDS[Array(fm["categories"]).first.to_s.downcase]
      html.scan(%r{<h3\b([^>]*)>(.*?)</h3>}m).filter_map do |attrs, inner|
        id = attrs[/\bid="([^"]+)"/, 1]
        id && { "url" => SiteI18n.post_url(site, path, fm), "id" => id, "title" => PostIndex.plain(inner), "kind" => kind }
      end
    end
    heads[n - 1]
  end

  def ref_label(site, day)
    SiteI18n.t(site, "wiki.ref_label", "m" => day[5, 2].to_i, "d" => day[8, 2].to_i)
  end

  def link(site, stem, n, page)
    post = post_index(site)[stem]
    h3 = post && Array(post.data["sections"]).select { |s| s["level"] == 3 }[n - 1]
    day = stem[0, 10]
    unless h3
      alt = alt_h3(site, stem, n)
      if alt && !alt["url"].empty?
        kind = alt["kind"] ? SiteI18n.t(site, "kinds.#{alt['kind']}") : SiteI18n.t(site, "kinds.daily")
        href = "#{site.config.dig('i18n', 'alt_baseurl')}#{alt['url']}##{alt['id']}"
        title = CGI.escapeHTML(SiteI18n.t(site, "wiki.ref_title_zh", "kind" => kind, "date" => day, "title" => alt["title"]))
        return %(<a class="wiki-ref" href="#{href}" title="#{title}" hreflang="zh-CN">#{ref_label(site, day)}</a>)
      end
      Jekyll.logger.warn "wiki:", "#{page.path} 引用 #{stem}##{n} 找不到对应小节"
      return nil
    end

    href = "#{site.baseurl}#{post.url}##{h3['id']}"
    kind = post.data["kind_label"].to_s.empty? ? SiteI18n.t(site, "kinds.daily") : post.data["kind_label"]
    title = CGI.escapeHTML(SiteI18n.t(site, "wiki.ref_title", "kind" => kind, "date" => day, "title" => h3["title"]))
    %(<a class="wiki-ref" href="#{href}" title="#{title}">#{ref_label(site, day)}</a>)
  end

  def convert(page)
    return unless wiki_page?(page)

    site = page.site
    html = page.content.gsub(REF_RE) { link(site, Regexp.last_match(1), Regexp.last_match(2).to_i, page) || Regexp.last_match(0) }
    html = html.gsub(%r{(</a>)(?=<a class="wiki-ref")}, '\1<span class="wiki-ref-sep"></span>')

    tags = Array(page.data.dig("wiki", "tags")).select { |t| site.tags.key?(t) }.map do |t|
      name = SiteI18n.tag_name(site, t)
      %(<a href="#{site.baseurl}/tags/#{Jekyll::Utils.slugify(t)}/">#{CGI.escapeHTML(name)}</a>)
    end
    foot = <<~HTML
      <p class="wiki-note">#{SiteI18n.t(site, 'wiki.note')}
      #{tags.empty? ? '' : "#{SiteI18n.t(site, 'wiki.note_tags')}#{tags.join(SiteI18n.t(site, 'list_sep'))}"}</p>
    HTML
    page.content = html + foot
  end
end

Jekyll::Hooks.register(:site, :post_read) { |site| WikiRefs.prepare(site) }
Jekyll::Hooks.register(:site, :after_reset) do |_site|
  WikiRefs.instance_variable_set(:@alt_post_paths, nil)
  WikiRefs.instance_variable_set(:@alt_heads, nil)
end
Jekyll::Hooks.register(:pages, :post_convert) { |page| WikiRefs.convert(page) }
