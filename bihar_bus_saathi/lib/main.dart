import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/district/district_list_screen.dart';
import 'screens/route/route_list_screen.dart';
import 'screens/route/route_detail_screen.dart';
import 'screens/live_tracking/live_tracking_screen.dart';
import 'screens/driver/driver_dashboard_screen.dart';
import 'screens/schedule/bus_schedule_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/support/contact_us_screen.dart';
import 'screens/about/about_us_screen.dart';
import 'models/district_model.dart';
import 'models/route_model.dart';
import 'themes/app_theme.dart';

void main() {
  runApp(const BiharBusApp());
}

class BiharBusApp extends StatelessWidget {
  const BiharBusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bihar Bus Saathi',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/districts': (context) => const DistrictListScreen(),
        '/live-tracking': (context) => const LiveTrackingScreen(),
        '/driver': (context) => const DriverDashboardScreen(),
        '/schedule': (context) => const BusScheduleScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/contact': (context) => const ContactUsScreen(),
        '/about': (context) => const AboutUsScreen(),
      },
      onGenerateRoute: (settings) {
        // Route List Screen
        if (settings.name == '/routes') {
          final args = settings.arguments as DistrictModel;
          return MaterialPageRoute(
            builder: (context) => RouteListScreen(district: args),
          );
        }
        // Route Detail Screen
        if (settings.name == '/route-detail') {
          final args = settings.arguments as RouteModel;
          return MaterialPageRoute(
            builder: (context) => RouteDetailScreen(
              route: args,
              districtColor: Colors.orange,
            ),
          );
        }
        return null;
      },
    );
  }
}