import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 应用主题统一配置
/// 将 ThemeData 抽离，便于集中维护与复用
class AppTheme {
  /// 构建浅色主题
  static ThemeData light() {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      useMaterial3: true,
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        height: 46.h,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        surfaceTintColor: Colors.white,
        toolbarHeight: 46.h,
        iconTheme: IconThemeData(size: 24.r),
        actionsIconTheme: IconThemeData(size: 24.r),
      ),
      scaffoldBackgroundColor: Colors.white,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
      ),
    );
  }
}
