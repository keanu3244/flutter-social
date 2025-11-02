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
/// - [input] 支持 `int|double|String|DateTime`
/// - [now]   便于测试传入当前时间（默认 `DateTime.now()`）
String formatSmartDate(dynamic input, {DateTime? now}) {
  final DateTime target = _parseToDateTime(input);
  return target.toSmartString(now: now);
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
    final DateTime current = now ?? DateTime.now();

    final DateTime todayStart = DateTime(
      current.year,
      current.month,
      current.day,
    );
    final DateTime targetStart = DateTime(year, month, day);
    final int dayDiff = todayStart.difference(targetStart).inDays;

    if (dayDiff == 0) {
      // 当天：显示 HH:mm
      return _formatHm(this);
    } else if (dayDiff == 1) {
      // 前一天：显示 MM/dd
      return _formatMd(this);
    } else if (year == current.year) {
      // 同年但不是昨天：显示 MM/dd
      return _formatMd(this);
    } else {
      // 不同年：显示 yyyy/MM/dd
      return _formatYmd(this);
    }
  }
}

/// 数字时间戳（秒/毫秒）扩展：快速转为 DateTime 与智能字符串
extension NumTimestampExt on num {
  /// 将秒/毫秒时间戳自动转 DateTime
  DateTime toDateTimeAuto() => _fromSecondsOrMilliseconds(this);

  /// 直接输出智能格式字符串
  String toSmartDateString({DateTime? now}) =>
      toDateTimeAuto().toSmartString(now: now);
}

/// 字符串（数字时间戳）扩展：快速转为 DateTime 与智能字符串
extension StringTimestampExt on String {
  /// 将字符串数字时间戳（秒/毫秒）转为 DateTime
  DateTime toDateTimeAuto() => _fromStringToDateTime(this);

  /// 直接输出智能格式字符串
  String toSmartDateString({DateTime? now}) =>
      toDateTimeAuto().toSmartString(now: now);
}

// ---------------------- 私有工具方法 ----------------------

DateTime _parseToDateTime(dynamic input) {
  if (input is DateTime) return input;
  if (input is num) return _fromSecondsOrMilliseconds(input);
  if (input is String) return _fromStringToDateTime(input);
  // 兜底：当前时间
  return DateTime.now();
}

DateTime _fromStringToDateTime(String value) {
  final String trimmed = value.trim();
  // 仅支持数字的时间戳字符串（秒/毫秒）
  final num? n = num.tryParse(trimmed);
  if (n != null) return _fromSecondsOrMilliseconds(n);

  // 非数字字符串，尝试按 ISO 解析（可选增强）
  final DateTime? parsed = DateTime.tryParse(trimmed);
  return parsed ?? DateTime.now();
}

DateTime _fromSecondsOrMilliseconds(num ts) {
  // 绝对值 < 1e12 认为是秒级（10 位），否则认为是毫秒级（13 位）
  final bool isSeconds = ts.abs() < 1000000000000; // 1e12
  final int millis = isSeconds ? (ts * 1000).toInt() : ts.toInt();
  return DateTime.fromMillisecondsSinceEpoch(millis);
}

String _two(int v) => v.toString().padLeft(2, '0');

String _formatHm(DateTime dt) => '${_two(dt.hour)}:${_two(dt.minute)}';
String _formatMd(DateTime dt) => '${_two(dt.month)}/${_two(dt.day)}';
String _formatYmd(DateTime dt) =>
    '${dt.year.toString().padLeft(4, '0')}/${_two(dt.month)}/${_two(dt.day)}';
