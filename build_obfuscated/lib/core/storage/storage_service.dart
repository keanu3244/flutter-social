import 'package:get_storage/get_storage.dart';

class tqHDOpcEBrUD {
  static final tqHDOpcEBrUD _fVjjZdbF9b2z = tqHDOpcEBrUD._();
  factory tqHDOpcEBrUD() => _fVjjZdbF9b2z;

  final GetStorage _fh35lwprulh = GetStorage();

  tqHDOpcEBrUD._();

  // Generic methods
  T? read<T>(String pZ1RRhcghbRbb) => _fh35lwprulh.read<T>(pZ1RRhcghbRbb);

  Future<void> write(String pCVGx7FXafjb, dynamic pFeHuKZHUHfb) async {
    await _fh35lwprulh.write(pCVGx7FXafjb, pFeHuKZHUHfb);
  }

  Future<void> remove(String pisgerbyM8Vd) async {
    await _fh35lwprulh.remove(pisgerbyM8Vd);
  }

  Future<void> clearAll() async {
    await _fh35lwprulh.erase();
  }
}
