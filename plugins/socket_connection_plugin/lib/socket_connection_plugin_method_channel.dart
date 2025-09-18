import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'socket_connection_plugin_platform_interface.dart';

/// An implementation of [SocketConnectionPluginPlatform] that uses method channels.
class MethodChannelSocketConnectionPlugin extends SocketConnectionPluginPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('socket_connection_plugin');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
