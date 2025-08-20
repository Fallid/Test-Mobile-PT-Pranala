import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:test_mobile/app/routes/app_pages.dart';
import 'package:test_mobile/generated/locales.g.dart';

import '../controllers/splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset('assets/svg/splash_illust.svg'),
          SizedBox(height: 1.h),
          Text(
            LocaleKeys.splash_header_title.tr,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18.sp,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 0.01.sh),
          SizedBox(
            width: 0.8.sw,
            child: Text(
              LocaleKeys.splash_header_sub_title.tr,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 12.sp,
                color: Colors.black,
              ),
            ),
          ),
          SizedBox(height: 0.01.sh),
          OutlinedButton(
            onPressed: () => Get.toNamed(Routes.HOME),
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.blueAccent),
            ),
            child: Text("Lets Start", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
