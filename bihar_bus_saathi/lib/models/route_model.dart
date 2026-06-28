import 'package:flutter/material.dart';

class RouteModel {
  final String id;
  final String name;
  final String busNumber;
  final String departureTime;
  final String arrivalTime;
  final int stopsCount;
  final String status; // 'active', 'delayed', 'cancelled', 'completed'
  final Color color;
  final List<StopModel> stops;
  final String busType;
  final String driverName;
  final int totalSeats;
  final int bookedSeats;
  final double distance; // in km
  final String frequency; // Daily, Weekdays, Weekend

  RouteModel({
    required this.id,
    required this.name,
    required this.busNumber,
    required this.departureTime,
    required this.arrivalTime,
    required this.stopsCount,
    required this.status,
    required this.color,
    required this.stops,
    required this.busType,
    required this.driverName,
    required this.totalSeats,
    required this.bookedSeats,
    required this.distance,
    required this.frequency,
  });

  // 🔥 Status Properties
  String get statusText {
    switch (status) {
      case 'active':
        return 'Active 🟢';
      case 'delayed':
        return 'Delayed 🟡';
      case 'cancelled':
        return 'Cancelled 🔴';
      case 'completed':
        return 'Completed ✅';
      default:
        return 'Unknown ❓';
    }
  }

