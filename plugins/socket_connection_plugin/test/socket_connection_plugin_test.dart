import 'package:flutter_test/flutter_test.dart';
import 'package:socket_connection_plugin/socket_connection_plugin.dart';
import 'package:socket_connection_plugin/socket_connection_plugin_platform_interface.dart';
import 'package:socket_connection_plugin/socket_connection_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockSocketConnectionPluginPlatform
    with MockPlatformInterfaceMixin
    implements SocketConnectionPluginPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final SocketConnectionPluginPlatform initialPlatform = SocketConnectionPluginPlatform.instance;

  test('$MethodChannelSocketConnectionPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelSocketConnectionPlugin>());
  });

  test('getPlatformVersion', () async {
    SocketConnectionPlugin socketConnectionPlugin = SocketConnectionPlugin();
    MockSocketConnectionPluginPlatform fakePlatform = MockSocketConnectionPluginPlatform();
    SocketConnectionPluginPlatform.instance = fakePlatform;

    expect(await socketConnectionPlugin.getPlatformVersion(), '42');
  });
}
