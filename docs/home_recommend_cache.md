# 首页主播推荐列表缓存说明

目的：缩短首页冷启动“空白页”时间，提升感知速度。

实现策略：

- 仅缓存“首页视频推荐 Tab”第一页数据（`AnchorItem` 列表）。
- 控制器首次加载时：
  - 先从本地 `GetStorage` 读取缓存并立即展示（如有）。
  - 随后发起接口请求，成功后用最新数据替换并回写缓存。
- 下拉刷新与分页：
  - 刷新仍会请求网络并覆盖列表；刷新过程不再回填旧缓存，避免闪烁。
  - 分页追加数据不缓存。

关键实现：

- 存储键：`StorageKey.homeRecommendListCache`（值：`home_recommend_list_cache_v1`）。
- 读缓存：`VideoTabLogic._loadFromCacheIfNeeded()`，每个控制器生命周期只读取一次。
- 写缓存：`VideoTabLogic._saveRecommendCache()`，仅在刷新首页成功后写入。

数据格式：

- 以 `List<Map<String, dynamic>>` 的 JSON 结构持久化，字段与 `AnchorItem.toJson()` 对齐。

注意事项：

- 若后续需要按区域（`area`）或标签分维度缓存，可在键名增加后缀（或引入嵌套字典）并升级版本号。
- 目前未设置过期时间：每次成功刷新会覆盖旧值，保证“上一次最新”。

