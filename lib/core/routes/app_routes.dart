import 'package:flutter/material.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/signup_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/gopu_ai/chat_screen.dart';
import '../../features/consultation/consultation_screen.dart';
import '../../features/consultation/appointment_booking.dart';
import '../../features/consultation/doctor_list.dart';
import '../../features/consultation/doctor_profile.dart';
import '../../features/consultation/appointment_confirmation.dart';
import '../../features/consultation/video_call.dart';
import '../../features/vet_team/vet_team_screen.dart';
import '../../features/products/products_screen.dart';
import '../../features/products/product_detail.dart';
import '../../features/products/cart_screen.dart';
import '../../features/products/checkout_screen.dart';
import '../../features/animals/my_animals_screen.dart';
import '../../features/animals/animal_profile.dart';
import '../../features/animals/add_animal.dart';
import '../../features/health_records/health_records_screen.dart';
import '../../features/health_records/vaccination_screen.dart';
import '../../features/emergency/emergency_screen.dart';
import '../../features/notifications/notifications_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/profile/settings_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String gopuAi = '/gopu-ai';
  static const String consultation = '/consultation';
  static const String appointmentBooking = '/appointment-booking';
  static const String doctorList = '/doctor-list';
  static const String doctorProfile = '/doctor-profile';
  static const String appointmentConfirmation = '/appointment-confirmation';
  static const String videoCall = '/video-call';
  static const String vetTeam = '/vet-team';
  static const String products = '/products';
  static const String productDetail = '/product-detail';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String myAnimals = '/my-animals';
  static const String animalProfile = '/animal-profile';
  static const String addAnimal = '/add-animal';
  static const String healthRecords = '/health-records';
  static const String vaccination = '/vaccination';
  static const String emergency = '/emergency';
  static const String notifications = '/notifications';
  static const String profile = '/profile';
  static const String settings = '/settings';

  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => const SplashScreen(),
        onboarding: (context) => const OnboardingScreen(),
        login: (context) => const LoginScreen(),
        signup: (context) => const SignupScreen(),
        home: (context) => const HomeScreen(),
        gopuAi: (context) => const GopuChatScreen(),
        consultation: (context) => const ConsultationScreen(),
        appointmentBooking: (context) => const AppointmentBookingScreen(),
        doctorList: (context) => const DoctorListScreen(),
        doctorProfile: (context) => const DoctorProfileScreen(),
        appointmentConfirmation: (context) => const AppointmentConfirmationScreen(),
        videoCall: (context) => const VideoCallScreen(),
        vetTeam: (context) => const VetTeamScreen(),
        products: (context) => const ProductsScreen(),
        productDetail: (context) => const ProductDetailScreen(),
        cart: (context) => const CartScreen(),
        checkout: (context) => const CheckoutScreen(),
        myAnimals: (context) => const MyAnimalsScreen(),
        animalProfile: (context) => const AnimalProfileScreen(),
        addAnimal: (context) => const AddAnimalScreen(),
        healthRecords: (context) => const HealthRecordsScreen(),
        vaccination: (context) => const VaccinationScreen(),
        emergency: (context) => const EmergencyScreen(),
        notifications: (context) => const NotificationsScreen(),
        profile: (context) => const ProfileScreen(),
        settings: (context) => const SettingsScreen(),
      };
}
