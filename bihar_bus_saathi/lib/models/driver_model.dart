import 'package:flutter/material.dart';

class DriverModel {
  final String id;
  final String name;
  final String busNumber;
  final String routeName;
  final String currentStop;
  final String nextStop;
  final int passengerCount;
  final double progress;
  final bool isActive;
  final String status; // 'on_route', 'halt', 'completed'
  final String driverImage;
  final Color statusColor;
  final String statusEmoji;
  final String busType;
  final int experience;
  final String contactNumber;

  DriverModel({
    required this.id,
    required this.name,
    required this.busNumber,
    required this.routeName,
    required this.currentStop,
    required this.nextStop,
    required this.passengerCount,
    required this.progress,
    required this.isActive,
    required this.status,
    required this.driverImage,
    required this.statusColor,
    required this.statusEmoji,
    required this.busType,
    required this.experience,
    required this.contactNumber,
  });

  // 🔥 Status Text
  String get statusText {
    switch (status) {
      case 'on_route':
        return 'On Route 🚀';
      case 'halt':
        return 'Halted ⏸️';
      case 'completed':
        return 'Completed ✅';
      default:
        return 'Unknown ❓';
    }
  }

  // 🔥 ETA Calculation
  String get eta {
    final remainingStops = (1 - progress) * 10;
    return '${remainingStops.toInt()} min';
  }

  // 🔥 Progress Percentage
  String get progressPercentage {
    return '${(progress * 100).toInt()}%';
  }
}

// 🔥 Sample Driver Data - Enhanced
List<DriverModel> sampleDrivers = [
  DriverModel(
    id: '1',
    name: 'Rajesh Kumar',
    busNumber: 'BR-01-2345',
    routeName: 'Patna → Gaya',
    currentStop: 'Danapur',
    nextStop: 'Jehanabad',
    passengerCount: 32,
    progress: 0.45,
    isActive: true,
    status: 'on_route',
    driverImage: '👨‍✈️',
    statusColor: Colors.green,
    statusEmoji: '🟢',
    busType: 'Volvo AC',
    experience: 12,
    contactNumber: '+91 98765 43210',
  ),
  DriverModel(
    id: '2',
    name: 'Suresh Singh',
    busNumber: 'BR-02-6789',
    routeName: 'Patna → Muzaffarpur',
    currentStop: 'Hajipur',
    nextStop: 'Muzaffarpur',
    passengerCount: 28,
    progress: 0.65,
    isActive: true,
    status: 'on_route',
    driverImage: '👨‍✈️',
    statusColor: Colors.green,
    statusEmoji: '🟢',
    busType: 'Non-AC Sleeper',
    experience: 8,
    contactNumber: '+91 98765 43211',
  ),
  DriverModel(
    id: '3',
    name: 'Manoj Tiwari',
    busNumber: 'BR-03-3456',
    routeName: 'Gaya → Bodh Gaya',
    currentStop: 'Gaya',
    nextStop: 'Bodh Gaya',
    passengerCount: 15,
    progress: 0.30,
    isActive: false,
    status: 'halt',
    driverImage: '👨‍✈️',
    statusColor: Colors.orange,
    statusEmoji: '🟡',
    busType: 'Mini Bus',
    experience: 5,
    contactNumber: '+91 98765 43212',
  ),
  DriverModel(
    id: '4',
    name: 'Amit Singh',
    busNumber: 'BR-04-7890',
    routeName: 'Patna → Nalanda',
    currentStop: 'Patna Junction',
    nextStop: 'Nalanda',
    passengerCount: 22,
    progress: 0.15,
    isActive: true,
    status: 'on_route',
    driverImage: '👨‍✈️',
    statusColor: Colors.green,
    statusEmoji: '🟢',
    busType: 'Volvo AC',
    experience: 15,
    contactNumber: '+91 98765 43213',
  ),
  DriverModel(
    id: '5',
    name: 'Sunil Yadav',
    busNumber: 'BR-05-1234',
    routeName: 'Muzaffarpur → Sitamarhi',
    currentStop: 'Muzaffarpur',
    nextStop: 'Sitamarhi',
    passengerCount: 18,
    progress: 0.80,
    isActive: true,
    status: 'on_route',
    driverImage: '👨‍✈️',
    statusColor: Colors.green,
    statusEmoji: '🟢',
    busType: 'Non-AC',
    experience: 6,
    contactNumber: '+91 98765 43214',
  ),
  DriverModel(
    id: '6',
    name: 'Vikash Kumar',
    busNumber: 'BR-06-5678',
    routeName: 'Patna → Darbhanga',
    currentStop: 'Samastipur',
    nextStop: 'Darbhanga',
    passengerCount: 35,
    progress: 0.55,
    isActive: true,
    status: 'on_route',
    driverImage: '👨‍✈️',
    statusColor: Colors.green,
    statusEmoji: '🟢',
    busType: 'AC Sleeper',
    experience: 10,
    contactNumber: '+91 98765 43215',
  ),
  DriverModel(
    id: '7',
    name: 'Ravi Sharma',
    busNumber: 'BR-07-9876',
    routeName: 'Gaya → Patna',
    currentStop: 'Jehanabad',
    nextStop: 'Patna',
    passengerCount: 40,
    progress: 0.70,
    isActive: true,
    status: 'on_route',
    driverImage: '👨‍✈️',
    statusColor: Colors.green,
    statusEmoji: '🟢',
    busType: 'Volvo AC',
    experience: 20,
    contactNumber: '+91 98765 43216',
  ),
  DriverModel(
    id: '8',
    name: 'Pankaj Kumar',
    busNumber: 'BR-08-4567',
    routeName: 'Bhagalpur → Patna',
    currentStop: 'Munger',
    nextStop: 'Patna',
    passengerCount: 25,
    progress: 0.40,
    isActive: false,
    status: 'halt',
    driverImage: '👨‍✈️',
    statusColor: Colors.orange,
    statusEmoji: '🟡',
    busType: 'Non-AC',
    experience: 7,
    contactNumber: '+91 98765 43217',
  ),
];

// 🔥 Helper Functions
List<DriverModel> getActiveDrivers() {
  return sampleDrivers.where((d) => d.isActive).toList();
}

List<DriverModel> getDriversByStatus(String status) {
  return sampleDrivers.where((d) => d.status == status).toList();
}

List<DriverModel> getDriversByRoute(String routeName) {
  return sampleDrivers.where((d) => d.routeName.contains(routeName)).toList();
}

String getStatusEmoji(String status) {
  switch (status) {
    case 'on_route':
      return '🚀';
    case 'halt':
      return '⏸️';
    case 'completed':
      return '✅';
    default:
      return '❓';
  }
}

Color getStatusColor(String status) {
  switch (status) {
    case 'on_route':
      return Colors.green;
    case 'halt':
      return Colors.orange;
    case 'completed':
      return Colors.blue;
    default:
      return Colors.grey;
  }
}

String getStatusText(String status) {
  switch (status) {
    case 'on_route':
      return 'On Route';
    case 'halt':
      return 'Halted';
    case 'completed':
      return 'Completed';
    default:
      return 'Unknown';
  }
}