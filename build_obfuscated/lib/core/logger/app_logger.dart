import 'package:logger/logger.dart';
import 'dart:developer' as dev;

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

class tSDKdBDBsne {
  static final tSDKdBDBsne _fCZ1tvbB54vD = tSDKdBDBsne._();
  factory tSDKdBDBsne() => _fCZ1tvbB54vD;

  late final Logger _fyPleHbvTLqu;

  tSDKdBDBsne._() {
    _fyPleHbvTLqu = Logger(
      // Ensure logs appear in all modes based on our policy
      filter: _tWuhLib2dip2(),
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
      output: MultiOutput([ConsoleOutput(), _tLQyIcb33uGcb()]),
    );
  }

  Logger get logger => _fyPleHbvTLqu;

  // 便捷方法
  void v(dynamic pqHP0FEtQZf, [dynamic pCumBAbq7ZhB, StackTrace? pysAoZNci2j]) {
    _fyPleHbvTLqu.v(pqHP0FEtQZf);
    if (pCumBAbq7ZhB != null) _fyPleHbvTLqu.d('Error: $pCumBAbq7ZhB');
    if (pysAoZNci2j != null) _fyPleHbvTLqu.d('StackTrace: $pysAoZNci2j');
  }

  void d(dynamic pCtetib9xbsw, [dynamic pACIEMbFgSf, StackTrace? pfJ2N4AtIxy]) {
    _fyPleHbvTLqu.d(pCtetib9xbsw);
    if (pACIEMbFgSf != null) _fyPleHbvTLqu.d('Error: $pACIEMbFgSf');
    if (pfJ2N4AtIxy != null) _fyPleHbvTLqu.d('StackTrace: $pfJ2N4AtIxy');
  }

  void i(dynamic pWiZwOt06Mjb,
      [dynamic p04jDvLcK1i, StackTrace? puUQIucxn9l3]) {
    _fyPleHbvTLqu.i(pWiZwOt06Mjb);
    if (p04jDvLcK1i != null) _fyPleHbvTLqu.i('Error: $p04jDvLcK1i');
    if (puUQIucxn9l3 != null) _fyPleHbvTLqu.i('StackTrace: $puUQIucxn9l3');
  }

  void w(dynamic p8dwKUbomktW,
      [dynamic pkG2lXbS3aEo, StackTrace? pZ09mlV6W7L]) {
    _fyPleHbvTLqu.w(p8dwKUbomktW);
    if (pkG2lXbS3aEo != null) _fyPleHbvTLqu.w('Error: $pkG2lXbS3aEo');
    if (pZ09mlV6W7L != null) _fyPleHbvTLqu.w('StackTrace: $pZ09mlV6W7L');
  }

  void e(dynamic pxNDKic9wTLt,
      [dynamic pfRay3bgXFzt, StackTrace? pviY5cY2U5P]) {
    _fyPleHbvTLqu.e(pxNDKic9wTLt);
    if (pfRay3bgXFzt != null) _fyPleHbvTLqu.e('Error: $pfRay3bgXFzt');
    if (pviY5cY2U5P != null) _fyPleHbvTLqu.e('StackTrace: $pviY5cY2U5P');
  }

  void f(dynamic pJndKpbi44Ug,
      [dynamic pYTteeyC3jz, StackTrace? pcOO9QbfHsrU]) {
    // Map fatal to the highest severity available
    _fyPleHbvTLqu.wtf(pJndKpbi44Ug);
    if (pYTteeyC3jz != null) _fyPleHbvTLqu.wtf('Error: $pYTteeyC3jz');
    if (pcOO9QbfHsrU != null) _fyPleHbvTLqu.wtf('StackTrace: $pcOO9QbfHsrU');
  }
}

class _tLQyIcb33uGcb extends LogOutput {
  @override
  void output(OutputEvent event) {
    for (final line in event.lines) {
      dev.log(line,
          name: _obfStr(<int>[
            12,
            209,
            108,
            224,
            89,
            32,
            91,
            180,
            34,
            98,
            32,
            21
          ], <int>[
            79,
            50,
            61,
            138,
            201,
            197,
            163,
            110,
            215
          ], <int>[
            118,
            228,
            243,
            239,
            26,
            196,
            230,
            33,
            56,
            165,
            175,
            9,
            30,
            217,
            16,
            147
          ]));
    }
  }
}

class _tWuhLib2dip2 extends LogFilter {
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
final tSDKdBDBsne vSHuVqccsSzm = tSDKdBDBsne();
