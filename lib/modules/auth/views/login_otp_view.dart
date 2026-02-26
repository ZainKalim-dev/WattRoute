import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:video_player/video_player.dart';
import 'package:wattroute/modules/auth/controllers/login_otp_controller.dart';

import '../../../../widgets/common/custom_button.dart';
import '../../../../widgets/common/glass_card.dart';

class LoginOtpView extends StatefulWidget {
  const LoginOtpView({super.key});

  @override
  State<LoginOtpView> createState() => _LoginOtpViewState();
}

class _LoginOtpViewState extends State<LoginOtpView> {
  late VideoPlayerController _videoController;
  bool _isVideoInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    _videoController = VideoPlayerController.asset(
      'assets/images/background_video.mp4',
    );
    await _videoController.initialize();
    _videoController.setLooping(true);
    _videoController.play();
    if (mounted) {
      setState(() {
        _isVideoInitialized = true;
      });
    }
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LoginOtpController>();

    final defaultPinTheme = PinTheme(
      width: 39.17.w,
      height: 45.h,
      textStyle: TextStyle(
        fontSize: 24.sp,
        color: Color(0xFFFFFFFF), // ← solid white
        fontFamily: 'Raleway',
      ),
      decoration: BoxDecoration(
        // color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
    );

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Video
          if (_isVideoInitialized)
            SizedBox.expand(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: _videoController.value.size.width,
                  height: _videoController.value.size.height,
                  child: VideoPlayer(_videoController),
                ),
              ),
            )
          else
            Container(color: const Color(0xFF0F2624)),

          Opacity(
            opacity: 0.85,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.0, 0.35, 0.80, 1.0],
                  colors: [
                    Color(0xFF259EAB),
                    Color(0xFF3375A2),
                    Color(0xFF3C709A),
                    Color(0xFF54A877),
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  SizedBox(height: 20.h),
                  // Logo
                  // SvgPicture.asset(
                  //   'assets/images/appLogo.svg',
                  //   width: 132.w, // assuming you're using flutter_screenutil
                  //   height: 86.6.h,
                  //   fit: BoxFit.contain,
                  // ),
                  Image.asset(
                    'assets/images/logo.png', // ← path must match pubspec.yaml exactly
                    fit: BoxFit.contain,
                  ),
                  Text(
                    'WattRoute',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFFFFFFF),
                      fontFamily: 'DrizyWiggy',
                    ),
                  ),

                  SizedBox(height: 130.h),

                  // Glass Card
                  SizedBox(
                    width: 327.w,
                    // height: 230.h,
                    child: GlassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Enter OTP Code',
                            style: TextStyle(
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Raleway',
                              color: Color(0xFFFFFFFF), // ← solid white
                            ),
                          ),
                          SizedBox(height: 20.h),
                          Text(
                            'Enter OTP Code',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Raleway',
                              color: Color(0xFFFFFFFF), // ← solid white
                            ),
                          ),
                          SizedBox(height: 8.h),

                          // Pinput OTP fields
                          Pinput(
                            controller: controller.pinController,
                            length: 6,
                            defaultPinTheme: defaultPinTheme,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            focusedPinTheme: defaultPinTheme.copyWith(
                              decoration: defaultPinTheme.decoration!.copyWith(
                                // border: Border.all(
                                //   color: const Color(0xFF00BFA5),
                                //   width: 2,
                                // ),
                              ),
                            ),
                            submittedPinTheme: defaultPinTheme.copyWith(
                              decoration: defaultPinTheme.decoration!.copyWith(
                                // color: const Color(0xFF00BFA5).withOpacity(0.2),
                              ),
                            ),
                            showCursor: true,
                            cursor: const Text(
                              '-',
                              style: TextStyle(
                                color: Color(0xFF00BFA5),
                                fontSize: 22,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            onCompleted: (pin) {
                              // Auto verify on complete (optional)
                              // controller.verifyOtp();
                            },
                          ),

                          SizedBox(height: 25.h),

                          Obx(
                            () => CustomButton(
                              text: 'Verify OTP Code',
                              onPressed: controller.verifyOtp,
                              isLoading: controller.isVerifying.value,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
