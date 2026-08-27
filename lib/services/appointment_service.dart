import '../models/appointment_model.dart';
import '../models/doctor_model.dart';

class AppointmentService {
  final List<DoctorModel> mockDoctors = [
    DoctorModel(
      id: 'doc_1',
      name: 'Dr. Ramesh Patel',
      qualification: 'B.V.Sc & A.H, M.V.Sc (Livestock Medicine)',
      specialty: 'Cattle & Dairy Specialist',
      experienceYears: 14,
      rating: 4.9,
      totalConsultations: 1240,
      fee: 350.0,
      isAvailable: true,
      clinicLocation: 'Anand Veterinary College & Clinic',
    ),
    DoctorModel(
      id: 'doc_2',
      name: 'Dr. Ananya Sharma',
      qualification: 'B.V.Sc & A.H, Small Animal Surgery',
      specialty: 'Small Animal Specialist (Dogs & Cats)',
      experienceYears: 9,
      rating: 4.8,
      totalConsultations: 890,
      fee: 500.0,
      isAvailable: true,
      clinicLocation: 'PashuCare Clinic, Sector 12',
    ),
    DoctorModel(
      id: 'doc_3',
      name: 'Dr. Gurpreet Singh',
      qualification: 'M.V.Sc (Poultry & Avian Science)',
      specialty: 'Poultry & Farm Specialist',
      experienceYears: 11,
      rating: 4.7,
      totalConsultations: 650,
      fee: 400.0,
      isAvailable: true,
      clinicLocation: 'Karnal Animal Health Center',
    ),
  ];

  Future<List<DoctorModel>> getDoctors() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return mockDoctors;
  }

  Future<bool> bookAppointment(AppointmentModel appointment) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return true;
  }
}
