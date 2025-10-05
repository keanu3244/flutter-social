import 'package:logger/logger.dart';
import 'dart:developer' as dev;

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

class ttaKpJY1qkn {
  static final ttaKpJY1qkn _fwEucnchZ6kp = ttaKpJY1qkn._();
  factory ttaKpJY1qkn() => _fwEucnchZ6kp;

  late final Logger _fmgejrchq7LJ;

  ttaKpJY1qkn._() {
    _fmgejrchq7LJ = Logger(
      // Ensure logs appear in all modes based on our policy
      filter: _tOYk1RkuOudb(),
      // Human‑readable pretty output
      printer: PrettyPrinter(
        methodCount: 1,
        errorMethodCount: 5,
        lineLength: 120,
        colors: true,
        printEmojis: true,
        printTime: true,
      ),
      // Duplicate to developer.log to surface in all runners (web/IDE)
      output: MultiOutput([ConsoleOutput(), _tGo2tjbGHWbO()]),
    );
  }

  Logger get logger => _fmgejrchq7LJ;

  // 便捷方法
  void v(dynamic p7rQlqx6RrZ, [dynamic pGqxarbQuyZu, StackTrace? pu4A5s7GJNh]) {
    _fmgejrchq7LJ.v(p7rQlqx6RrZ);
    if (pGqxarbQuyZu != null) _fmgejrchq7LJ.d('Error: $pGqxarbQuyZu');
    if (pu4A5s7GJNh != null) _fmgejrchq7LJ.d('StackTrace: $pu4A5s7GJNh');
  }

  void d(dynamic p7ywRibgVL5jb,
      [dynamic pMF7sNwvSmj, StackTrace? p9Ivs6bzT8eb]) {
    _fmgejrchq7LJ.d(p7ywRibgVL5jb);
    if (pMF7sNwvSmj != null) _fmgejrchq7LJ.d('Error: $pMF7sNwvSmj');
    if (p9Ivs6bzT8eb != null) _fmgejrchq7LJ.d('StackTrace: $p9Ivs6bzT8eb');
  }

  void i(dynamic p70uWxJEFMbb,
      [dynamic pAZcV1jq6F9, StackTrace? p3Abjrc1tBBk]) {
    _fmgejrchq7LJ.i(p70uWxJEFMbb);
    if (pAZcV1jq6F9 != null) _fmgejrchq7LJ.i('Error: $pAZcV1jq6F9');
    if (p3Abjrc1tBBk != null) _fmgejrchq7LJ.i('StackTrace: $p3Abjrc1tBBk');
  }

  void w(dynamic pQnztWbt7o4Y,
      [dynamic p9D4k2bc2As2, StackTrace? pz9oyibdoJGI]) {
    _fmgejrchq7LJ.w(pQnztWbt7o4Y);
    if (p9D4k2bc2As2 != null) _fmgejrchq7LJ.w('Error: $p9D4k2bc2As2');
    if (pz9oyibdoJGI != null) _fmgejrchq7LJ.w('StackTrace: $pz9oyibdoJGI');
  }

  void e(dynamic pdFPzLbUm1sY,
      [dynamic pY6O7VbsgVd6, StackTrace? prXQB8JrK0ab]) {
    _fmgejrchq7LJ.e(pdFPzLbUm1sY);
    if (pY6O7VbsgVd6 != null) _fmgejrchq7LJ.e('Error: $pY6O7VbsgVd6');
    if (prXQB8JrK0ab != null) _fmgejrchq7LJ.e('StackTrace: $prXQB8JrK0ab');
  }

  void f(dynamic p7bZY9bHGcTi,
      [dynamic pjuivcMzeLs, StackTrace? pZ8tN2bw8Qfjb]) {
    // Map fatal to the highest severity available
    _fmgejrchq7LJ.wtf(p7bZY9bHGcTi);
    if (pjuivcMzeLs != null) _fmgejrchq7LJ.wtf('Error: $pjuivcMzeLs');
    if (pZ8tN2bw8Qfjb != null) _fmgejrchq7LJ.wtf('StackTrace: $pZ8tN2bw8Qfjb');
  }
}

class _tGo2tjbGHWbO extends LogOutput {
  @override
  void output(OutputEvent event) {
    for (final line in event.lines) {
      dev.log(line,
          name: _obfStr(<int>[
            159,
            134,
            150,
            46,
            226,
            189,
            85,
            21,
            132,
            150,
            1,
            152
          ], <int>[
            253,
            84,
            61,
            221,
            195,
            27,
            57,
            3,
            176
          ], <int>[
            78,
            80,
            87,
            40,
            97,
            231,
            17,
            105,
            148,
            207,
            31,
            154,
            236,
            57,
            22,
            154
          ]));
    }
  }
}

class _tOYk1RkuOudb extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    // 在生产环境中：默认仅显示警告及以上；可用 DEBUG=true 放开
    if (const bool.fromEnvironment('dart.vm.product')) {
      const bool debugOverride =
          bool.fromEnvironment('DEBUG', defaultValue: false);
      if (debugOverride) return true;
      return event.level.index >= Level.warning.index;
    }
    // 在开发环境中显示所有日志
    return true;
  }
}

// 全局实例
final ttaKpJY1qkn vnjXehcyxKuH = ttaKpJY1qkn();
