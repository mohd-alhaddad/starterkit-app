import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starterkit_mobile/app.dart';
import 'package:starterkit_mobile/src/core/extensions/extensions.dart';

class ScreenUtilInitApp extends StatelessWidget {
  const ScreenUtilInitApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(440, 956),
      minTextAdapt: true,
      splitScreenMode: true,
      enableScaleWH: () => !context.isDesktop,
      child: const App(),
    );
  }
}
