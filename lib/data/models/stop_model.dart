enum StopStatus { done, pending, skipped }

class StopModel {
  String title;
  String address;
  String time; // keep existing
  StopStatus status;

  // New optional fields
  String? infoText;

  StopModel({
    required this.title,
    required this.address,
    required this.time,
    required this.status,
    this.infoText,
  });
}
