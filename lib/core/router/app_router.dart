import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/auth/screens/login_screen.dart';
import '../../presentation/auth/screens/register_screen.dart';
import '../../presentation/home/screens/home_screen.dart';
import '../../presentation/home/screens/service_detail_screen.dart';
import '../../presentation/home/screens/booking_screen.dart';
import '../../presentation/home/screens/payment_screen.dart';
import '../../presentation/queue/screens/queue_screen.dart';
import '../../presentation/admin/screens/admin_home_screen.dart';
import '../../presentation/admin/screens/manage_queue_screen.dart';
import '../../presentation/admin/screens/manage_services_screen.dart';
import '../../presentation/admin/screens/manage_slots_screen.dart';
import '../../presentation/admin/screens/refund_management_screen.dart';
import '../../presentation/splash/screens/splash_screen.dart';
import '../../presentation/home/screens/booking_confirmation_screen.dart';
import '../../presentation/home/screens/my_appointments_screen.dart';
import '../../presentation/home/screens/appointment_details_screen.dart';
import '../../presentation/home/screens/profile_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/', // Start at splash
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      // ... existing routes
      GoRoute(
        path: '/booking-confirmation',
        builder: (context, state) => const BookingConfirmationScreen(),
      ),
      GoRoute(
        path: '/my-appointments',
        builder: (context, state) => const MyAppointmentsScreen(),
      ),
      GoRoute(
        path: '/appointment-details',
        builder: (context, state) => const AppointmentDetailsScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/service-detail',
        builder: (context, state) => const ServiceDetailScreen(),
      ),
      GoRoute(
        path: '/booking',
        builder: (context, state) => const BookingScreen(),
      ),
      GoRoute(
        path: '/payment',
        builder: (context, state) => const PaymentScreen(),
      ),
      GoRoute(
        path: '/queue',
        builder: (context, state) => const QueueScreen(),
      ),
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminHomeScreen(),
      ),
      GoRoute(
        path: '/admin/queue',
        builder: (context, state) => const ManageQueueScreen(),
      ),
      GoRoute(
        path: '/admin/services',
        builder: (context, state) => const ManageServicesScreen(),
      ),
      GoRoute(
        path: '/admin/slots',
        builder: (context, state) => const ManageSlotsScreen(),
      ),
      GoRoute(
        path: '/admin/refunds',
        builder: (context, state) => const RefundManagementScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
});
