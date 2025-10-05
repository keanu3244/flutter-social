import 'package:logger/logger.dart';
import 'dart:developer' as dev;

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

class top4OZklMEbb {
  static final top4OZklMEbb _f0Omurci8KcW = top4OZklMEbb._();
  factory top4OZklMEbb() => _f0Omurci8KcW;

  late final Logger _fzPaClb3YZRg;

  top4OZklMEbb._() {
    _fzPaClb3YZRg = Logger(
      // Ensure logs appear in all modes based on our policy
      filter: _t11zm71kBTS(),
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
      output: MultiOutput([ConsoleOutput(), _tfnUbG1oaWT()]),
    );
  }

  Logger get logger => _fzPaClb3YZRg;

  // 便捷方法
  void v(dynamic py3pSEhwyjs, [dynamic pesnqnbyoURj, StackTrace? prs09fAL5Ey]) {
    _fzPaClb3YZRg.v(py3pSEhwyjs);
    if (pesnqnbyoURj != null) _fzPaClb3YZRg.d('Error: $pesnqnbyoURj');
    if (prs09fAL5Ey != null) _fzPaClb3YZRg.d('StackTrace: $prs09fAL5Ey');
  }

  void d(dynamic pdkhwxC2SmH, [dynamic p62JZRlDzYF, StackTrace? p55VI5wr45y]) {
    _fzPaClb3YZRg.d(pdkhwxC2SmH);
    if (p62JZRlDzYF != null) _fzPaClb3YZRg.d('Error: $p62JZRlDzYF');
    if (p55VI5wr45y != null) _fzPaClb3YZRg.d('StackTrace: $p55VI5wr45y');
  }

  void i(dynamic pwjOdMVf0kfb,
      [dynamic pqZ8wgAn46T, StackTrace? pvaiPAbl9N5T]) {
    _fzPaClb3YZRg.i(pwjOdMVf0kfb);
    if (pqZ8wgAn46T != null) _fzPaClb3YZRg.i('Error: $pqZ8wgAn46T');
    if (pvaiPAbl9N5T != null) _fzPaClb3YZRg.i('StackTrace: $pvaiPAbl9N5T');
  }

  void w(dynamic pImHdgcXxG1,
      [dynamic ptYy93bJYKLJ, StackTrace? pdSkvjbhQRx0]) {
    _fzPaClb3YZRg.w(pImHdgcXxG1);
    if (ptYy93bJYKLJ != null) _fzPaClb3YZRg.w('Error: $ptYy93bJYKLJ');
    if (pdSkvjbhQRx0 != null) _fzPaClb3YZRg.w('StackTrace: $pdSkvjbhQRx0');
  }

  void e(dynamic pe1225bcFBV4,
      [dynamic p7ArWmcC1gqY, StackTrace? pJkGbcbht8dX]) {
    _fzPaClb3YZRg.e(pe1225bcFBV4);
    if (p7ArWmcC1gqY != null) _fzPaClb3YZRg.e('Error: $p7ArWmcC1gqY');
    if (pJkGbcbht8dX != null) _fzPaClb3YZRg.e('StackTrace: $pJkGbcbht8dX');
  }

  void f(dynamic pTmkETbBRCrd,
      [dynamic pFmVFoU9uWM, StackTrace? pNfWXrcghz0Y]) {
    // Map fatal to the highest severity available
    _fzPaClb3YZRg.wtf(pTmkETbBRCrd);
    if (pFmVFoU9uWM != null) _fzPaClb3YZRg.wtf('Error: $pFmVFoU9uWM');
    if (pNfWXrcghz0Y != null) _fzPaClb3YZRg.wtf('StackTrace: $pNfWXrcghz0Y');
  }
}

class _tfnUbG1oaWT extends LogOutput {
  @override
  void output(OutputEvent event) {
    for (final line in event.lines) {
      dev.log(line,
          name: _obfStr(<int>[
            202,
            226,
            87,
            109,
            60,
            228,
            70,
            171,
            60,
            239,
            34,
            54
          ], <int>[
            77,
            178,
            93,
            145,
            98,
            12,
            211,
            214,
            39
          ], <int>[
            140,
            97,
            85,
            224,
            71,
            162,
            114,
            214,
            198,
            53,
            139,
            97,
            39,
            192,
            84,
            35
          ]));
    }
  }
}

class _t11zm71kBTS extends LogFilter {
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
final top4OZklMEbb vv2M49bh76Ol = top4OZklMEbb();
