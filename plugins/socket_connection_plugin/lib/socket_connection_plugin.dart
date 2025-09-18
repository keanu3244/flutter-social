
import 'socket_connection_plugin_platform_interface.dart';

class SocketConnectionPlugin {
  Future<String?> getPlatformVersion() {
    return SocketConnectionPluginPlatform.instance.getPlatformVersion();
  }
}
