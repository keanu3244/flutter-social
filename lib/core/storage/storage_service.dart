import 'package:get_storage/get_storage.dart';

import '../../constants/storage_keys.dart';

class StorageService {
  static final StorageService _instance = StorageService._();
  factory StorageService() => _instance;

  final GetStorage _storage = GetStorage();

  StorageService._();

  // Generic methods
  T? read<T>(StorageKey key) => _storage.read<T>(key.value);

  Future<void> write(StorageKey key, dynamic value) async {
    await _storage.write(key.value, value);
  }

  Future<void> remove(StorageKey key) async {
    await _storage.remove(key.value);
  }

  Future<void> clearAll() async {
    await _storage.erase();
  }
}
