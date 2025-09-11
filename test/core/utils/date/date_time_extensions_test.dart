import 'package:flutter_test/flutter_test.dart';
import 'package:inke_1v1_demo/core/utils/date/index.dart';

void main() {
  group('formatSmartDate & extensions', () {
    final DateTime now = DateTime(2025, 1, 2, 15, 30, 00);

    test('当天显示 HH:mm', () {
      final DateTime t = DateTime(2025, 1, 2, 8, 5, 0);
      expect(formatSmartDate(t.millisecondsSinceEpoch, now: now), '08:05');
      expect(t.toSmartString(now: now), '08:05');
    });

    test('前一天显示 MM/dd', () {
      final DateTime t = DateTime(2025, 1, 1, 23, 59, 0);
      expect(formatSmartDate(t.millisecondsSinceEpoch, now: now), '01/01');
    });

    test('同年非昨天显示 MM/dd', () {
      final DateTime t = DateTime(2025, 11, 3, 10, 0, 0);
      expect(formatSmartDate(t.millisecondsSinceEpoch, now: now), '11/03');
    });

    test('不同年显示 yyyy/MM/dd', () {
      final DateTime t = DateTime(2024, 12, 31, 10, 0, 0);
      expect(formatSmartDate(t.millisecondsSinceEpoch, now: now), '2024/12/31');
    });

    test('支持秒级时间戳（num 扩展）', () {
      final DateTime t = DateTime(2025, 1, 2, 9, 7, 0);
      final int seconds = (t.millisecondsSinceEpoch ~/ 1000);
      expect(seconds.toSmartDateString(now: now), '09:07');
    });

    test('支持字符串数字时间戳', () {
      final DateTime t = DateTime(2025, 1, 2, 7, 9, 0);
      final String msStr = t.millisecondsSinceEpoch.toString();
      expect(msStr.toSmartDateString(now: now), '07:09');
    });

    test('DateTime 输入直接格式化', () {
      final DateTime t = DateTime(2025, 1, 2, 12, 0, 0);
      expect(formatSmartDate(t, now: now), '12:00');
    });
  });
}

