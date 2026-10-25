import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:paysecure/controllers/app_controller.dart';
import 'package:paysecure/utils/app_constants.dart';
import 'package:paysecure/utils/services/localstorage/hive.dart';
import 'package:get/get.dart';
import 'package:paysecure/views/widgets/mediaquery_extension.dart';
import 'package:paysecure/views/widgets/text_theme_extension.dart';
import '../../../config/app_colors.dart';
import '../../../routes/routes_name.dart';
import '../../../utils/services/localstorage/keys.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  AppController appController = Get.find<AppController>();
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  @override
  void initState() {
    _controller = AnimationController(duration: const Duration(seconds: 2), vsync: this)..repeat(reverse: true);
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _fadeAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    Future.delayed(const Duration(seconds: 3), () {
      HiveHelp.read(Keys.token) != null
          ? Get.offAllNamed(RoutesName.bottomNavBar)
          : HiveHelp.read(Keys.isNewUser) != null
          ? Get.offAllNamed(RoutesName.loginScreen)
          : Get.offAllNamed(RoutesName.onbordingScreen);
    });
    AppController.to.getBasicCtrl();

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.mQuery.width,
      height: context.mQuery.height,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage("$rootImageDir/splash_bg.webp"), fit: BoxFit.cover),
      ),
      child: Scaffold(
        backgroundColor: AppColors.mainColor.withValues(alpha: .9),
        body: SizedBox(
          width: context.mQuery.width,
          height: context.mQuery.height,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _scaleAnimation.value,
                    child: Opacity(
                      opacity: _fadeAnimation.value,
                      child: Container(
                        width: 156.h,
                        height: 156.h,
                        padding: EdgeInsets.all(40.h),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.mainColor, width: 5.h),
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [AppColors.splashGradient1, AppColors.splashGradient2],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                        ),
                        child: Image.asset("$rootImageDir/splash_middle.webp", fit: BoxFit.cover),
                      ),
                    ),
                  );
                },
              ),
              Positioned(
                bottom: 130.h,
                left: 0,
                child: Image.asset(
                  "$rootImageDir/splash_vector_left.webp",
                  color: AppColors.splashGradient2.withValues(alpha: .3),
                ),
              ),
              Positioned(
                bottom: 130.h,
                right: 0,
                child: Image.asset(
                  "$rootImageDir/splash_vector_right.webp",
                  color: AppColors.splashGradient2.withValues(alpha: .3),
                ),
              ),
              Positioned(
                bottom: 70.h,
                left: 0,
                right: 0,
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 130.w,
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: 43.h,
                        height: 43.h,
                        decoration: BoxDecoration(color: AppColors.blackColor, shape: BoxShape.circle),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              left: 7.w,
                              child: AnimatedTextKit(
                                animatedTexts: [
                                  ColorizeAnimatedText(
                                    'BlockCust.....',
                                    speed: Duration(milliseconds: 300),
                                    textStyle: context.t.titleLarge!.copyWith(
                                      fontSize: 32.sp,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.whiteColor,
                                    ),
                                    colors: [AppColors.whiteColor, AppColors.blackColor],
                                  ),
                                ],
                                isRepeatingAnimation: false,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
