import 'package:get_storage/get_storage.dart';
import '../../constants/storage_keys.dart';

class StorageService {
  static final StorageService _instance = StorageService._();
  factory StorageService() => _instance;

  final GetStorage _storage = GetStorage();

  StorageService._();

  // Token management
  String? get authToken => _storage.read(StorageKeys.authToken);
  
  Future<void> setAuthToken(String token) async {
    await _storage.write(StorageKeys.authToken, token);
  }

  Future<void> removeAuthToken() async {
    await _storage.remove(StorageKeys.authToken);
  }

  bool get hasAuthToken => authToken != null && authToken!.isNotEmpty;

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