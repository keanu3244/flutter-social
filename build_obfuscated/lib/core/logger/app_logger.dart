import 'package:logger/logger.dart';
import 'dart:developer' as dev;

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

class tNGxCioAVIu {
  static final tNGxCioAVIu _fCfSyNbmVxR1 = tNGxCioAVIu._();
  factory tNGxCioAVIu() => _fCfSyNbmVxR1;

  late final Logger _fmuuwacxW5h;

  tNGxCioAVIu._() {
    _fmuuwacxW5h = Logger(
      // Ensure logs appear in all modes based on our policy
      filter: _tVEF23dwQCh(),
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
      output: MultiOutput([ConsoleOutput(), _taTjY4gKy0B()]),
    );
  }

  Logger get logger => _fmuuwacxW5h;

  // 便捷方法
  void v(dynamic p3i3ZK85afX, [dynamic pv753fcLjREE, StackTrace? pLTMLbVCFJt]) {
    _fmuuwacxW5h.v(p3i3ZK85afX);
    if (pv753fcLjREE != null) _fmuuwacxW5h.d('Error: $pv753fcLjREE');
    if (pLTMLbVCFJt != null) _fmuuwacxW5h.d('StackTrace: $pLTMLbVCFJt');
  }

  void d(dynamic pQxUqnwDwSv, [dynamic paSLztBrXkL, StackTrace? pA6l02p9kFP]) {
    _fmuuwacxW5h.d(pQxUqnwDwSv);
    if (paSLztBrXkL != null) _fmuuwacxW5h.d('Error: $paSLztBrXkL');
    if (pA6l02p9kFP != null) _fmuuwacxW5h.d('StackTrace: $pA6l02p9kFP');
  }

  void i(dynamic p8ZtwzWChdD,
      [dynamic p64k2dbyS1Ddb, StackTrace? pwVba0bbqOvA]) {
    _fmuuwacxW5h.i(p8ZtwzWChdD);
    if (p64k2dbyS1Ddb != null) _fmuuwacxW5h.i('Error: $p64k2dbyS1Ddb');
    if (pwVba0bbqOvA != null) _fmuuwacxW5h.i('StackTrace: $pwVba0bbqOvA');
  }

  void w(dynamic p4c5RmbZDMXib,
      [dynamic pU42lNbtLeh9, StackTrace? pMWggfbE7Rrh]) {
    _fmuuwacxW5h.w(p4c5RmbZDMXib);
    if (pU42lNbtLeh9 != null) _fmuuwacxW5h.w('Error: $pU42lNbtLeh9');
    if (pMWggfbE7Rrh != null) _fmuuwacxW5h.w('StackTrace: $pMWggfbE7Rrh');
  }

  void e(dynamic pV9ljzbVTCB5,
      [dynamic pym7QocDdIFV, StackTrace? p9YiXjlRkIp]) {
    _fmuuwacxW5h.e(pV9ljzbVTCB5);
    if (pym7QocDdIFV != null) _fmuuwacxW5h.e('Error: $pym7QocDdIFV');
    if (p9YiXjlRkIp != null) _fmuuwacxW5h.e('StackTrace: $p9YiXjlRkIp');
  }

  void f(dynamic payuk9bzrHK7,
      [dynamic p3GSO0OlIzL, StackTrace? pdfnflcBbKybb]) {
    // Map fatal to the highest severity available
    _fmuuwacxW5h.wtf(payuk9bzrHK7);
    if (p3GSO0OlIzL != null) _fmuuwacxW5h.wtf('Error: $p3GSO0OlIzL');
    if (pdfnflcBbKybb != null) _fmuuwacxW5h.wtf('StackTrace: $pdfnflcBbKybb');
  }
}

class _taTjY4gKy0B extends LogOutput {
  @override
  void output(OutputEvent event) {
    for (final line in event.lines) {
      dev.log(line,
          name: _obfStr(<int>[
            138,
            86,
            252,
            71,
            149,
            36,
            62,
            58,
            161,
            53,
            200,
            191
          ], <int>[
            60,
            128,
            43,
            40,
            243,
            233,
            180,
            133,
            250
          ], <int>[
            221,
            76,
            80,
            158,
            166,
            43,
            185,
            218,
            186,
            124,
            79,
            54,
            70,
            171,
            216,
            133
          ]));
    }
  }
}

class _tVEF23dwQCh extends LogFilter {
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
final tNGxCioAVIu vqdF1kc30Sokb = tNGxCioAVIu();
