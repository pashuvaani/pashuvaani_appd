class AppNotification {
  final String id;
  final String title;
  final String body;
  final DateTime timestamp;
  final String type; // appointment, reminder, emergency

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    required this.type,
  });
}

class NotificationService {
  // Prepared for AWS SNS / Pinpoint / FCM Push Integration
  Future<List<AppNotification>> getNotifications() async {
    return [
      AppNotification(
        id: 'n_1',
        title: 'Vaccination Due Tomorrow 💉',
        body: 'Gauri (Holstein Friesian Cow) is due for FMD booster vaccine.',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        type: 'reminder',
      ),
      AppNotification(
        id: 'n_2',
        title: 'Consultation Confirmed 🩺',
        body: 'Dr. Ramesh Patel has accepted your video consultation for tomorrow 10:30 AM.',
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
        type: 'appointment',
      ),
    ];
  }
}
