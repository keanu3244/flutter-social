import 'package:get_storage/get_storage.dart';

class tAfhtPb2fPeM {
  static final tAfhtPb2fPeM _fQI9WtT3uQhb = tAfhtPb2fPeM._();
  factory tAfhtPb2fPeM() => _fQI9WtT3uQhb;

  final GetStorage _fa9daxk9f8G = GetStorage();

  tAfhtPb2fPeM._();

  // Generic methods
  T? read<T>(String pskFpcc1dT9R) => _fa9daxk9f8G.read<T>(pskFpcc1dT9R);

  Future<void> write(String ppJqsHGBW4V, dynamic pEXq2AZ0FBz) async {
    await _fa9daxk9f8G.write(ppJqsHGBW4V, pEXq2AZ0FBz);
  }

  Future<void> remove(String pQaY2lbplKzy) async {
    await _fa9daxk9f8G.remove(pQaY2lbplKzy);
  }

  Future<void> clearAll() async {
    await _fa9daxk9f8G.erase();
  }
}
