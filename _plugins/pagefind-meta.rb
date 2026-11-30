# 给文章页加 Pagefind 的筛选 / 排序 / 元数据字段（见 _includes/search-loader.html）。
#
# 在 <article data-toc> 开头插入一个空的隐藏 span：
#   data-pagefind-filter  type:日报|周报|实测   → 搜索结果按类型筛选
#   data-pagefind-sort    date:YYYY-MM-DD       → 搜索结果按时间排序
#   data-pagefind-meta    type / date           → 结果卡片上的徽章和日期
# 日期取自文件名：front matter 里的时间带 -0800 时区，换算成本站时区会跨到第二天。
module PagefindMeta
  TYPES = { "daily" => "日报", "weekly" => "周报", "reviews" => "实测" }.freeze

  def self.inject(post)
    return unless post.output&.include?("data-toc=")

    type = TYPES[Array(post.data["categories"]).first.to_s.downcase]
    return unless type

    date = File.basename(post.path)[0, 10]
    # 一个元素只能带一个 meta 字段，所以 type 放在内层 span 上
    span = %(<span hidden data-pagefind-filter="type:#{type}" data-pagefind-sort="date:#{date}" ) +
           %(data-pagefind-meta="date:#{date}"><span data-pagefind-meta="type:#{type}"></span></span>)
    post.output = post.output.sub(/(<article\b[^>]*\bdata-toc="[^"]*"[^>]*>)/) { "#{$1}#{span}" }
  end
end

Jekyll::Hooks.register(:posts, :post_render) { |post| PagefindMeta.inject(post) }
