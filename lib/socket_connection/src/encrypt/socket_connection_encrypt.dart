abstract class SocketConnectionEncrypt {
  List<int> rc4(List<int> data, String key);

  List<int> rsaEncrypt(List<int> data, String publicKey);
}
