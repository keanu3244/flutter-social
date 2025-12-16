/// 主播列表模块
///
/// 独立的列表管理模块，包含：
/// - [AnchorListView]：列表视图组件
/// - [AnchorListLogic]：列表逻辑控制器
/// - [AnchorCardWrapper]：卡片包装器（处理可见性和埋点）
/// - [AnchorCard]：卡片 UI 组件
/// - [AnchorCardConfig]：卡片配置
/// - [StatusChip]：状态徽标组件
/// - [AnchorCardSkeleton]：卡片骨架屏
/// - [AnchorSkeletonGrid]：骨架屏网格
/// - [SliverAnchorSkeletonGrid]：Sliver 版骨架屏网格
library;

export 'anchor_list_logic.dart';
export 'anchor_list_view.dart';
export 'widgets/anchor_card.dart'
    show AnchorCard, AnchorCardConfig, AnchorCardWrapper;
export 'widgets/anchor_card_skeleton.dart';
export 'widgets/status_chip.dart';
