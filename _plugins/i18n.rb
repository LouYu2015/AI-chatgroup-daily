# 中英双语支持。英文版是 en/ 下单独构建的第二个站点（en/ 里的 _layouts 等是指回上一级的符号链接，
# 配置见 _config_en.yml），两个版本共用插件、模板和 _data。
#
# 界面文字：_data/i18n.yml 按 site.lang 分组。
#   Ruby：   SiteI18n.t(site, "tags.posts", "n" => 3)
#   Liquid： {{ 'tags.posts' | t: 3 }}              第一个非命名参数是 n（用于 {n} 和 one/other 单复数）
#            {{ 'wiki.updated' | t: date: d }}      命名参数替换 {date}
#            {{ 'weekdays_short' | i18n }}          取原值（数组等）
#            {{ tag | tag_name }}                   标签显示名：英文版用 tags.yml 的 names_en，中文版用 names，没有就用 ID
#            {{ '2026-12' | month_label }}          「2026 年 12 月」/「December 2026」；加参数 'short' 得「12 月」/「Dec」
#
# 另一种语言的对应页面（侧栏的语言切换、<head> 里的 hreflang，见 _includes/sidebar.html、metadata-hook.html）：
#   {{ page.url | alt_lang_url }}          对应页面的路径（带对方的 baseurl）；对方没有这一页时给对方首页
#   {{ page.url | alt_lang_url: 'exact' }} 对方没有这一页时给空
#   配置 site.i18n：alt_lang / alt_baseurl / alt_source（对方的源目录，相对本站 source）/ alt_complete
#   （为真表示本站每一页对方都有，英文版用：英文内容都是从中文翻译的）。
#   中文版判断英文版有没有某页：扫 en/ 源文件——首页、_tabs、wiki/*.md、_posts 的 permalink，
#   以及这些文章用到的标签页、分类页。
#
# 英文版构建（site.i18n.fallback_links 为真）渲染完后：正文里指向英文版里不存在页面的站内链接
# （还没翻译的 wiki 页、文章，没有英文文章的标签页等）改指中文版同一路径。
require "yaml"
require "date"
require "time"

