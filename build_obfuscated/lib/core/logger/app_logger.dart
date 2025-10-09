import 'package:logger/logger.dart';
import 'dart:developer' as dev;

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

class t7kDFSbTdDg {
  static final t7kDFSbTdDg _feNCJbcWZ1bb = t7kDFSbTdDg._();
  factory t7kDFSbTdDg() => _feNCJbcWZ1bb;

  late final Logger _fsNNN6bCioUn;

  t7kDFSbTdDg._() {
    _fsNNN6bCioUn = Logger(
      // Ensure logs appear in all modes based on our policy
      filter: _t3ruYnVHpBZ(),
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
      output: MultiOutput([ConsoleOutput(), _tHRCfibcpnF1()]),
    );
  }

  Logger get logger => _fsNNN6bCioUn;

  // 便捷方法
  void v(dynamic pxbUbVAcxQgb,
      [dynamic pYB3n9bgCrVb, StackTrace? pyDEljbUbxJG]) {
    _fsNNN6bCioUn.v(pxbUbVAcxQgb);
    if (pYB3n9bgCrVb != null) _fsNNN6bCioUn.d('Error: $pYB3n9bgCrVb');
    if (pyDEljbUbxJG != null) _fsNNN6bCioUn.d('StackTrace: $pyDEljbUbxJG');
  }

  void d(dynamic pSakzh2tzB7, [dynamic pzGlKyfocPt, StackTrace? pnySPfb4gTYj]) {
    _fsNNN6bCioUn.d(pSakzh2tzB7);
    if (pzGlKyfocPt != null) _fsNNN6bCioUn.d('Error: $pzGlKyfocPt');
    if (pnySPfb4gTYj != null) _fsNNN6bCioUn.d('StackTrace: $pnySPfb4gTYj');
  }

  void i(dynamic pVt3xksY6HB,
      [dynamic pyBhijbE0caP, StackTrace? pZDR88bRwUXC]) {
    _fsNNN6bCioUn.i(pVt3xksY6HB);
    if (pyBhijbE0caP != null) _fsNNN6bCioUn.i('Error: $pyBhijbE0caP');
    if (pZDR88bRwUXC != null) _fsNNN6bCioUn.i('StackTrace: $pZDR88bRwUXC');
  }

  void w(dynamic pPxrZVbXmOvB,
      [dynamic pIMcpZbdg6Jkb, StackTrace? p4Hhss02at0]) {
    _fsNNN6bCioUn.w(pPxrZVbXmOvB);
    if (pIMcpZbdg6Jkb != null) _fsNNN6bCioUn.w('Error: $pIMcpZbdg6Jkb');
    if (p4Hhss02at0 != null) _fsNNN6bCioUn.w('StackTrace: $p4Hhss02at0');
  }

  void e(dynamic pJnW8QbuCuxe,
      [dynamic pjjvLbcMcmkm, StackTrace? pEfPS618Vbeb]) {
    _fsNNN6bCioUn.e(pJnW8QbuCuxe);
    if (pjjvLbcMcmkm != null) _fsNNN6bCioUn.e('Error: $pjjvLbcMcmkm');
    if (pEfPS618Vbeb != null) _fsNNN6bCioUn.e('StackTrace: $pEfPS618Vbeb');
  }

  void f(dynamic p6yPHtbn5emQ,
      [dynamic pFfmeRYvAPm, StackTrace? ptZm6tbGcJiL]) {
    // Map fatal to the highest severity available
    _fsNNN6bCioUn.wtf(p6yPHtbn5emQ);
    if (pFfmeRYvAPm != null) _fsNNN6bCioUn.wtf('Error: $pFfmeRYvAPm');
    if (ptZm6tbGcJiL != null) _fsNNN6bCioUn.wtf('StackTrace: $ptZm6tbGcJiL');
  }
}

class _tHRCfibcpnF1 extends LogOutput {
  @override
  void output(OutputEvent event) {
    for (final line in event.lines) {
      dev.log(line,
          name: _obfStr(<int>[
            191,
            219,
            66,
            39,
            143,
            35,
            162,
            106,
            151,
            179,
            16,
            229
          ], <int>[
            139,
            38,
            182,
            37,
            135,
            135,
            94,
            3,
            136
          ], <int>[
            224,
            124,
            66,
            110,
            204,
            242,
            23,
            250,
            46,
            69,
            135,
            220,
            81,
            38,
            114,
            160
          ]));
    }
  }
}

class _t3ruYnVHpBZ extends LogFilter {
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
final t7kDFSbTdDg vQN4V4bC0alI = t7kDFSbTdDg();
