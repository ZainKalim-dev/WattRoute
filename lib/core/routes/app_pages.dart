import 'package:get/get.dart';
import 'package:wattroute/core/routes/app_routes.dart';
import 'package:wattroute/modules/auth/bindings/auth_binding.dart';
import 'package:wattroute/modules/auth/views/change_password_view.dart';
import 'package:wattroute/modules/auth/views/forgot_otp_view.dart';
import 'package:wattroute/modules/auth/views/forgot_password_view.dart';
import 'package:wattroute/modules/auth/views/login_otp_view.dart';
import 'package:wattroute/modules/auth/views/login_view.dart';
import 'package:wattroute/modules/confirm_completion/bindings/confirm_completion_binding.dart';
import 'package:wattroute/modules/confirm_completion/views/confirm_completion_view.dart';
import 'package:wattroute/modules/home/bindings/home_binding.dart';
import 'package:wattroute/modules/home/views/home_view.dart';
import 'package:wattroute/modules/map/bindings/arrival_map_binding.dart';
import 'package:wattroute/modules/map/views/arrival_map_view.dart';
import 'package:wattroute/modules/navigation/binding/navigation-binding.dart';
import 'package:wattroute/modules/navigation/controller/route-overview-controller.dart';
import 'package:wattroute/modules/navigation/views/active-navigation-view.dart';
import 'package:wattroute/modules/navigation/views/route-overview.dart';
import 'package:wattroute/modules/route/bindings/route_binding.dart';
import 'package:wattroute/modules/route/views/route_view.dart';
import 'package:wattroute/modules/notifications/bindings/notifications_binding.dart';
import 'package:wattroute/modules/notifications/views/notifications_view.dart';
import 'package:wattroute/modules/permissions/bindings/permission_binding.dart';
import 'package:wattroute/modules/permissions/views/enable_camera_view.dart';
import 'package:wattroute/modules/permissions/views/enable_location_view.dart';
import 'package:wattroute/modules/profile/bindings/profile_binding.dart';
import 'package:wattroute/modules/profile/views/profile_view.dart';
import 'package:wattroute/modules/route_dashboard/bindings/route_dashboard_binding.dart';
import 'package:wattroute/modules/route_dashboard/views/route_dashboard_view.dart';
import 'package:wattroute/modules/schedule/bindings/schedule_binding.dart';
import 'package:wattroute/modules/schedule/views/schedule_view.dart';
import 'package:wattroute/modules/setting/bindings/settings_binding.dart';
import 'package:wattroute/modules/setting/views/settings_view.dart';
import 'package:wattroute/modules/splash/bindings/splash_binding.dart';
import 'package:wattroute/modules/splash/views/splash_view.dart';
import 'package:wattroute/modules/stop_details/bindings/stop_details_binding.dart';
import 'package:wattroute/modules/stop_details/views/stop_details_view.dart';
import 'package:wattroute/modules/stop_notes/bindings/stop_notes_binding.dart';
import 'package:wattroute/modules/stop_notes/views/stop_notes_view.dart';

// Import all views + bindings
// ... import other modules similarly

class AppPages {
  AppPages._();

  static const INITIAL = AppRoutes.splash;

  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.loginOtp,
      page: () => const LoginOtpView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.forgotOtp,
      page: () => const ForgotOtpView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.changePassword,
      page: () => const ChangePasswordView(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.enableLocation,
      page: () => const EnableLocationView(),
      binding: PermissionBinding(),
    ),
    GetPage(
      name: AppRoutes.enableCamera,
      page: () => const EnableCameraView(),
      binding: PermissionBinding(),
    ),
    GetPage(
      name: AppRoutes.route,
      page: () => RouteView(),
      binding: RouteBinding(),
    ),
    GetPage(
      name: AppRoutes.schedule,
      page: () =>  ScheduleView(),
      binding: ScheduleBinding(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: AppRoutes.notifications,
      page: () => const NotificationsView(),
      binding: NotificationsBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeViewBinding(),
    ),
    GetPage(
      name: AppRoutes.stopDetails,
      page: () => const StopDetailsView(),
      binding: StopDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.stopNotes,
      page: () => const StopNotesView(),
      binding: StopNotesBinding(),
    ),
    GetPage(
      name: AppRoutes.confirmCompletion,
      page: () => const ConfirmCompletionView(),
      binding: ConfirmCompletionBinding(),
    ),
    GetPage(
      name: AppRoutes.routedashboard,
      page: () => const RouteDashboardView(),
      binding: RouteDashboardBinding(),
    ),
    GetPage(
      name: AppRoutes.arrivalMap,
      page: () => const ArrivalMapView(),
      binding: ArrivalMapBinding(),
    ),
    GetPage(
      name: AppRoutes.routeActive,
      page: () => const ActiveNavigationView(),
      binding: NavigationBinding(),
    ),
    GetPage(
      name: AppRoutes.routeOverView,
      page: () => const RouteOverviewView(),
      binding: NavigationBinding(),
    ),
    // Add all other GetPage() here similarly
    // Example:
    // GetPage(name: AppRoutes.home, page: () => HomeView(), binding: HomeBinding(),
  ];
}