module SiteI18n
  module_function

  def strings(site)
    data = site.data["i18n"] || {}
    data[site.config["lang"].to_s] || data["zh-CN"] || {}
  end

  def lookup(site, key)
    key.to_s.split(".").reduce(strings(site)) { |h, k| h.is_a?(Hash) ? h[k] : nil }
  end

  def t(site, key, vars = {})
    v = lookup(site, key)
    vars = vars.transform_keys(&:to_s)
    if v.is_a?(Hash) && (v.key?("one") || v.key?("other"))
      v = vars["n"].to_i == 1 && v["one"] ? v["one"] : v["other"]
    end
    if v.nil?
      Jekyll.logger.warn "i18n:", "缺少 #{site.config['lang']} 的界面文字 #{key}"
      return key.to_s
    end
    v.to_s.gsub(/\{(\w+)\}/) { vars.key?(Regexp.last_match(1)) ? vars[Regexp.last_match(1)].to_s : Regexp.last_match(0) }
  end

  def tag_name(site, tag)
    tag = tag.to_s
    key = site.config["lang"].to_s.start_with?("en") ? "names_en" : "names"
    site.data.dig("tags", key, tag) || tag
  end

  # month: "YYYY-MM"
  def month_label(site, month, style = nil)
    y, m = month.to_s.split("-").map(&:to_i)
    name = Array(lookup(site, "months"))[m - 1].to_s
    t(site, style == "short" ? "month_short" : "month_label", "y" => y, "m" => m, "month" => name, "mon" => name[0, 3])
  end

  # ── 另一种语言的对应页面 ──
  def cfg(site)
    site.config["i18n"] || {}
  end

  def front_matter(path)
    text = File.read(path, encoding: "utf-8")
    m = text.match(/\A---\s*\n(.*?)\n---\s*\n/m)
    fm = m ? (YAML.safe_load(m[1], permitted_classes: [Date, Time]) || {}) : {}
    [fm, m ? m.post_match : text]
  rescue StandardError => e
    Jekyll.logger.warn "i18n:", "读不了 #{path}：#{e.message}"
    [{}, ""]
  end

  # 另一版源目录里一篇文章的地址：front matter 的 permalink，没有就照 Jekyll 按文章的 permalink 模板生成
  # （早期日报没写 permalink）。日期按站点时区（Jekyll 已设好 TZ）。
  def post_url(site, path, fm)
    return fm["permalink"].to_s if fm["permalink"]

    m = File.basename(path).match(/\A(\d{4}-\d{2}-\d{2})-(.+)\.\w+\z/)
    return "" unless m

    date = fm["date"].is_a?(Time) ? fm["date"] : Time.parse(fm["date"]&.to_s || m[1])
    slug = (fm["slug"] || m[2]).to_s
    cats = Array(fm["categories"]).map { |c| c.to_s.downcase }.uniq.join("/")
    template = site.config.dig("collections", "posts", "permalink") || "/:categories/:year/:month/:day/:title:output_ext"
    Jekyll::URL.new(
      template: template,
      placeholders: {
        collection: "posts", categories: cats, slugified_categories: cats,
        year: date.strftime("%Y"), month: date.strftime("%m"), day: date.strftime("%d"),
        hour: date.strftime("%H"), minute: date.strftime("%M"), second: date.strftime("%S"),
        i_day: date.strftime("%-d"), i_month: date.strftime("%-m"), short_month: date.strftime("%b"),
        long_month: date.strftime("%B"), short_year: date.strftime("%y"), y_day: date.strftime("%j"),
        title: Jekyll::Utils.slugify(slug, mode: "pretty", cased: true), slug: Jekyll::Utils.slugify(slug),
        name: Jekyll::Utils.slugify(slug), path: "", output_ext: ".html",
      }
    ).to_s
  end

  # 对方站点有的路径（不带 baseurl）；alt_complete 时为 nil（表示全都有）
  def alt_paths(site)
    return @alt_paths[site.object_id] if @alt_paths&.key?(site.object_id)

    @alt_paths = { site.object_id => scan_alt(site) }
    @alt_paths[site.object_id]
  end

  def scan_alt(site)
    c = cfg(site)
    return nil if c["alt_complete"] || !c["alt_source"]

    src = File.expand_path(c["alt_source"].to_s, site.source)
    paths = Set.new(["/"])
    Dir[File.join(src, "_tabs", "*.{md,html}")].each { |f| paths << "/#{File.basename(f, '.*')}/" }
    paths << "/categories/" if File.exist?(File.join(src, "categories.html"))
    Dir[File.join(src, "wiki", "*.md")].each do |f|
      fm, = front_matter(f)
      paths << "/wiki/#{fm['wiki_id'] || File.basename(f, '.md')}/"
    end
    Dir[File.join(src, "_posts", "**", "*.{md,markdown,html}")].each do |f|
      fm, body = front_matter(f)
      next if fm["published"] == false

      url = post_url(site, f, fm)
      paths << url unless url.empty?
      tags = Array(fm["tags"]).map(&:to_s) + PostIndex.section_tag_lists(body).flatten
      tags.uniq.each { |t| paths << "/tags/#{Jekyll::Utils.slugify(t)}/" }
      Array(fm["categories"]).each { |cat| paths << "/categories/#{Jekyll::Utils.slugify(cat.to_s)}/" }
    end
    paths
  end

  def alt_url(site, url, exact = false)
    c = cfg(site)
    return nil unless c["alt_baseurl"]

    url = url.to_s
    url = url.sub(%r{/index\.html\z}, "/")
    paths = alt_paths(site)
    return "#{c['alt_baseurl']}#{url}" if paths.nil? || paths.include?(url)

    exact ? nil : "#{c['alt_baseurl']}/"
  end

  # ── 英文版：指向不存在页面的站内链接改指中文版 ──
  def known_urls(site)
    urls = Set.new
    add = lambda do |u|
      u = u.to_s
      urls << u
      urls << u.sub(%r{/index\.html\z}, "/") if u.end_with?("/index.html")
      urls << "#{u}index.html" if u.end_with?("/")
    end
    site.pages.each { |p| add.call(p.url) }
    site.documents.each { |d| add.call(d.url) if d.write? }
    site.static_files.each { |f| add.call(f.url) }
    urls
  end

  def fallback_links(site)
    c = cfg(site)
    return unless c["fallback_links"] && c["alt_baseurl"]

    base = site.baseurl.to_s
    known = known_urls(site)
    re = /(\shref=")#{Regexp.escape(base)}(\/[^"#?]*)([#?][^"]*)?"/
    count = 0
    (site.pages + site.documents).each do |doc|
      next unless doc.output.is_a?(String) && doc.output.include?(%(href="#{base}/))

      doc.output = doc.output.gsub(re) do
        md = Regexp.last_match
        path = CGI.unescape(md[2])
        # 分页链接写成 /page2（没有结尾斜杠），对应页面的 URL 是 /page2/
        next md[0] if known.include?(path) || known.include?(md[2]) || known.include?("#{path}/")

        count += 1
        %(#{md[1]}#{c['alt_baseurl']}#{md[2]}#{md[3]}")
      end
    end
    Jekyll.logger.info "i18n:", "#{count} 个链接改指 #{c['alt_lang']} 版（本版还没有对应页面）" if count.positive?
  end

  # ── Liquid 过滤器 ──
  module Filters
    def t(key, *args)
      site = @context.registers[:site]
      vars = args.last.is_a?(Hash) ? args.pop.dup : {}
      vars["n"] = args.first unless args.empty?
      SiteI18n.t(site, key, vars)
    end

    def i18n(key)
      SiteI18n.lookup(@context.registers[:site], key)
    end

    def tag_name(tag)
      SiteI18n.tag_name(@context.registers[:site], tag)
    end

    def month_label(month, style = nil)
      SiteI18n.month_label(@context.registers[:site], month, style)
    end

    def alt_lang_url(url, mode = nil)
      SiteI18n.alt_url(@context.registers[:site], url, mode == "exact")
    end
  end
end

require "cgi"
require "set"
Liquid::Template.register_filter(SiteI18n::Filters)
Jekyll::Hooks.register(:site, :post_render) { |site| SiteI18n.fallback_links(site) }
Jekyll::Hooks.register(:site, :after_reset) { |_site| SiteI18n.instance_variable_set(:@alt_paths, nil) }
