import 'package:cryptography/cryptography.dart' as _obf;

String _obfStr(List<int> nonce, List<int> cipherText, List<int> macBytes) {
  const keyBytes = <int>[
    65,
    76,
    126,
    62,
    226,
    68,
    110,
    137,
    61,
    167,
    53,
    142,
    107,
    154,
    200,
    15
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
/// - [p0Y6e12Kefeb] 支持 `int|double|String|DateTime`
/// - [now]   便于测试传入当前时间（默认 `DateTime.now()`）
String formatSmartDate(dynamic p0Y6e12Kefeb, {DateTime? now}) {
  final DateTime lVKzZicmrPdZ = _uL3DcnQeVB(p0Y6e12Kefeb);
  return lVKzZicmrPdZ.toSmartString(now: now);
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
    final DateTime lNxexsbuqoLF = now ?? DateTime.now();

    final DateTime lyBWlGbrVVLy =
        DateTime(lNxexsbuqoLF.year, lNxexsbuqoLF.month, lNxexsbuqoLF.day);
    final DateTime lqA9mAC8y4c = DateTime(year, month, day);
    final int lAIOqAy54QU = lyBWlGbrVVLy.difference(lqA9mAC8y4c).inDays;

    if (lAIOqAy54QU == 0) {
      // 当天：显示 HH:mm
      return _uPswAwb4eUPj(this);
    } else if (lAIOqAy54QU == 1) {
      // 前一天：显示 MM/dd
      return _uzDlQttIzd(this);
    } else if (year == lNxexsbuqoLF.year) {
      // 同年但不是昨天：显示 MM/dd
      return _uzDlQttIzd(this);
    } else {
      // 不同年：显示 yyyy/MM/dd
      return _uRutD1bEqfYj(this);
    }
  }
}

/// 数字时间戳（秒/毫秒）扩展：快速转为 DateTime 与智能字符串
extension NumTimestampExt on num {
  /// 将秒/毫秒时间戳自动转 DateTime
  DateTime toDateTimeAuto() => _uUh0oRJLaKT(this);

  /// 直接输出智能格式字符串
  String toSmartDateString({DateTime? now}) =>
      toDateTimeAuto().toSmartString(now: now);
}

/// 字符串（数字时间戳）扩展：快速转为 DateTime 与智能字符串
extension StringTimestampExt on String {
  /// 将字符串数字时间戳（秒/毫秒）转为 DateTime
  DateTime toDateTimeAuto() => _uvCeotrTYfZ(this);

  /// 直接输出智能格式字符串
  String toSmartDateString({DateTime? now}) =>
      toDateTimeAuto().toSmartString(now: now);
}

// ---------------------- 私有工具方法 ----------------------

DateTime _uL3DcnQeVB(dynamic pA8Ar8bTu1k3) {
  if (pA8Ar8bTu1k3 is DateTime) return pA8Ar8bTu1k3;
  if (pA8Ar8bTu1k3 is num) return _uUh0oRJLaKT(pA8Ar8bTu1k3);
  if (pA8Ar8bTu1k3 is String) return _uvCeotrTYfZ(pA8Ar8bTu1k3);
  // 兜底：当前时间
  return DateTime.now();
}

DateTime _uvCeotrTYfZ(String plcE7mi9Yh7) {
  final String lDtNt2bIZlnj = plcE7mi9Yh7.trim();
  // 仅支持数字的时间戳字符串（秒/毫秒）
  final num? lXjOZgbxJXRT = num.tryParse(lDtNt2bIZlnj);
  if (lXjOZgbxJXRT != null) return _uUh0oRJLaKT(lXjOZgbxJXRT);

  // 非数字字符串，尝试按 ISO 解析（可选增强）
  final DateTime? lHLd5xbaqIXx = DateTime.tryParse(lDtNt2bIZlnj);
  return lHLd5xbaqIXx ?? DateTime.now();
}

DateTime _uUh0oRJLaKT(num pT5Nfqbn62Ueb) {
  // 绝对值 < 1e12 认为是秒级（10 位），否则认为是毫秒级（13 位）
  final bool lA9SamquP3l = pT5Nfqbn62Ueb.abs() < 1000000000000; // 1e12
  final int lxtooccqfG9ib =
      lA9SamquP3l ? (pT5Nfqbn62Ueb * 1000).toInt() : pT5Nfqbn62Ueb.toInt();
  return DateTime.fromMillisecondsSinceEpoch(lxtooccqfG9ib);
}

String _u253jLb0aFUU(int pTDt4YWldlbb) => pTDt4YWldlbb.toString().padLeft(
    2,
    _obfStr(<int>[
      107,
      242,
      222,
      93,
      188,
      170,
      184,
      188,
      22,
      112,
      90,
      233
    ], <int>[
      192
    ], <int>[
      213,
      134,
      217,
      188,
      183,
      192,
      209,
      225,
      190,
      79,
      66,
      6,
      125,
      221,
      100,
      209
    ]));

String _uPswAwb4eUPj(DateTime pp0wwOMPkcz) =>
    '${_u253jLb0aFUU(pp0wwOMPkcz.hour)}:${_u253jLb0aFUU(pp0wwOMPkcz.minute)}';
String _uzDlQttIzd(DateTime pJnWwGbl5MHO) =>
    '${_u253jLb0aFUU(pJnWwGbl5MHO.month)}/${_u253jLb0aFUU(pJnWwGbl5MHO.day)}';
String _uRutD1bEqfYj(DateTime pkPVyrchD1ag) =>
    '${pkPVyrchD1ag.year.toString().padLeft(4, _obfStr(<int>[
              159,
              26,
              80,
              92,
              39,
              187,
              184,
              170,
              173,
              71,
              13,
              72
            ], <int>[
              131
            ], <int>[
              36,
              128,
              245,
              31,
              137,
              62,
              47,
              247,
              21,
              184,
              86,
              215,
              164,
              35,
              93,
              190
            ]))}/${_u253jLb0aFUU(pkPVyrchD1ag.month)}/${_u253jLb0aFUU(pkPVyrchD1ag.day)}';
