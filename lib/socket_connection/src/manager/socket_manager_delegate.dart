abstract class SocketManagerDelegate {
  void onManagerConnectionAvailable();

  void onManagerConnectionClosed([int code = 0, String? reason]);

  void onManagerError(int code, String message);

  int getHeartbeatIntervalSeconds();

  int getTimeoutSeconds();

  String getHost();

  int getPort();

  int getUid();
}
