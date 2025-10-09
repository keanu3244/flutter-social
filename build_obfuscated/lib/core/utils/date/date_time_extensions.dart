import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    67,
    252,
    136,
    102,
    204,
    206,
    191,
    254,
    115,
    215,
    162,
    67,
    89,
    191,
    32,
    148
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
/// - [pCYhFEr1s21] 支持 `int|double|String|DateTime`
/// - [now]   便于测试传入当前时间（默认 `DateTime.now()`）
String formatSmartDate(dynamic pCYhFEr1s21, {DateTime? now}) {
  final DateTime leDdLMbSpUd0 = _udGpt7MvzqI(pCYhFEr1s21);
  return leDdLMbSpUd0.toSmartString(now: now);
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
    final DateTime lOqH0lbIOCqV = now ?? DateTime.now();

    final DateTime lUbAwic5mJdK =
        DateTime(lOqH0lbIOCqV.year, lOqH0lbIOCqV.month, lOqH0lbIOCqV.day);
    final DateTime lCLOLdbE2sdcb = DateTime(year, month, day);
    final int loFKLfSSeGM = lUbAwic5mJdK.difference(lCLOLdbE2sdcb).inDays;

    if (loFKLfSSeGM == 0) {
      // 当天：显示 HH:mm
      return _u8kkxGbjIeV7(this);
    } else if (loFKLfSSeGM == 1) {
      // 前一天：显示 MM/dd
      return _umVAKL5GJBA(this);
    } else if (year == lOqH0lbIOCqV.year) {
      // 同年但不是昨天：显示 MM/dd
      return _umVAKL5GJBA(this);
    } else {
      // 不同年：显示 yyyy/MM/dd
      return _uojurybnB513(this);
    }
  }
}

/// 数字时间戳（秒/毫秒）扩展：快速转为 DateTime 与智能字符串
extension NumTimestampExt on num {
  /// 将秒/毫秒时间戳自动转 DateTime
  DateTime toDateTimeAuto() => _uXgYwhbqh3Ou(this);

  /// 直接输出智能格式字符串
  String toSmartDateString({DateTime? now}) =>
      toDateTimeAuto().toSmartString(now: now);
}

/// 字符串（数字时间戳）扩展：快速转为 DateTime 与智能字符串
extension StringTimestampExt on String {
  /// 将字符串数字时间戳（秒/毫秒）转为 DateTime
  DateTime toDateTimeAuto() => _u1xAOGUTgC(this);

  /// 直接输出智能格式字符串
  String toSmartDateString({DateTime? now}) =>
      toDateTimeAuto().toSmartString(now: now);
}

// ---------------------- 私有工具方法 ----------------------

DateTime _udGpt7MvzqI(dynamic po3hHlbLhK1f) {
  if (po3hHlbLhK1f is DateTime) return po3hHlbLhK1f;
  if (po3hHlbLhK1f is num) return _uXgYwhbqh3Ou(po3hHlbLhK1f);
  if (po3hHlbLhK1f is String) return _u1xAOGUTgC(po3hHlbLhK1f);
  // 兜底：当前时间
  return DateTime.now();
}

DateTime _u1xAOGUTgC(String pUdwZ6vTo9D) {
  final String lGxHORblNyQG = pUdwZ6vTo9D.trim();
  // 仅支持数字的时间戳字符串（秒/毫秒）
  final num? lG7E33xd3eH = num.tryParse(lGxHORblNyQG);
  if (lG7E33xd3eH != null) return _uXgYwhbqh3Ou(lG7E33xd3eH);

  // 非数字字符串，尝试按 ISO 解析（可选增强）
  final DateTime? lsn2d3b3AsyE = DateTime.tryParse(lGxHORblNyQG);
  return lsn2d3b3AsyE ?? DateTime.now();
}

DateTime _uXgYwhbqh3Ou(num pYOaVqckATgf) {
  // 绝对值 < 1e12 认为是秒级（10 位），否则认为是毫秒级（13 位）
  final bool lzbv6QYzzmY = pYOaVqckATgf.abs() < 1000000000000; // 1e12
  final int ljCmoIbtwqzw =
      lzbv6QYzzmY ? (pYOaVqckATgf * 1000).toInt() : pYOaVqckATgf.toInt();
  return DateTime.fromMillisecondsSinceEpoch(ljCmoIbtwqzw);
}

String _uNXB1RbrN3Hx(int pxsQbKxpd6) => pxsQbKxpd6.toString().padLeft(
    2,
    _obfStr(<int>[
      115,
      39,
      95,
      122,
      177,
      230,
      227,
      57,
      93,
      22,
      167,
      52
    ], <int>[
      130
    ], <int>[
      49,
      56,
      13,
      30,
      76,
      243,
      25,
      213,
      244,
      140,
      30,
      136,
      142,
      232,
      166,
      26
    ]));

String _u8kkxGbjIeV7(DateTime pGiusFSYfbR) =>
    '${_uNXB1RbrN3Hx(pGiusFSYfbR.hour)}:${_uNXB1RbrN3Hx(pGiusFSYfbR.minute)}';
String _umVAKL5GJBA(DateTime pjM2hubfkYYG) =>
    '${_uNXB1RbrN3Hx(pjM2hubfkYYG.month)}/${_uNXB1RbrN3Hx(pjM2hubfkYYG.day)}';
String _uojurybnB513(DateTime pvJ1mYbNxlWy) =>
    '${pvJ1mYbNxlWy.year.toString().padLeft(4, _obfStr(<int>[
              164,
              150,
              8,
              4,
              78,
              135,
              236,
              134,
              41,
              5,
              172,
              149
            ], <int>[
              229
            ], <int>[
              137,
              243,
              154,
              136,
              218,
              153,
              190,
              229,
              238,
              50,
              35,
              25,
              140,
              243,
              147,
              22
            ]))}/${_uNXB1RbrN3Hx(pvJ1mYbNxlWy.month)}/${_uNXB1RbrN3Hx(pvJ1mYbNxlWy.day)}';