  Color get statusColor {
    switch (status) {
      case 'active':
        return Colors.green;
      case 'delayed':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      case 'completed':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  String get statusEmoji {
    switch (status) {
      case 'active':
        return '🟢';
      case 'delayed':
        return '🟡';
      case 'cancelled':
        return '🔴';
      case 'completed':
        return '✅';
      default:
        return '❓';
    }
  }

  // 🔥 Available Seats
  int get availableSeats => totalSeats - bookedSeats;

  String get seatStatus {
    final available = availableSeats;
    if (available > 20) return 'Available 🟢';
    if (available > 10) return 'Limited 🟡';
    if (available > 0) return 'Few Left 🔴';
    return 'Full 🔴';
  }

  Color get seatStatusColor {
    final available = availableSeats;
    if (available > 20) return Colors.green;
    if (available > 10) return Colors.orange;
    if (available > 0) return Colors.red;
    return Colors.grey;
  }

  // 🔥 Duration
  String get duration {
    // Parse times and calculate difference
    try {
      final depParts = departureTime.split(' ');
      final arrParts = arrivalTime.split(' ');
      
      if (depParts.length == 2 && arrParts.length == 2) {
        final depTime = depParts[0].split(':');
        final arrTime = arrParts[0].split(':');
        
        int depHour = int.parse(depTime[0]);
        int depMin = int.parse(depTime[1]);
        int arrHour = int.parse(arrTime[0]);
        int arrMin = int.parse(arrTime[1]);
        
        // Handle AM/PM
        if (depParts[1] == 'PM' && depHour != 12) depHour += 12;
        if (arrParts[1] == 'PM' && arrHour != 12) arrHour += 12;
        if (depParts[1] == 'AM' && depHour == 12) depHour = 0;
        if (arrParts[1] == 'AM' && arrHour == 12) arrHour = 0;
        
        int diffMinutes = (arrHour * 60 + arrMin) - (depHour * 60 + depMin);
        if (diffMinutes < 0) diffMinutes += 24 * 60;
        
        final hours = diffMinutes ~/ 60;
        final minutes = diffMinutes % 60;
        
        if (hours > 0) {
          return '$hours hr ${minutes} min';
        } else {
          return '$minutes min';
        }
      }
      return 'N/A';
    } catch (e) {
      return 'N/A';
    }
  }

  // 🔥 Boarding Status
  String get boardingStatus {
    final available = availableSeats;
    if (available > 20) return 'Open';
    if (available > 10) return 'Limited';
    if (available > 0) return 'Few Left';
    return 'Full';
  }
}

class StopModel {
  final String id;
  final String name;
  final String arrivalTime;
  final String departureTime;
  final int haltDuration; // in minutes
  final double lat;
  final double lng;
  final String landmark;
  final String stopType; // 'main', 'local', 'junction'

  StopModel({
    required this.id,
    required this.name,
    required this.arrivalTime,
    required this.departureTime,
    required this.haltDuration,
    required this.lat,
    required this.lng,
    required this.landmark,
    required this.stopType,
  });

  // 🔥 Stop Type Display
  String get stopTypeDisplay {
    switch (stopType) {
      case 'main':
        return '📍 Main Stop';
      case 'junction':
        return '🔄 Junction';
      case 'local':
        return '🏠 Local Stop';
      default:
        return '📍 Stop';
    }
  }

  Color get stopTypeColor {
    switch (stopType) {
      case 'main':
        return Colors.blue;
      case 'junction':
        return Colors.orange;
      case 'local':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}

// 🔥 Sample Routes Data - Enhanced
List<RouteModel> sampleRoutes = [
  RouteModel(
    id: '1',
    name: 'Patna → Gaya → Bodh Gaya',
    busNumber: 'BR-01-2345',
    departureTime: '06:00 AM',
    arrivalTime: '08:30 AM',
    stopsCount: 12,
    status: 'active',
    color: const Color(0xFFFF6B00),
    stops: [
      StopModel(
        id: 's1',
        name: 'Patna Junction',
        arrivalTime: '06:00 AM',
        departureTime: '06:05 AM',
        haltDuration: 5,
        lat: 25.5941,
        lng: 85.1376,
        landmark: 'Near Railway Station',
        stopType: 'main',
      ),
      StopModel(
        id: 's2',
        name: 'Danapur',
        arrivalTime: '06:25 AM',
        departureTime: '06:27 AM',
        haltDuration: 2,
        lat: 25.6200,
        lng: 85.0500,
        landmark: 'Danapur Bus Stand',
        stopType: 'local',
      ),
      StopModel(
        id: 's3',
        name: 'Jehanabad',
        arrivalTime: '06:55 AM',
        departureTime: '06:57 AM',
        haltDuration: 2,
        lat: 25.2100,
        lng: 84.9900,
        landmark: 'Jehanabad Bus Stop',
        stopType: 'local',
      ),
      StopModel(
        id: 's4',
        name: 'Gaya',
        arrivalTime: '07:15 AM',
        departureTime: '07:20 AM',
        haltDuration: 5,
        lat: 24.7955,
        lng: 84.9994,
        landmark: 'Gaya Junction',
        stopType: 'junction',
      ),
      StopModel(
        id: 's5',
        name: 'Bodh Gaya',
        arrivalTime: '08:30 AM',
        departureTime: '08:35 AM',
        haltDuration: 5,
        lat: 24.6960,
        lng: 84.9869,
        landmark: 'Bodh Gaya Temple',
        stopType: 'main',
      ),
    ],
    busType: 'Volvo AC',
    driverName: 'Rajesh Kumar',
    totalSeats: 42,
    bookedSeats: 32,
    distance: 110,
    frequency: 'Daily',
  ),
  RouteModel(
    id: '2',
    name: 'Patna → Muzaffarpur',
    busNumber: 'BR-02-6789',
    departureTime: '07:00 AM',
    arrivalTime: '09:15 AM',
    stopsCount: 8,
    status: 'active',
    color: const Color(0xFF2E7D32),
    stops: [
      StopModel(
        id: 's6',
        name: 'Patna Junction',
        arrivalTime: '07:00 AM',
        departureTime: '07:05 AM',
        haltDuration: 5,
        lat: 25.5941,
        lng: 85.1376,
        landmark: 'Near Railway Station',
        stopType: 'main',
      ),
      StopModel(
        id: 's7',
        name: 'Hajipur',
        arrivalTime: '07:40 AM',
        departureTime: '07:42 AM',
        haltDuration: 2,
        lat: 25.6900,
        lng: 85.2200,
        landmark: 'Hajipur Bus Stand',
        stopType: 'junction',
      ),
      StopModel(
        id: 's8',
        name: 'Muzaffarpur',
        arrivalTime: '09:15 AM',
        departureTime: '09:20 AM',
        haltDuration: 5,
        lat: 26.1200,
        lng: 85.3900,
        landmark: 'Muzaffarpur Bus Depot',
        stopType: 'main',
      ),
    ],
    busType: 'Non-AC Sleeper',
    driverName: 'Suresh Singh',
    totalSeats: 40,
    bookedSeats: 28,
    distance: 75,
    frequency: 'Daily',
  ),
  RouteModel(
    id: '3',
    name: 'Patna → Bhagalpur',
    busNumber: 'BR-03-3456',
    departureTime: '08:30 AM',
    arrivalTime: '12:45 PM',
    stopsCount: 15,
    status: 'delayed',
    color: const Color(0xFFB71C1C),
    stops: [
      StopModel(
        id: 's9',
        name: 'Patna Junction',
        arrivalTime: '08:30 AM',
        departureTime: '08:35 AM',
        haltDuration: 5,
        lat: 25.5941,
        lng: 85.1376,
        landmark: 'Near Railway Station',
        stopType: 'main',
      ),
      StopModel(
        id: 's10',
        name: 'Munger',
        arrivalTime: '10:30 AM',
        departureTime: '10:35 AM',
        haltDuration: 5,
        lat: 25.3800,
        lng: 86.4700,
        landmark: 'Munger Fort',
        stopType: 'junction',
      ),
      StopModel(
        id: 's11',
        name: 'Bhagalpur',
        arrivalTime: '12:45 PM',
        departureTime: '12:50 PM',
        haltDuration: 5,
        lat: 25.2500,
        lng: 86.9900,
        landmark: 'Bhagalpur Bus Stand',
        stopType: 'main',
      ),
    ],
    busType: 'Non-AC',
    driverName: 'Manoj Tiwari',
    totalSeats: 50,
    bookedSeats: 15,
    distance: 180,
    frequency: 'Weekdays',
  ),
  RouteModel(
    id: '4',
    name: 'Patna → Nalanda',
    busNumber: 'BR-04-7890',
    departureTime: '09:00 AM',
    arrivalTime: '10:30 AM',
    stopsCount: 6,
    status: 'active',
    color: const Color(0xFF6A1B9A),
    stops: [
      StopModel(
        id: 's12',
        name: 'Patna Junction',
        arrivalTime: '09:00 AM',
        departureTime: '09:05 AM',
        haltDuration: 5,
        lat: 25.5941,
        lng: 85.1376,
        landmark: 'Near Railway Station',
        stopType: 'main',
      ),
      StopModel(
        id: 's13',
        name: 'Nalanda',
        arrivalTime: '10:30 AM',
        departureTime: '10:35 AM',
        haltDuration: 5,
        lat: 25.1300,
        lng: 85.4400,
        landmark: 'Nalanda University',
        stopType: 'main',
      ),
    ],
    busType: 'Volvo AC',
    driverName: 'Amit Singh',
    totalSeats: 35,
    bookedSeats: 20,
    distance: 60,
    frequency: 'Daily',
  ),
  RouteModel(
    id: '5',
    name: 'Patna → Vaishali',
    busNumber: 'BR-05-1234',
    departureTime: '10:00 AM',
    arrivalTime: '11:45 AM',
    stopsCount: 7,
    status: 'cancelled',
    color: const Color(0xFF616161),
    stops: [
      StopModel(
        id: 's14',
        name: 'Patna Junction',
        arrivalTime: '10:00 AM',
        departureTime: '10:05 AM',
        haltDuration: 5,
        lat: 25.5941,
        lng: 85.1376,
        landmark: 'Near Railway Station',
        stopType: 'main',
      ),
      StopModel(
        id: 's15',
        name: 'Vaishali',
        arrivalTime: '11:45 AM',
        departureTime: '11:50 AM',
        haltDuration: 5,
        lat: 25.9900,
        lng: 85.1200,
        landmark: 'Ashoka Pillar',
        stopType: 'main',
      ),
    ],
    busType: 'Non-AC',
    driverName: 'N/A',
    totalSeats: 40,
    bookedSeats: 0,
    distance: 40,
    frequency: 'Weekends',
  ),
  RouteModel(
    id: '6',
    name: 'Patna → Darbhanga',
    busNumber: 'BR-06-5678',
    departureTime: '11:00 AM',
    arrivalTime: '02:30 PM',
    stopsCount: 10,
    status: 'active',
    color: const Color(0xFFAD1457),
    stops: [
      StopModel(
        id: 's16',
        name: 'Patna Junction',
        arrivalTime: '11:00 AM',
        departureTime: '11:05 AM',
        haltDuration: 5,
        lat: 25.5941,
        lng: 85.1376,
        landmark: 'Near Railway Station',
        stopType: 'main',
      ),
      StopModel(
        id: 's17',
        name: 'Darbhanga',
        arrivalTime: '02:30 PM',
        departureTime: '02:35 PM',
        haltDuration: 5,
        lat: 26.1500,
        lng: 85.9000,
        landmark: 'Darbhanga Bus Depot',
        stopType: 'main',
      ),
    ],
    busType: 'AC Sleeper',
    driverName: 'Vikash Kumar',
    totalSeats: 45,
    bookedSeats: 25,
    distance: 130,
    frequency: 'Daily',
  ),
  RouteModel(
    id: '7',
    name: 'Gaya → Patna',
    busNumber: 'BR-07-9876',
    departureTime: '07:30 AM',
    arrivalTime: '10:00 AM',
    stopsCount: 12,
    status: 'active',
    color: const Color(0xFF00838F),
    stops: [
      StopModel(
        id: 's18',
        name: 'Gaya',
        arrivalTime: '07:30 AM',
        departureTime: '07:35 AM',
        haltDuration: 5,
        lat: 24.7955,
        lng: 84.9994,
        landmark: 'Gaya Junction',
        stopType: 'main',
      ),
      StopModel(
        id: 's19',
        name: 'Jehanabad',
        arrivalTime: '08:30 AM',
        departureTime: '08:32 AM',
        haltDuration: 2,
        lat: 25.2100,
        lng: 84.9900,
        landmark: 'Jehanabad Bus Stop',
        stopType: 'local',
      ),
      StopModel(
        id: 's20',
        name: 'Patna Junction',
        arrivalTime: '10:00 AM',
        departureTime: '10:05 AM',
        haltDuration: 5,
        lat: 25.5941,
        lng: 85.1376,
        landmark: 'Near Railway Station',
        stopType: 'main',
      ),
    ],
    busType: 'Volvo AC',
    driverName: 'Ravi Sharma',
    totalSeats: 42,
    bookedSeats: 40,
    distance: 110,
    frequency: 'Daily',
  ),
];

// 🔥 Helper Functions
List<RouteModel> getActiveRoutes() {
  return sampleRoutes.where((r) => r.status == 'active').toList();
}

List<RouteModel> getRoutesByStatus(String status) {
  return sampleRoutes.where((r) => r.status == status).toList();
}

List<RouteModel> getRoutesByBusNumber(String busNumber) {
  return sampleRoutes.where((r) => r.busNumber == busNumber).toList();
}

RouteModel? getRouteById(String id) {
  try {
    return sampleRoutes.firstWhere((r) => r.id == id);
  } catch (e) {
    return null;
  }
}

List<RouteModel> searchRoutes(String query) {
  final lowerQuery = query.toLowerCase();
  return sampleRoutes.where((r) => 
    r.name.toLowerCase().contains(lowerQuery) ||
    r.busNumber.toLowerCase().contains(lowerQuery)
  ).toList();
}