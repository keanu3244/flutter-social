import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    186,
    246,
    25,
    220,
    72,
    223,
    67,
    102,
    48,
    145,
    107,
    150,
    154,
    51,
    181,
    212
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
/// - [pg9pDbgeRXO] 支持 `int|double|String|DateTime`
/// - [now]   便于测试传入当前时间（默认 `DateTime.now()`）
String formatSmartDate(dynamic pg9pDbgeRXO, {DateTime? now}) {
  final DateTime lNIlFicgpTEk = _u4rMKu1SYFZ(pg9pDbgeRXO);
  return lNIlFicgpTEk.toSmartString(now: now);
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
    final DateTime lb4fEoccYCDib = now ?? DateTime.now();

    final DateTime llGwoCbUUlxhb =
        DateTime(lb4fEoccYCDib.year, lb4fEoccYCDib.month, lb4fEoccYCDib.day);
    final DateTime lhK183jEYkr = DateTime(year, month, day);
    final int lLcrbQ1aDlw = llGwoCbUUlxhb.difference(lhK183jEYkr).inDays;

    if (lLcrbQ1aDlw == 0) {
      // 当天：显示 HH:mm
      return _u8WxEncqrysQ(this);
    } else if (lLcrbQ1aDlw == 1) {
      // 前一天：显示 MM/dd
      return _uyvQWOARLpE(this);
    } else if (year == lb4fEoccYCDib.year) {
      // 同年但不是昨天：显示 MM/dd
      return _uyvQWOARLpE(this);
    } else {
      // 不同年：显示 yyyy/MM/dd
      return _uNP6P5barxrkb(this);
    }
  }
}

/// 数字时间戳（秒/毫秒）扩展：快速转为 DateTime 与智能字符串
extension NumTimestampExt on num {
  /// 将秒/毫秒时间戳自动转 DateTime
  DateTime toDateTimeAuto() => _upFGY0cQxnw(this);

  /// 直接输出智能格式字符串
  String toSmartDateString({DateTime? now}) =>
      toDateTimeAuto().toSmartString(now: now);
}

/// 字符串（数字时间戳）扩展：快速转为 DateTime 与智能字符串
extension StringTimestampExt on String {
  /// 将字符串数字时间戳（秒/毫秒）转为 DateTime
  DateTime toDateTimeAuto() => _uqfKp13j30f(this);

  /// 直接输出智能格式字符串
  String toSmartDateString({DateTime? now}) =>
      toDateTimeAuto().toSmartString(now: now);
}

// ---------------------- 私有工具方法 ----------------------

DateTime _u4rMKu1SYFZ(dynamic pnzZWLbOigig) {
  if (pnzZWLbOigig is DateTime) return pnzZWLbOigig;
  if (pnzZWLbOigig is num) return _upFGY0cQxnw(pnzZWLbOigig);
  if (pnzZWLbOigig is String) return _uqfKp13j30f(pnzZWLbOigig);
  // 兜底：当前时间
  return DateTime.now();
}

DateTime _uqfKp13j30f(String pTEoBabcFkbgb) {
  final String l0Ek7Jbiw8aY = pTEoBabcFkbgb.trim();
  // 仅支持数字的时间戳字符串（秒/毫秒）
  final num? ldUNncb8nXys = num.tryParse(l0Ek7Jbiw8aY);
  if (ldUNncb8nXys != null) return _upFGY0cQxnw(ldUNncb8nXys);

  // 非数字字符串，尝试按 ISO 解析（可选增强）
  final DateTime? lUxXZBbNKEPl = DateTime.tryParse(l0Ek7Jbiw8aY);
  return lUxXZBbNKEPl ?? DateTime.now();
}

DateTime _upFGY0cQxnw(num pkrrklcng6Tdb) {
  // 绝对值 < 1e12 认为是秒级（10 位），否则认为是毫秒级（13 位）
  final bool lXnhUOUDs9U = pkrrklcng6Tdb.abs() < 1000000000000; // 1e12
  final int lmdk3scgPowhb =
      lXnhUOUDs9U ? (pkrrklcng6Tdb * 1000).toInt() : pkrrklcng6Tdb.toInt();
  return DateTime.fromMillisecondsSinceEpoch(lmdk3scgPowhb);
}

String _ubmdWQbN8rN1(int pk1jqBF4Xed) => pk1jqBF4Xed.toString().padLeft(
    2,
    _obfStr(<int>[
      212,
      84,
      172,
      22,
      184,
      163,
      138,
      53,
      235,
      120,
      10,
      213
    ], <int>[
      112
    ], <int>[
      250,
      142,
      37,
      202,
      252,
      161,
      17,
      167,
      251,
      5,
      32,
      45,
      221,
      244,
      194,
      9
    ]));

String _u8WxEncqrysQ(DateTime pgPAENcDRGs) =>
    '${_ubmdWQbN8rN1(pgPAENcDRGs.hour)}:${_ubmdWQbN8rN1(pgPAENcDRGs.minute)}';
String _uyvQWOARLpE(DateTime pA2hlYbbss89) =>
    '${_ubmdWQbN8rN1(pA2hlYbbss89.month)}/${_ubmdWQbN8rN1(pA2hlYbbss89.day)}';
String _uNP6P5barxrkb(DateTime pqoQJucV2C7c) =>
    '${pqoQJucV2C7c.year.toString().padLeft(4, _obfStr(<int>[
              10,
              73,
              250,
              93,
              157,
              145,
              133,
              41,
              19,
              37,
              55,
              29
            ], <int>[
              75
            ], <int>[
              217,
              147,
              118,
              250,
              227,
              165,
              189,
              229,
              43,
              182,
              240,
              185,
              239,
              52,
              40,
              8
            ]))}/${_ubmdWQbN8rN1(pqoQJucV2C7c.month)}/${_ubmdWQbN8rN1(pqoQJucV2C7c.day)}';
