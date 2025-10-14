import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkMonitor {
  NetworkMonitor();

  bool _isAvailable = true;
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  void Function(bool available)? onAvailabilityChanged;

  bool get isAvailable => _isAvailable;

  Future<void> startMonitoring() async {
    _subscription ??=
        Connectivity().onConnectivityChanged.listen((results) {
      final available = results.any(
        (element) => element != ConnectivityResult.none,
      );
      _handleChange(available);
    });
    final initial = await Connectivity().checkConnectivity();
    final initialAvailable = initial.any(
      (element) => element != ConnectivityResult.none,
    );
    _handleChange(initialAvailable);
  }

  Future<void> stopMonitoring() async {
    await _subscription?.cancel();
    _subscription = null;
  }

  void dispose() {
    stopMonitoring();
  }

  void _handleChange(bool available) {
    if (_isAvailable == available) {
      return;
    }
    _isAvailable = available;
    onAvailabilityChanged?.call(_isAvailable);
  }
}
