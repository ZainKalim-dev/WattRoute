import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:wattroute/core/routes/app_routes.dart';
import 'package:wattroute/modules/auth/controllers/login_controller.dart';

import '../../../../widgets/common/custom_text_field.dart';
import '../../../../widgets/common/custom_button.dart';
import '../../../../widgets/common/glass_card.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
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
    final controller = Get.find<LoginController>();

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
            opacity: 0.80,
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
                  // Logo + App Name
                  // SvgPicture.asset(
                  //   'assets/images/appLogo.svg',
                  //   width: 132.w, // assuming you're using flutter_screenutil
                  //   height: 86.6.h,
                  //   fit: BoxFit.contain,
                  // ),
                  Image.asset('assets/images/logo.png', fit: BoxFit.contain),
                  Text(
                    'WattRoute',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFFFFFFF),
                      fontFamily: 'DrizyWiggy',
                    ),
                  ),

                  SizedBox(height: 100.h),

                  // Glassmorphism Card
                  SizedBox(
                    // height: 327.h,
                    width: 327.w,
                    child: GlassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome Back!',
                            style: TextStyle(
                              fontSize: 28.sp,
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Raleway',
                              color: Color(0xFFFFFFFF), // ← solid white
                            ),
                          ),
                          SizedBox(height: 20.h),

                          // Email Field
                          CustomTextField(
                            label: 'Email Address',
                            controller: controller.emailController,
                          ),
                          SizedBox(height: 14.h),

                          // Password Field
                          Obx(
                            () => CustomTextField(
                              label: 'Password',
                              controller: controller.passwordController,
                              isPassword: true,
                              obscureText: controller.obscurePassword.value,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  controller.obscurePassword.value
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: Color(0xFFFFFFFF), // ← solid white
                                ),
                                onPressed: controller.togglePasswordVisibility,
                              ),
                            ),
                          ),

                          // Forgot Password
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {
                                Get.toNamed(AppRoutes.forgotPassword);
                              },
                              child: Text(
                                'Forgot Password?',
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Raleway',
                                  color: Colors.white70,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),

                          // Login Button
                          Obx(
                            () => CustomButton(
                              text: 'Login',
                              onPressed: controller.login,
                              isLoading: controller.isLoading.value,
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
