import 'package:get/get.dart';

class H5WebState {
  H5WebState();

  final RxnString initialUrl = RxnString();
  final RxBool isLoading = true.obs;
  final RxBool isVideoInitialized = false.obs;
  // 是否需要播放加载视频
  final RxBool shouldPlayLoadingVideo = false.obs;
  // H5 传递的导航栏标题，存在时优先展示
  final RxnString preferredNavTitle = RxnString();
  // H5 传递的导航栏展示开关：1 显示，0 隐藏，null 表示未指定，由客户端自行判断
  final RxnInt showBarPreference = RxnInt();
  final RxInt progress = 0.obs;
  // 是否追加了原始参数
  final RxBool isAppendedOriginalParams = false.obs;
  final RxString pageTitle = ''.obs;
  final RxBool isNativeNavbarEnabled = false.obs;
  final RxnString currentUrl = RxnString();
}
