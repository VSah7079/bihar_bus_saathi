import 'package:flutter/material.dart';

class LiveTrackingModel {
  final String id;
  final String busNumber;
  final String routeName;
  final String currentStop;
  final String nextStop;
  final double progress;
  final String status; // 'on_time', 'delayed', 'early', 'cancelled'
  final int passengerCount;
  final String eta;
  final String busType;
  final String driverName;
  final String lastUpdated;
  final double speed; // km/h
  final int totalStops;
  final int completedStops;

  LiveTrackingModel({
    required this.id,
    required this.busNumber,
    required this.routeName,
    required this.currentStop,
    required this.nextStop,
    required this.progress,
    required this.status,
    required this.passengerCount,
    required this.eta,
    required this.busType,
    required this.driverName,
    required this.lastUpdated,
    required this.speed,
    required this.totalStops,
    required this.completedStops,
  });

  // 🔥 Status Properties
  String get statusText {
    switch (status) {
      case 'on_time':
        return 'On Time';
      case 'delayed':
        return 'Delayed';
      case 'early':
        return 'Early';
      case 'cancelled':
        return 'Cancelled';
      default:
        return 'Unknown';
    }
  }

  Color get statusColor {
    switch (status) {
      case 'on_time':
        return Colors.green;
      case 'delayed':
        return Colors.orange;
      case 'early':
        return Colors.blue;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String get statusEmoji {
    switch (status) {
      case 'on_time':
        return '✅';
      case 'delayed':
        return '⏰';
      case 'early':
        return '🚀';
      case 'cancelled':
        return '❌';
      default:
        return '❓';
    }
  }

  IconData get statusIcon {
    switch (status) {
      case 'on_time':
        return Icons.check_circle_rounded;
      case 'delayed':
        return Icons.warning_rounded;
      case 'early':
        return Icons.rocket_rounded;
      case 'cancelled':
        return Icons.cancel_rounded;
      default:
        return Icons.help_rounded;
    }
  }

  // 🔥 Progress Percentage
  String get progressPercentage {
    return '${(progress * 100).toInt()}%';
  }

  // 🔥 Remaining Stops
  int get remainingStops {
    return totalStops - completedStops;
  }

  // 🔥 Speed Display
  String get speedDisplay {
    return '${speed.toStringAsFixed(0)} km/h';
  }

  // 🔥 Passenger Load
  String get passengerLoad {
    if (passengerCount < 15) return 'Low 🟢';
    if (passengerCount < 30) return 'Medium 🟡';
    return 'High 🔴';
  }

  Color get passengerLoadColor {
    if (passengerCount < 15) return Colors.green;
    if (passengerCount < 30) return Colors.orange;
    return Colors.red;
  }
}

// 🔥 Sample Live Buses Data - Enhanced
List<LiveTrackingModel> liveBuses = [
  LiveTrackingModel(
    id: '1',
    busNumber: 'BR-01-2345',
    routeName: 'Patna → Gaya',
    currentStop: 'Danapur',
    nextStop: 'Jehanabad',
    progress: 0.45,
    status: 'on_time',
    passengerCount: 32,
    eta: '18 min',
    busType: 'Volvo AC',
    driverName: 'Rajesh Kumar',
    lastUpdated: '2 min ago',
    speed: 42.5,
    totalStops: 12,
    completedStops: 5,
  ),
  LiveTrackingModel(
    id: '2',
    busNumber: 'BR-02-6789',
    routeName: 'Patna → Muzaffarpur',
    currentStop: 'Hajipur',
    nextStop: 'Muzaffarpur',
    progress: 0.65,
    status: 'on_time',
    passengerCount: 28,
    eta: '12 min',
    busType: 'Non-AC Sleeper',
    driverName: 'Suresh Singh',
    lastUpdated: '1 min ago',
    speed: 38.2,
    totalStops: 8,
    completedStops: 5,
  ),
  LiveTrackingModel(
    id: '3',
    busNumber: 'BR-03-3456',
    routeName: 'Gaya → Bodh Gaya',
    currentStop: 'Gaya',
    nextStop: 'Bodh Gaya',
    progress: 0.30,
    status: 'delayed',
    passengerCount: 15,
    eta: '25 min',
    busType: 'Mini Bus',
    driverName: 'Manoj Tiwari',
    lastUpdated: '5 min ago',
    speed: 25.0,
    totalStops: 6,
    completedStops: 2,
  ),
  LiveTrackingModel(
    id: '4',
    busNumber: 'BR-04-7890',
    routeName: 'Patna → Nalanda',
    currentStop: 'Patna Junction',
    nextStop: 'Nalanda',
    progress: 0.15,
    status: 'on_time',
    passengerCount: 20,
    eta: '35 min',
    busType: 'Volvo AC',
    driverName: 'Amit Singh',
    lastUpdated: '3 min ago',
    speed: 45.0,
    totalStops: 6,
    completedStops: 1,
  ),
  LiveTrackingModel(
    id: '5',
    busNumber: 'BR-05-1234',
    routeName: 'Muzaffarpur → Sitamarhi',
    currentStop: 'Muzaffarpur',
    nextStop: 'Sitamarhi',
    progress: 0.80,
    status: 'early',
    passengerCount: 10,
    eta: '5 min',
    busType: 'Non-AC',
    driverName: 'Sunil Yadav',
    lastUpdated: '1 min ago',
    speed: 52.0,
    totalStops: 7,
    completedStops: 6,
  ),
  LiveTrackingModel(
    id: '6',
    busNumber: 'BR-06-5678',
    routeName: 'Patna → Darbhanga',
    currentStop: 'Samastipur',
    nextStop: 'Darbhanga',
    progress: 0.55,
    status: 'on_time',
    passengerCount: 25,
    eta: '20 min',
    busType: 'AC Sleeper',
    driverName: 'Vikash Kumar',
    lastUpdated: '2 min ago',
    speed: 35.8,
    totalStops: 10,
    completedStops: 6,
  ),
  LiveTrackingModel(
    id: '7',
    busNumber: 'BR-07-9876',
    routeName: 'Gaya → Patna',
    currentStop: 'Jehanabad',
    nextStop: 'Patna',
    progress: 0.70,
    status: 'on_time',
    passengerCount: 40,
    eta: '15 min',
    busType: 'Volvo AC',
    driverName: 'Ravi Sharma',
    lastUpdated: '1 min ago',
    speed: 48.0,
    totalStops: 12,
    completedStops: 8,
  ),
  LiveTrackingModel(
    id: '8',
    busNumber: 'BR-08-4567',
    routeName: 'Bhagalpur → Patna',
    currentStop: 'Munger',
    nextStop: 'Patna',
    progress: 0.40,
    status: 'delayed',
    passengerCount: 30,
    eta: '28 min',
    busType: 'Non-AC Sleeper',
    driverName: 'Pankaj Kumar',
    lastUpdated: '4 min ago',
    speed: 30.0,
    totalStops: 15,
    completedStops: 6,
  ),
  LiveTrackingModel(
    id: '9',
    busNumber: 'BR-09-6543',
    routeName: 'Patna → Bhagalpur',
    currentStop: 'Munger',
    nextStop: 'Bhagalpur',
    progress: 0.25,
    status: 'cancelled',
    passengerCount: 0,
    eta: 'Cancelled',
    busType: 'Non-AC',
    driverName: 'N/A',
    lastUpdated: '10 min ago',
    speed: 0.0,
    totalStops: 15,
    completedStops: 0,
  ),
  LiveTrackingModel(
    id: '10',
    busNumber: 'BR-10-3210',
    routeName: 'Darbhanga → Patna',
    currentStop: 'Darbhanga',
    nextStop: 'Samastipur',
    progress: 0.10,
    status: 'on_time',
    passengerCount: 18,
    eta: '45 min',
    busType: 'Volvo AC',
    driverName: 'Sanjay Singh',
    lastUpdated: '2 min ago',
    speed: 40.0,
    totalStops: 10,
    completedStops: 1,
  ),
];

// 🔥 Helper Functions
List<LiveTrackingModel> getActiveLiveBuses() {
  return liveBuses.where((b) => b.status != 'cancelled').toList();
}

List<LiveTrackingModel> getLiveBusesByStatus(String status) {
  return liveBuses.where((b) => b.status == status).toList();
}

List<LiveTrackingModel> getLiveBusesByRoute(String routeName) {
  return liveBuses.where((b) => b.routeName.contains(routeName)).toList();
}

List<LiveTrackingModel> getNearbyBuses() {
  // Simulate nearby buses (first 3)
  return liveBuses.take(3).toList();
}

LiveTrackingModel? getLiveBusById(String id) {
  try {
    return liveBuses.firstWhere((b) => b.id == id);
  } catch (e) {
    return null;
  }
}

// 🔥 Dashboard Stats
class LiveDashboardStats {
  final int totalBuses;
  final int activeBuses;
  final int onTimeBuses;
  final int delayedBuses;
  final int cancelledBuses;
  final int totalPassengers;

  LiveDashboardStats({
    required this.totalBuses,
    required this.activeBuses,
    required this.onTimeBuses,
    required this.delayedBuses,
    required this.cancelledBuses,
    required this.totalPassengers,
  });

  factory LiveDashboardStats.fromBuses(List<LiveTrackingModel> buses) {
    final active = buses.where((b) => b.status != 'cancelled').length;
    final onTime = buses.where((b) => b.status == 'on_time').length;
    final delayed = buses.where((b) => b.status == 'delayed').length;
    final cancelled = buses.where((b) => b.status == 'cancelled').length;
    final passengers = buses.fold(0, (sum, b) => sum + b.passengerCount);

    return LiveDashboardStats(
      totalBuses: buses.length,
      activeBuses: active,
      onTimeBuses: onTime,
      delayedBuses: delayed,
      cancelledBuses: cancelled,
      totalPassengers: passengers,
    );
  }
}

// 🔥 Get Dashboard Stats
LiveDashboardStats getLiveDashboardStats() {
  return LiveDashboardStats.fromBuses(liveBuses);
}