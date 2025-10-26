import 'package:flutter/widgets.dart';

import '../../core/permissions/permission_manager.dart';

/// 聊天输入栏的快捷操作类型枚举。
///
/// 枚举值只承担语义标识，真正的行为和权限由 [ChatQuickAction] 实例描述。
enum ChatQuickActionType { videoCall, gift, camera, photo }

/// 执行快捷操作时的回调签名。
typedef ChatQuickActionExecutor = Future<void> Function();

/// 返回快捷操作当前是否允许点击的判定函数。
typedef ChatQuickActionAvailability = bool Function();

/// 构建快捷操作图标的回调，可根据 enabled 状态切换样式。
typedef ChatQuickActionIconBuilder =
    Widget Function(BuildContext context, bool enabled);

/// UI 与逻辑共用的快捷操作描述体。
///
/// 提供图标、文案、多权限校验、并发控制、禁用提示等能力，相当于“配置驱动”的菜单项。
class ChatQuickAction {
  const ChatQuickAction({
    required this.type,
    required this.iconBuilder,
    required this.titleKey,
    required this.onExecute,
    this.permissionUsages = const <PermissionUsage>[],
    this.concurrencyKey,
    this.retryOnError = false,
    this.isEnabled,
    this.disabledHintKey,
  });

  /// 行为类型，便于日志或埋点识别。
  final ChatQuickActionType type;

  /// 图标构建器，支持根据 enable 状态切换样式。
  final ChatQuickActionIconBuilder iconBuilder;

  /// 国际化键值，由 UI 层转换为具体文案。
  final String titleKey;

  /// 实际执行逻辑。
  final ChatQuickActionExecutor onExecute;

  /// 运行前需要动态检查的权限列表。
  final List<PermissionUsage> permissionUsages;

  /// 用于并发控制的字符串，防止重复触发。
  final String? concurrencyKey;

  /// 执行失败后是否自动重试一次。
  final bool retryOnError;

  /// 自定义可用性判定函数，未传则默认可用。
  final ChatQuickActionAvailability? isEnabled;

  /// 当操作不可用时展示的提示文案键。
  final String? disabledHintKey;

  /// 构建操作图标；默认透传 [enabled] 状态给外部构建器。
  Widget buildIcon(BuildContext context, {bool enabled = true}) =>
      iconBuilder(context, enabled);
}
