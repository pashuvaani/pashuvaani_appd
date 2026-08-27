import '../../models/appointment_model.dart';

class MockAppointments {
  static final List<AppointmentModel> appointments = [
    AppointmentModel(
      id: 'app_1',
      petId: 'an_1',
      petName: 'Gauri 🐮',
      doctorId: 'doc_1',
      doctorName: 'Dr. Ramesh Patel',
      dateTime: DateTime.now().add(const Duration(days: 1)),
      consultationType: 'Video Call',
      status: 'Scheduled',
      fee: 350.0,
      symptoms: 'Reduced milk yield and mild fever in evening.',
    ),
  ];
}
