import 'link_models.dart';
import 'user_models.dart';

/// 首页标签响应数据
class GetIndexTagResponse {
  /// 标签列表
  final List<TagListItem> tagList;

  const GetIndexTagResponse({required this.tagList});

  factory GetIndexTagResponse.fromJson(Map<String, dynamic> json) =>
      GetIndexTagResponse(
        tagList: (json['tag_list'] as List<dynamic>? ?? [])
            .map((e) => TagListItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'tag_list': tagList.map((e) => e.toJson()).toList(),
  };
}

/// 单个标签信息
class TagListItem {
  /// 区域类型
  final int areaType;

  /// 呼叫来源场景
  final CallFrom callFrom;

  /// 展示标签（多语言）
  final AppI18n? tag;

  const TagListItem({required this.areaType, required this.callFrom, this.tag});

  factory TagListItem.fromJson(Map<String, dynamic> json) => TagListItem(
    areaType: (json['area_type'] as num? ?? 0).toInt(),
    callFrom: CallFrom.fromCode((json['call_from'] as num? ?? 0).toInt()),
    tag: json['tag'] == null
        ? null
        : AppI18n.fromJson(json['tag'] as Map<String, dynamic>),
  );

  Map<String, dynamic> toJson() => {
    'area_type': areaType,
    'call_from': callFrom.code,
    'tag': tag?.toJson(),
  };

  /// 转换为业务配置模型
  HomeTabConfig toConfig() => HomeTabConfig(
        label: tag.showLang,
        area: areaType,
        callFrom: callFrom,
      );
}

/// 首页 Tab 配置（解析后的业务模型）
class HomeTabConfig {
  /// 显示文本
  final String label;

  /// 区域标识
  final int area;

  /// 呼叫来源
  final CallFrom callFrom;

  const HomeTabConfig({
    required this.label,
    required this.area,
    required this.callFrom,
  });
}
