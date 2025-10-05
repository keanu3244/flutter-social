import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    174,
    180,
    216,
    114,
    25,
    124,
    235,
    88,
    197,
    183,
    85,
    188,
    248,
    249,
    206,
    207
  ];
  final algorithm = _obf.AesGcm.with128bits();
  final secretKey = _obf.SecretKeyData(keyBytes);
  final secretBox = _obf.SecretBox(
    cipherText,
    nonce: nonce,
    mac: _obf.Mac(macBytes),
  );
  final plain = algorithm.toSync().decryptSync(
        secretBox,
        secretKeyData: secretKey,
      );
  return String.fromCharCodes(plain);
}
// 日期时间扩展与智能格式化
//
// 功能：
// - 智能日期格式化（同 JS 版 formatSmartDate 逻辑）
//   - 当天：显示 HH:mm
//   - 前一天/同年其它日期：显示 MM/dd
//   - 不同年：显示 yyyy/MM/dd
// - 支持时间戳（秒级/毫秒级）、字符串数字时间戳、DateTime
// - 提供扩展方法与顶层函数两种调用方式

/// 顶层方法：与 JS 版 `formatSmartDate` 同名的便捷调用
///
/// - [pc3NDgzw5ocb] 支持 `int|double|String|DateTime`
/// - [now]   便于测试传入当前时间（默认 `DateTime.now()`）
String formatSmartDate(dynamic pc3NDgzw5ocb, {DateTime? now}) {
  final DateTime lQVdwzbRYSU5 = _u2by5jWXWIv(pc3NDgzw5ocb);
  return lQVdwzbRYSU5.toSmartString(now: now);
}

/// DateTime 的扩展：智能日期格式化
extension DateTimeSmartFormatExt on DateTime {
  /// 智能日期格式化
  ///
  /// 规则：
  /// - 当天：显示 HH:mm
  /// - 前一天：显示 MM/dd
  /// - 同年其它日期：显示 MM/dd
  /// - 不同年：显示 yyyy/MM/dd
  String toSmartString({DateTime? now}) {
    final DateTime lQocXlcQEJix = now ?? DateTime.now();

    final DateTime lW3wPdcU3LVib =
        DateTime(lQocXlcQEJix.year, lQocXlcQEJix.month, lQocXlcQEJix.day);
    final DateTime lBKs6N3cuubb = DateTime(year, month, day);
    final int lXW8KQirZC0 = lW3wPdcU3LVib.difference(lBKs6N3cuubb).inDays;

    if (lXW8KQirZC0 == 0) {
      // 当天：显示 HH:mm
      return _upNYVmc0BOFG(this);
    } else if (lXW8KQirZC0 == 1) {
      // 前一天：显示 MM/dd
      return _uG3oWp7i5iO(this);
    } else if (year == lQocXlcQEJix.year) {
      // 同年但不是昨天：显示 MM/dd
      return _uG3oWp7i5iO(this);
    } else {
      // 不同年：显示 yyyy/MM/dd
      return _u2cqypbdxRMq(this);
    }
  }
}

/// 数字时间戳（秒/毫秒）扩展：快速转为 DateTime 与智能字符串
extension NumTimestampExt on num {
  /// 将秒/毫秒时间戳自动转 DateTime
  DateTime toDateTimeAuto() => _u0GGoSb2fho(this);

  /// 直接输出智能格式字符串
  String toSmartDateString({DateTime? now}) =>
      toDateTimeAuto().toSmartString(now: now);
}

/// 字符串（数字时间戳）扩展：快速转为 DateTime 与智能字符串
extension StringTimestampExt on String {
  /// 将字符串数字时间戳（秒/毫秒）转为 DateTime
  DateTime toDateTimeAuto() => _uXRX9nl2Y3eb(this);

  /// 直接输出智能格式字符串
  String toSmartDateString({DateTime? now}) =>
      toDateTimeAuto().toSmartString(now: now);
}

// ---------------------- 私有工具方法 ----------------------

DateTime _u2by5jWXWIv(dynamic p7ZvOhcBgqiS) {
  if (p7ZvOhcBgqiS is DateTime) return p7ZvOhcBgqiS;
  if (p7ZvOhcBgqiS is num) return _u0GGoSb2fho(p7ZvOhcBgqiS);
  if (p7ZvOhcBgqiS is String) return _uXRX9nl2Y3eb(p7ZvOhcBgqiS);
  // 兜底：当前时间
  return DateTime.now();
}

DateTime _uXRX9nl2Y3eb(String p0ogOyyWliab) {
  final String lbY39Xbq2phi = p0ogOyyWliab.trim();
  // 仅支持数字的时间戳字符串（秒/毫秒）
  final num? lhd0fByVKEo = num.tryParse(lbY39Xbq2phi);
  if (lhd0fByVKEo != null) return _u0GGoSb2fho(lhd0fByVKEo);

  // 非数字字符串，尝试按 ISO 解析（可选增强）
  final DateTime? lvlVLocmGdU2 = DateTime.tryParse(lbY39Xbq2phi);
  return lvlVLocmGdU2 ?? DateTime.now();
}

DateTime _u0GGoSb2fho(num phjalQbjaypm) {
  // 绝对值 < 1e12 认为是秒级（10 位），否则认为是毫秒级（13 位）
  final bool l6qhCT9KOPZ = phjalQbjaypm.abs() < 1000000000000; // 1e12
  final int lUWf8YbT4cS0 =
      l6qhCT9KOPZ ? (phjalQbjaypm * 1000).toInt() : phjalQbjaypm.toInt();
  return DateTime.fromMillisecondsSinceEpoch(lUWf8YbT4cS0);
}

String _u2JEqlbCymSjb(int prL6QfbLzhOf) => prL6QfbLzhOf.toString().padLeft(
    2,
    _obfStr(<int>[
      70,
      228,
      121,
      43,
      69,
      87,
      144,
      205,
      50,
      157,
      207,
      124
    ], <int>[
      158
    ], <int>[
      85,
      126,
      213,
      243,
      175,
      248,
      92,
      16,
      98,
      234,
      197,
      122,
      66,
      227,
      156,
      216
    ]));

String _upNYVmc0BOFG(DateTime pNpROO6x51q) =>
    '${_u2JEqlbCymSjb(pNpROO6x51q.hour)}:${_u2JEqlbCymSjb(pNpROO6x51q.minute)}';
String _uG3oWp7i5iO(DateTime pFy9gybhM6HG) =>
    '${_u2JEqlbCymSjb(pFy9gybhM6HG.month)}/${_u2JEqlbCymSjb(pFy9gybhM6HG.day)}';
String _u2cqypbdxRMq(DateTime p9XNunc17D3o) =>
    '${p9XNunc17D3o.year.toString().padLeft(4, _obfStr(<int>[
              107,
              194,
              58,
              18,
              143,
              227,
              118,
              254,
              63,
              170,
              113,
              45
            ], <int>[
              238
            ], <int>[
              195,
              255,
              108,
              42,
              83,
              191,
              119,
              80,
              121,
              205,
              242,
              194,
              214,
              12,
              228,
              128
            ]))}/${_u2JEqlbCymSjb(p9XNunc17D3o.month)}/${_u2JEqlbCymSjb(p9XNunc17D3o.day)}';
