import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    229,
    81,
    22,
    110,
    224,
    92,
    181,
    63,
    142,
    115,
    2,
    214,
    214,
    181,
    1,
    9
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
/// - [psWQcnjF4Ek] 支持 `int|double|String|DateTime`
/// - [now]   便于测试传入当前时间（默认 `DateTime.now()`）
String formatSmartDate(dynamic psWQcnjF4Ek, {DateTime? now}) {
  final DateTime laoz0Cb7F4YJ = _u6DlQrOYipk(psWQcnjF4Ek);
  return laoz0Cb7F4YJ.toSmartString(now: now);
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
    final DateTime lC9EJacKxrJ7 = now ?? DateTime.now();

    final DateTime lQy24jcVEk3C =
        DateTime(lC9EJacKxrJ7.year, lC9EJacKxrJ7.month, lC9EJacKxrJ7.day);
    final DateTime lZ82ykbx3o31 = DateTime(year, month, day);
    final int lI39O6QblZr = lQy24jcVEk3C.difference(lZ82ykbx3o31).inDays;

    if (lI39O6QblZr == 0) {
      // 当天：显示 HH:mm
      return _uV4p5IbLb3lN(this);
    } else if (lI39O6QblZr == 1) {
      // 前一天：显示 MM/dd
      return _up1y3JBmTxG(this);
    } else if (year == lC9EJacKxrJ7.year) {
      // 同年但不是昨天：显示 MM/dd
      return _up1y3JBmTxG(this);
    } else {
      // 不同年：显示 yyyy/MM/dd
      return _ugxKdlbST4Nx(this);
    }
  }
}

/// 数字时间戳（秒/毫秒）扩展：快速转为 DateTime 与智能字符串
extension NumTimestampExt on num {
  /// 将秒/毫秒时间戳自动转 DateTime
  DateTime toDateTimeAuto() => _u1FCx35hq4db(this);

  /// 直接输出智能格式字符串
  String toSmartDateString({DateTime? now}) =>
      toDateTimeAuto().toSmartString(now: now);
}

/// 字符串（数字时间戳）扩展：快速转为 DateTime 与智能字符串
extension StringTimestampExt on String {
  /// 将字符串数字时间戳（秒/毫秒）转为 DateTime
  DateTime toDateTimeAuto() => _uxPuOdbV5zwP(this);

  /// 直接输出智能格式字符串
  String toSmartDateString({DateTime? now}) =>
      toDateTimeAuto().toSmartString(now: now);
}

// ---------------------- 私有工具方法 ----------------------

DateTime _u6DlQrOYipk(dynamic pz6QQrc2BIXib) {
  if (pz6QQrc2BIXib is DateTime) return pz6QQrc2BIXib;
  if (pz6QQrc2BIXib is num) return _u1FCx35hq4db(pz6QQrc2BIXib);
  if (pz6QQrc2BIXib is String) return _uxPuOdbV5zwP(pz6QQrc2BIXib);
  // 兜底：当前时间
  return DateTime.now();
}

DateTime _uxPuOdbV5zwP(String pgPhthMtX3X) {
  final String l1qASubVY43L = pgPhthMtX3X.trim();
  // 仅支持数字的时间戳字符串（秒/毫秒）
  final num? lSfh9cxnxNR = num.tryParse(l1qASubVY43L);
  if (lSfh9cxnxNR != null) return _u1FCx35hq4db(lSfh9cxnxNR);

  // 非数字字符串，尝试按 ISO 解析（可选增强）
  final DateTime? lupMGCbKCkl2 = DateTime.tryParse(l1qASubVY43L);
  return lupMGCbKCkl2 ?? DateTime.now();
}

DateTime _u1FCx35hq4db(num pn5vlrbqAgqd) {
  // 绝对值 < 1e12 认为是秒级（10 位），否则认为是毫秒级（13 位）
  final bool ldT9XR4kBtz = pn5vlrbqAgqd.abs() < 1000000000000; // 1e12
  final int lUvB9tbv7XZ =
      ldT9XR4kBtz ? (pn5vlrbqAgqd * 1000).toInt() : pn5vlrbqAgqd.toInt();
  return DateTime.fromMillisecondsSinceEpoch(lUvB9tbv7XZ);
}

String _uwxGHjckQVcg(int pjnIWoTI9ZV) => pjnIWoTI9ZV.toString().padLeft(
    2,
    _obfStr(<int>[
      41,
      164,
      237,
      75,
      246,
      13,
      175,
      197,
      9,
      75,
      4,
      186
    ], <int>[
      229
    ], <int>[
      143,
      119,
      39,
      170,
      13,
      122,
      42,
      147,
      230,
      138,
      252,
      19,
      250,
      166,
      76,
      115
    ]));

String _uV4p5IbLb3lN(DateTime pLBuWJZJr4e) =>
    '${_uwxGHjckQVcg(pLBuWJZJr4e.hour)}:${_uwxGHjckQVcg(pLBuWJZJr4e.minute)}';
String _up1y3JBmTxG(DateTime pl7qqnbKlgVL) =>
    '${_uwxGHjckQVcg(pl7qqnbKlgVL.month)}/${_uwxGHjckQVcg(pl7qqnbKlgVL.day)}';
String _ugxKdlbST4Nx(DateTime pvQiMCbbwnhkb) =>
    '${pvQiMCbbwnhkb.year.toString().padLeft(4, _obfStr(<int>[
              162,
              59,
              42,
              124,
              66,
              117,
              8,
              26,
              28,
              98,
              226,
              9
            ], <int>[
              225
            ], <int>[
              103,
              161,
              170,
              101,
              199,
              175,
              8,
              226,
              211,
              142,
              249,
              16,
              21,
              19,
              249,
              104
            ]))}/${_uwxGHjckQVcg(pvQiMCbbwnhkb.month)}/${_uwxGHjckQVcg(pvQiMCbbwnhkb.day)}';
