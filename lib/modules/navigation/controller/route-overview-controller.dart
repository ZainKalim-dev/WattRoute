import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:async';
import '../../../core/routes/app_routes.dart';

class RouteOverviewController extends GetxController {
  GoogleMapController? mapController;
  final Completer<GoogleMapController> mapCompleter = Completer();

  // Route data
  final routeNumber = 'Route #4028'.obs;
  final routeDate = 'Oct 24'.obs;
  final routeStatus = 'Optimized for efficiency'.obs;
  final statusBadge = 'On Track'.obs;

  // Route stats
  final totalStops = '4h 15m'.obs;
  final estimatedTime = '4h 15m'.obs;
  final totalMiles = '85'.obs;

  // Map markers
  final Set<Marker> markers = <Marker>{}.obs;
  final Set<Polyline> polylines = <Polyline>{}.obs;

  // Map camera position (San Francisco area)
  static const CameraPosition initialPosition = CameraPosition(
    target: LatLng(37.7749, -122.4194),
    zoom: 12.0,
  );

  @override
  void onInit() {
    super.onInit();
    _initializeRouteData();
  }

  void _initializeRouteData() {
    // Create route markers
    markers.addAll([
      Marker(
        markerId: const MarkerId('start'),
        position: const LatLng(37.7849, -122.4094),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueCyan),
        infoWindow: const InfoWindow(title: 'Current Location'),
      ),
      Marker(
        markerId: const MarkerId('nextStop'),
        position: const LatLng(37.7649, -122.4294),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        infoWindow: const InfoWindow(title: 'Next Stop'),
      ),
      Marker(
        markerId: const MarkerId('stop3'),
        position: const LatLng(37.7549, -122.4394),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ),
    ]);

    // Create route polyline
    polylines.add(
      Polyline(
        polylineId: const PolylineId('route'),
        points: const [
          LatLng(37.7849, -122.4094),
          LatLng(37.7749, -122.4194),
          LatLng(37.7649, -122.4294),
          LatLng(37.7549, -122.4394),
        ],
        color: const Color(0xFF3B82C4),
        width: 5,
      ),
    );
  }

  void onMapCreated(GoogleMapController controller) {
    if (!mapCompleter.isCompleted) {
      mapCompleter.complete(controller);
      mapController = controller;
    }
  }

  void refreshRoute() {
    Get.snackbar(
      'Refreshing',
      'Updating route information...',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void startNavigation() {
    // Get.toNamed(AppRoutes.activeNavigation);
  }

  @override
  void onClose() {
    mapController?.dispose();
    super.onClose();
  }
}