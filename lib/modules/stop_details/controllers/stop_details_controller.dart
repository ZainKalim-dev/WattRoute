import 'package:get/get.dart';

class StopDetailsController extends GetxController {
  var tasks = <Map<String, dynamic>>[
    {'title': 'Inspect HVAC Unit', 'done': true},
    {'title': 'Replace Filters', 'done': false},
    {'title': 'Clean Area & Sign Off', 'done': false},
  ].obs;

  void toggleTask(int index) {
    tasks[index]['done'] = !tasks[index]['done'];
    tasks.refresh();
  }
}
