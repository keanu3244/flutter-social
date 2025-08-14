import 'package:get_storage/get_storage.dart';

class StorageService {
  static final StorageService _instance = StorageService._();
  factory StorageService() => _instance;

  final GetStorage _storage = GetStorage();

  StorageService._();

  // Generic methods
  T? read<T>(String key) => _storage.read<T>(key);
  
  Future<void> write(String key, dynamic value) async {
    await _storage.write(key, value);
  }

  Future<void> remove(String key) async {
    await _storage.remove(key);
  }

  Future<void> clearAll() async {
    await _storage.erase();
  }
}