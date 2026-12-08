# 给文章页和 wiki 话题页加 Pagefind 的筛选 / 排序 / 元数据字段（见 _includes/search-loader.html）。
#
# 在 <article data-toc> 开头插入一个空的隐藏 span：
#   data-pagefind-filter  type:日报|周报|实测|Wiki  → 搜索结果按类型筛选（英文版 Daily|Weekly|Review|Wiki，见 _data/i18n.yml）
#   data-pagefind-sort    date:YYYY-MM-DD          → 搜索结果按时间排序
#   data-pagefind-meta    type / date              → 结果卡片上的类型和日期
# 文章日期取自文件名：front matter 里的时间带 -0800 时区，换算成本站时区会跨到第二天。
# wiki 页日期取 front matter 的 updated（截至哪天的日报）。
module PagefindMeta
  TYPES = { "daily" => "daily", "weekly" => "weekly", "reviews" => "review" }.freeze

  module_function

  def inject(doc, type, date)
    return unless type && doc.output&.include?("data-toc=")

    # 一个元素只能带一个 meta 字段，所以 type 放在内层 span 上
    span = %(<span hidden data-pagefind-filter="type:#{type}") +
           (date ? %( data-pagefind-sort="date:#{date}" data-pagefind-meta="date:#{date}") : "") +
           %(><span data-pagefind-meta="type:#{type}"></span></span>)
    doc.output = doc.output.sub(/(<article\b[^>]*\bdata-toc="[^"]*"[^>]*>)/) { "#{$1}#{span}" }
  end
end

Jekyll::Hooks.register(:posts, :post_render) do |post|
  kind = PagefindMeta::TYPES[Array(post.data["categories"]).first.to_s.downcase]
  PagefindMeta.inject(post, kind && SiteI18n.t(post.site, "kinds.#{kind}"), File.basename(post.path)[0, 10])
end

Jekyll::Hooks.register(:pages, :post_render) do |page|
  next unless page.relative_path.start_with?("wiki/") && page.data["wiki_id"]

  PagefindMeta.inject(page, "Wiki", page.data["updated"]&.to_s)
end
