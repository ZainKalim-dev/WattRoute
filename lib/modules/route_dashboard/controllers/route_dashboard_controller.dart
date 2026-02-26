import 'package:get/get.dart';
import 'package:wattroute/data/models/stop_model.dart';

class RouteDashboardController extends GetxController {
  RxInt selectedTab = 0.obs;

  RxList<StopModel> stops = <StopModel>[
    StopModel(
      title: "Star Coffee Maintenance",
      address: "123 Market St, Downtown",
      time: "1:00 PM - 2:00 PM",
      status: StopStatus.pending,
    ),
    StopModel(
      title: "Office Park West",
      address: "4500 Business Dr, Suite 200",
      time: "02:30 AM",
      status: StopStatus.pending,
    ),
    StopModel(
      title: "Residential Visit",
      address: "Customer not home",
      time: "11:30 AM",
      status: StopStatus.skipped,
    ),
    StopModel(
      title: "TechCorp HQ",
      address: "900 Innovation Way",
      time: "10:00 AM",
      status: StopStatus.done,
    ),
    StopModel(
      title: "Sunrise Cafe",
      address: "22 Morning Blvd",
      time: "09:15 AM",
      status: StopStatus.done,
    ),
  ].obs;

  // Next Stop to show in _stopCard
 Rx<StopModel> nextStop = StopModel(
  title: "Star Coffee Maintenance",
  address: "123 Market St, Downtown",
  time: "1:00 PM - 2:00 PM",
  status: StopStatus.pending,
  infoText: "Deliver packages to customer", // optional info
).obs;


  void changeTab(int index) {
    selectedTab.value = index;
    updateNextStop();
  }

  List<StopModel> get filteredStops {
    if (selectedTab.value == 1) {
      return stops.where((e) => e.status == StopStatus.pending).toList();
    } else if (selectedTab.value == 2) {
      return stops.where((e) => e.status == StopStatus.done).toList();
    }
    return stops;
  }

  void updateNextStop() {
    List<StopModel> list = filteredStops;
    if (list.isNotEmpty) {
      nextStop.value = list.first;
    }
  }

  @override
  void onInit() {
    super.onInit();
    updateNextStop(); // set initial nextStop
  }
}
