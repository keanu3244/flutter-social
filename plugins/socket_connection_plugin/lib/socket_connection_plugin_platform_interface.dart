import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'socket_connection_plugin_method_channel.dart';

abstract class SocketConnectionPluginPlatform extends PlatformInterface {
  /// Constructs a SocketConnectionPluginPlatform.
  SocketConnectionPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static SocketConnectionPluginPlatform _instance = MethodChannelSocketConnectionPlugin();

  /// The default instance of [SocketConnectionPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelSocketConnectionPlugin].
  static SocketConnectionPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [SocketConnectionPluginPlatform] when
  /// they register themselves.
  static set instance(SocketConnectionPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
