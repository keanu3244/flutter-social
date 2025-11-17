import 'user_models.dart';

/// 更新资料请求体
class UpdateInfoPayload {
  final String birth;
  final String description;
  /// 性别改为使用 `Gender` 类型（1:女 2:男）
  final Gender gender;
  final String nick;
  final String portrait;

  const UpdateInfoPayload({
    required this.birth,
    required this.description,
    required this.gender,
    required this.nick,
    required this.portrait,
  });

  Map<String, dynamic> toJson() => {
    'birth': birth,
    'description': description,
    // 向后端传递枚举对应的 code 值
    'gender': gender.code,
    'nick': nick,
    'portrait': portrait,
  };
}

/// 更新资料返回数据
class UpdateUserInfoResponseData {
  /// 是否需要提示
  final bool isTips;

  /// 提示内容
  final String tips;

  const UpdateUserInfoResponseData({required this.isTips, required this.tips});

  factory UpdateUserInfoResponseData.fromJson(Map<String, dynamic> json) =>
      UpdateUserInfoResponseData(
        isTips: (json['is_tips'] ?? false) as bool,
        tips: (json['tips'] ?? '') as String,
      );

  Map<String, dynamic> toJson() => {'is_tips': isTips, 'tips': tips};
}
