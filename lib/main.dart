import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:test_mobile/app/utils/app_config.dart';
import 'package:test_mobile/app/utils/screen_dimensions.dart';
import 'package:test_mobile/generated/locales.g.dart';

import 'app/routes/app_pages.dart';

Future <void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  AppConfig.setup();
  runApp(
    ScreenUtilInit(
      designSize: ScreenUtil.defaultSize,
      minTextAdapt: true,
      splitScreenMode: true,
      builder:
          (context, child) => GetMaterialApp(
            title: "To-Do List",
            initialRoute: AppPages.INITIAL,
            getPages: AppPages.routes,
            translationsKeys: AppTranslation.translations,
            locale: Get.deviceLocale ?? Locale('en', "US"),
            fallbackLocale: Locale('en', 'US'),
            builder:
                (context, child) => Container(
                  child: ResponsiveBreakpoints.builder(
                    child: ClampingScrollWrapper.builder(
                      context,
                      MaxWidthBox(maxWidth: 1200, child: child!),
                    ),
                    breakpoints: ScreenDimensions.breakpoints,
                    breakpointsLandscape: ScreenDimensions.breakpointsLandscape,
                  ),
                ),
          ),
    ),
  );
}
