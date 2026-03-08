import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'src/utils/app_bindings.dart';
import 'src/screens/splash_screen.dart';
import 'src/screens/auth/login_screen.dart';
import 'src/screens/auth/register_screen.dart';
import 'src/screens/applicant/home_screen.dart';
import 'src/screens/applicant/event_details_screen.dart';
import 'src/screens/applicant/register_screen.dart';
import 'src/screens/applicant/my_qr_screen.dart';
import 'src/screens/company/dashboard_screen.dart';
import 'src/screens/company/scan_screen.dart';
import 'src/screens/company/applicant_details_screen.dart';
import 'src/utils/constants.dart';

void main() {
  runApp(const JobFairApp());
}

class JobFairApp extends StatelessWidget {
  const JobFairApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Job Fair',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.light,
        ),
      ),
      initialBinding: AppBindings(),
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const SplashScreen()),
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/register', page: () => const RegisterScreen()),
        GetPage(name: '/applicant/home', page: () => const ApplicantHomeScreen()),
        GetPage(name: '/applicant/event/:id', page: () => const EventDetailsScreen()),
        GetPage(name: '/applicant/register/:eventId', page: () => const ApplicantRegisterScreen()),
        GetPage(name: '/applicant/qr', page: () => const MyQRScreen()),
        GetPage(name: '/company/dashboard', page: () => const CompanyDashboardScreen()),
        GetPage(name: '/company/scan', page: () => const CompanyScanScreen()),
        GetPage(name: '/company/applicant', page: () => const ApplicantDetailsScreen()),
      ],
    );
  }
}
