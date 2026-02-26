import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:wattroute/modules/auth/controllers/forgot_password_controller.dart';

import '../../../../widgets/common/custom_text_field.dart';
import '../../../../widgets/common/custom_button.dart';
import '../../../../widgets/common/glass_card.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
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
    final controller = Get.find<ForgotPasswordController>();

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
                  // SizedBox(height: 40.h),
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
                      fontFamily: 'DrizyWiggy',
                    ),
                  ),

                  SizedBox(height: 130.h),

                  GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Forgot Password?',
                          style: TextStyle(
                            fontSize: 28.sp,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Raleway',
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 20.h),

                        CustomTextField(
                          label: 'Email Address',
                          controller: controller.emailController,
                        ),

                        SizedBox(height: 25.h),

                        Obx(
                          () => CustomButton(
                            text: 'Send Code',
                            onPressed: controller.sendCode,
                            isLoading: controller.isSending.value,
                          ),
                        ),
                      ],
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
