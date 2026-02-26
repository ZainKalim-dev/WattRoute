import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wattroute/core/routes/app_pages.dart';
import 'package:wattroute/core/routes/app_routes.dart';
import 'package:wattroute/core/theme/app_theme.dart';
import 'package:camera/camera.dart';

// Core imports (tumhare structure ke hisab se)main

// Optional: Agar splash screen bana rahe ho to uncomment kar dena
// import 'package:wattroute/app/modules/splash/views/splash_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,

      builder: (context, child) {
        return GetMaterialApp(
          // ------------------ GetX Settings ------------------
          debugShowCheckedModeBanner: false,
          title: 'WattRoute', // App name
          // ------------------ Theme (Dark mode heavy app ke liye) ------------------
          theme: AppTheme.lightTheme, // Agar light bhi support karna ho
          darkTheme: AppTheme
              .darkTheme, // Primary dark theme (tumhare designs teal + dark bg)
          themeMode: ThemeMode.dark, // Force dark mode (designs ke mutabiq)
          // ------------------ Routing (Named Routes - Professional way) ------------------
          initialRoute: AppRoutes
              .splash, // Ya AppRoutes.login / AppRoutes.permissions agar splash nahi
          getPages: AppPages.routes, // Sab routes yahan se aayenge
          // Optional: Default transition
          // defaultTransition: Transition.fadeIn,
          // transitionDuration: const Duration(milliseconds: 300),

          // Home fallback (sirf testing ke liye, production mein initialRoute use karo)
          // home: const Test() , // Agar routes use nahi kar rahe to

          // Builder to apply global overlays/snackbars etc. if needed
          builder: (context, child) {
            return MediaQuery(
              // Font scale fix (user system font size change na kare app ko)
              data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
              child: child!,
            );
          },
        );
      },
    );
  }
}