import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:async';

class ActiveNavigationController extends GetxController {
  GoogleMapController? mapController;
  final Completer<GoogleMapController> mapCompleter = Completer();

  // Navigation data
  final distance = '200 '.obs;
  final instruction = 'Turn Right'.obs;
  final streetName = 'on to Market St'.obs;
  final speedLimit = '35'.obs;
  final currentSpeed = '42'.obs;

  // Next stop data
  final nextStopTitle = 'HVAC Repair - Smith\n Residence'.obs;
  final nextStopAddress = '1245 Willow Creek Blvd, San Francisco,CA'.obs;
  final isVipClient = true.obs;
  final arrivalTime = '10:45'.obs;
  final timeLeft = '12 min'.obs;
  final distanceLeft = '4.2 mi'.obs;

  // Map markers
  final Set<Marker> markers = <Marker>{}.obs;
  final Set<Polyline> polylines = <Polyline>{}.obs;

  // Map camera position - closer view for navigation
  static const CameraPosition initialPosition = CameraPosition(
    target: LatLng(37.7749, -122.4194),
    zoom: 15.0,
    bearing: 45.0,
    tilt: 45.0,
  );

  @override
  void onInit() {
    super.onInit();
    _initializeNavigationData();
    _startSpeedUpdates();
  }

  void _initializeNavigationData() {
    // Current location marker
    markers.add(
      Marker(
        markerId: const MarkerId('currentLocation'),
        position: const LatLng(37.7749, -122.4194),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueCyan),
      ),
    );

    // Destination marker
    markers.add(
      Marker(
        markerId: const MarkerId('destination'),
        position: const LatLng(37.7649, -122.4094),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        infoWindow: InfoWindow(title: nextStopTitle.value),
      ),
    );

    // Navigation route
    polylines.add(
      Polyline(
        polylineId: const PolylineId('navRoute'),
        points: const [
          LatLng(37.7749, -122.4194),
          LatLng(37.7729, -122.4154),
          LatLng(37.7689, -122.4134),
          LatLng(37.7649, -122.4094),
        ],
        color: const Color(0xFF3B82C4),
        width: 6,
      ),
    );
  }

  void _startSpeedUpdates() {
    // Simulate speed updates
    Timer.periodic(const Duration(seconds: 2), (timer) {
      if (isClosed) {
        timer.cancel();
        return;
      }
      // Simulate speed changes
      int speed = 35 + (DateTime.now().second % 15);
      currentSpeed.value = speed.toString();
    });
  }

  void onMapCreated(GoogleMapController controller) {
    if (!mapCompleter.isCompleted) {
      mapCompleter.complete(controller);
      mapController = controller;
    }
  }

  void skipStop() {
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFF1A3A3A),
        title: const Text('Skip Stop?', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Are you sure you want to skip this stop?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Get.back();
              Get.snackbar(
                'Stop Skipped',
                'Moving to next destination',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: const Text('Skip'),
          ),
        ],
      ),
    );
  }

  void pauseRoute() {
    Get.snackbar(
      'Route Paused',
      'Navigation has been paused',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void recenterMap() async {
    final controller = await mapCompleter.future;
    controller.animateCamera(CameraUpdate.newCameraPosition(initialPosition));
  }

  @override
  void onClose() {
    mapController?.dispose();
    super.onClose();
  }
}