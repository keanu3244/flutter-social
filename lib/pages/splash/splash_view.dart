import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'splash_logic.dart';

class SplashView extends GetView<SplashLogic> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120.w,
              height: 120.h,
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(60.r),
              ),
              child: Icon(
                Icons.video_call,
                size: 60.sp,
                color: Colors.blue,
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              'Inke 1v1',
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 40.h),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}