import 'package:flutter/material.dart';

class ScheduleModel {
  final String id;
  final String busNumber;
  final String routeName;
  final String departureTime;
  final String arrivalTime;
  final String frequency; // Daily, Weekdays, Weekend
  final String days; // Mon, Tue, Wed, etc.
  final String status; // Active, Inactive, Cancelled
  final String busType;
  final String operatorName;
  final int totalSeats;
  final int bookedSeats;
  final String routeId;
  final String duration;

  ScheduleModel({
    required this.id,
    required this.busNumber,
    required this.routeName,
    required this.departureTime,
    required this.arrivalTime,
    required this.frequency,
    required this.days,
    required this.status,
    required this.busType,
    required this.operatorName,
    required this.totalSeats,
    required this.bookedSeats,
    required this.routeId,
    required this.duration,
  });

  // 🔥 Status Properties
  String get statusText {
    switch (status) {
      case 'Active':
        return 'Active 🟢';
      case 'Inactive':
        return 'Inactive ⚪';
      case 'Cancelled':
        return 'Cancelled 🔴';
      default:
        return 'Unknown ❓';
    }
  }

  Color get statusColor {
    switch (status) {
      case 'Active':
        return Colors.green;
      case 'Inactive':
        return Colors.grey;
      case 'Cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String get statusEmoji {
    switch (status) {
      case 'Active':
        return '🟢';
      case 'Inactive':
        return '⚪';
      case 'Cancelled':
        return '🔴';
      default:
        return '❓';
    }
  }

  IconData get statusIcon {
    switch (status) {
      case 'Active':
        return Icons.check_circle_rounded;
      case 'Inactive':
        return Icons.pause_circle_rounded;
      case 'Cancelled':
        return Icons.cancel_rounded;
      default:
        return Icons.help_rounded;
    }
  }

  // 🔥 Seat Availability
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

  // 🔥 Frequency Display
  String get frequencyDisplay {
    switch (frequency) {
      case 'Daily':
        return '📅 Daily';
      case 'Weekdays':
        return '📅 Mon-Fri';
      case 'Weekend':
        return '📅 Sat-Sun';
      default:
        return '📅 $frequency';
    }
  }

  // 🔥 Time Period
  String get timePeriod {
    try {
      final parts = departureTime.split(' ');
      if (parts.length == 2) {
        return parts[1]; // AM or PM
      }
      return '';
    } catch (e) {
      return '';
    }
  }

  // 🔥 Is Morning, Afternoon, Evening, Night
  String get dayPart {
    final period = timePeriod;
    if (period == 'AM') {
      try {
        final hour = int.parse(departureTime.split(' ')[0].split(':')[0]);
        if (hour < 6) return '🌙 Night';
        if (hour < 12) return '🌅 Morning';
      } catch (e) {
        return '🕐';
      }
    } else {
      try {
        final hour = int.parse(departureTime.split(' ')[0].split(':')[0]);
        if (hour < 4) return '🌅 Afternoon';
        if (hour < 7) return '🌆 Evening';
        return '🌙 Night';
      } catch (e) {
        return '🕐';
      }
    }
    return '🕐';
  }

  // 🔥 Booking Status
  String get bookingStatus {
    final available = availableSeats;
    if (available > 20) return 'Open';
    if (available > 10) return 'Limited';
    if (available > 0) return 'Few Left';
    return 'Full';
  }
}

// 🔥 Sample Schedule Data - Enhanced
List<ScheduleModel> sampleSchedules = [
  ScheduleModel(
    id: '1',
    busNumber: 'BR-01-2345',
    routeName: 'Patna → Gaya',
    departureTime: '06:00 AM',
    arrivalTime: '08:30 AM',
    frequency: 'Daily',
    days: 'Mon-Sun',
    status: 'Active',
    busType: 'Volvo AC',
    operatorName: 'Bihar State Transport',
    totalSeats: 42,
    bookedSeats: 32,
    routeId: '1',
    duration: '2 hr 30 min',
  ),
  ScheduleModel(
    id: '2',
    busNumber: 'BR-01-2345',
    routeName: 'Patna → Gaya',
    departureTime: '09:00 AM',
    arrivalTime: '11:30 AM',
    frequency: 'Daily',
    days: 'Mon-Sun',
    status: 'Active',
    busType: 'Volvo AC',
    operatorName: 'Bihar State Transport',
    totalSeats: 42,
    bookedSeats: 28,
    routeId: '1',
    duration: '2 hr 30 min',
  ),
  ScheduleModel(
    id: '3',
    busNumber: 'BR-01-2345',
    routeName: 'Patna → Gaya',
    departureTime: '02:00 PM',
    arrivalTime: '04:30 PM',
    frequency: 'Daily',
    days: 'Mon-Sun',
    status: 'Active',
    busType: 'Volvo AC',
    operatorName: 'Bihar State Transport',
    totalSeats: 42,
    bookedSeats: 15,
    routeId: '1',
    duration: '2 hr 30 min',
  ),
  ScheduleModel(
    id: '4',
    busNumber: 'BR-02-6789',
    routeName: 'Patna → Muzaffarpur',
    departureTime: '07:00 AM',
    arrivalTime: '09:15 AM',
    frequency: 'Daily',
    days: 'Mon-Sun',
    status: 'Active',
    busType: 'Non-AC Sleeper',
    operatorName: 'Muzaffarpur Travels',
    totalSeats: 40,
    bookedSeats: 28,
    routeId: '2',
    duration: '2 hr 15 min',
  ),
  ScheduleModel(
    id: '5',
    busNumber: 'BR-02-6789',
    routeName: 'Patna → Muzaffarpur',
    departureTime: '12:00 PM',
    arrivalTime: '02:15 PM',
    frequency: 'Weekdays',
    days: 'Mon-Fri',
    status: 'Active',
    busType: 'Non-AC Sleeper',
    operatorName: 'Muzaffarpur Travels',
    totalSeats: 40,
    bookedSeats: 20,
    routeId: '2',
    duration: '2 hr 15 min',
  ),
  ScheduleModel(
    id: '6',
    busNumber: 'BR-03-3456',
    routeName: 'Patna → Bhagalpur',
    departureTime: '08:30 AM',
    arrivalTime: '12:45 PM',
    frequency: 'Daily',
    days: 'Mon-Sun',
    status: 'Active',
    busType: 'Non-AC',
    operatorName: 'Bhagalpur Roadways',
    totalSeats: 50,
    bookedSeats: 35,
    routeId: '3',
    duration: '4 hr 15 min',
  ),
  ScheduleModel(
    id: '7',
    busNumber: 'BR-03-3456',
    routeName: 'Patna → Bhagalpur',
    departureTime: '03:00 PM',
    arrivalTime: '07:15 PM',
    frequency: 'Weekdays',
    days: 'Mon-Fri',
    status: 'Inactive',
    busType: 'Non-AC',
    operatorName: 'Bhagalpur Roadways',
    totalSeats: 50,
    bookedSeats: 0,
    routeId: '3',
    duration: '4 hr 15 min',
  ),
  ScheduleModel(
    id: '8',
    busNumber: 'BR-04-7890',
    routeName: 'Patna → Nalanda',
    departureTime: '09:00 AM',
    arrivalTime: '10:30 AM',
    frequency: 'Daily',
    days: 'Mon-Sun',
    status: 'Active',
    busType: 'Volvo AC',
    operatorName: 'Nalanda Express',
    totalSeats: 35,
    bookedSeats: 20,
    routeId: '4',
    duration: '1 hr 30 min',
  ),
  ScheduleModel(
    id: '9',
    busNumber: 'BR-04-7890',
    routeName: 'Patna → Nalanda',
    departureTime: '02:00 PM',
    arrivalTime: '03:30 PM',
    frequency: 'Weekends',
    days: 'Sat-Sun',
    status: 'Active',
    busType: 'Volvo AC',
    operatorName: 'Nalanda Express',
    totalSeats: 35,
    bookedSeats: 10,
    routeId: '4',
    duration: '1 hr 30 min',
  ),
  ScheduleModel(
    id: '10',
    busNumber: 'BR-05-1234',
    routeName: 'Patna → Vaishali',
    departureTime: '10:00 AM',
    arrivalTime: '11:45 AM',
    frequency: 'Daily',
    days: 'Mon-Sun',
    status: 'Cancelled',
    busType: 'Non-AC',
    operatorName: 'Vaishali Travels',
    totalSeats: 40,
    bookedSeats: 0,
    routeId: '5',
    duration: '1 hr 45 min',
  ),
  ScheduleModel(
    id: '11',
    busNumber: 'BR-06-5678',
    routeName: 'Patna → Darbhanga',
    departureTime: '11:00 AM',
    arrivalTime: '02:30 PM',
    frequency: 'Daily',
    days: 'Mon-Sun',
    status: 'Active',
    busType: 'AC Sleeper',
    operatorName: 'Darbhanga Express',
    totalSeats: 45,
    bookedSeats: 25,
    routeId: '6',
    duration: '3 hr 30 min',
  ),
  ScheduleModel(
    id: '12',
    busNumber: 'BR-06-5678',
    routeName: 'Patna → Darbhanga',
    departureTime: '05:00 PM',
    arrivalTime: '08:30 PM',
    frequency: 'Weekdays',
    days: 'Mon-Fri',
    status: 'Active',
    busType: 'AC Sleeper',
    operatorName: 'Darbhanga Express',
    totalSeats: 45,
    bookedSeats: 18,
    routeId: '6',
    duration: '3 hr 30 min',
  ),
  ScheduleModel(
    id: '13',
    busNumber: 'BR-07-9876',
    routeName: 'Gaya → Patna',
    departureTime: '07:30 AM',
    arrivalTime: '10:00 AM',
    frequency: 'Daily',
    days: 'Mon-Sun',
    status: 'Active',
    busType: 'Volvo AC',
    operatorName: 'Gaya Roadways',
    totalSeats: 42,
    bookedSeats: 38,
    routeId: '7',
    duration: '2 hr 30 min',
  ),
  ScheduleModel(
    id: '14',
    busNumber: 'BR-07-9876',
    routeName: 'Gaya → Patna',
    departureTime: '04:00 PM',
    arrivalTime: '06:30 PM',
    frequency: 'Daily',
    days: 'Mon-Sun',
    status: 'Active',
    busType: 'Volvo AC',
    operatorName: 'Gaya Roadways',
    totalSeats: 42,
    bookedSeats: 12,
    routeId: '7',
    duration: '2 hr 30 min',
  ),
  ScheduleModel(
    id: '15',
    busNumber: 'BR-08-4567',
    routeName: 'Bhagalpur → Patna',
    departureTime: '06:30 AM',
    arrivalTime: '10:45 AM',
    frequency: 'Daily',
    days: 'Mon-Sun',
    status: 'Active',
    busType: 'Non-AC',
    operatorName: 'Bhagalpur Roadways',
    totalSeats: 50,
    bookedSeats: 30,
    routeId: '3',
    duration: '4 hr 15 min',
  ),
];

// 🔥 Helper Functions
List<ScheduleModel> getActiveSchedules() {
  return sampleSchedules.where((s) => s.status == 'Active').toList();
}

List<ScheduleModel> getSchedulesByStatus(String status) {
  return sampleSchedules.where((s) => s.status == status).toList();
}

List<ScheduleModel> getSchedulesByRoute(String routeName) {
  return sampleSchedules.where((s) => s.routeName.contains(routeName)).toList();
}

List<ScheduleModel> getSchedulesByBusNumber(String busNumber) {
  return sampleSchedules.where((s) => s.busNumber == busNumber).toList();
}

List<ScheduleModel> getSchedulesByFrequency(String frequency) {
  return sampleSchedules.where((s) => s.frequency == frequency).toList();
}

ScheduleModel? getScheduleById(String id) {
  try {
    return sampleSchedules.firstWhere((s) => s.id == id);
  } catch (e) {
    return null;
  }
}

List<ScheduleModel> searchSchedules(String query) {
  final lowerQuery = query.toLowerCase();
  return sampleSchedules.where((s) => 
    s.routeName.toLowerCase().contains(lowerQuery) ||
    s.busNumber.toLowerCase().contains(lowerQuery) ||
    s.operatorName.toLowerCase().contains(lowerQuery)
  ).toList();
}

// 🔥 Schedule Dashboard Stats
class ScheduleDashboardStats {
  final int totalSchedules;
  final int activeSchedules;
  final int inactiveSchedules;
  final int cancelledSchedules;
  final int totalSeats;
  final int bookedSeats;

  ScheduleDashboardStats({
    required this.totalSchedules,
    required this.activeSchedules,
    required this.inactiveSchedules,
    required this.cancelledSchedules,
    required this.totalSeats,
    required this.bookedSeats,
  });

  factory ScheduleDashboardStats.fromSchedules(List<ScheduleModel> schedules) {
    final active = schedules.where((s) => s.status == 'Active').length;
    final inactive = schedules.where((s) => s.status == 'Inactive').length;
    final cancelled = schedules.where((s) => s.status == 'Cancelled').length;
    final totalSeats = schedules.fold(0, (sum, s) => sum + s.totalSeats);
    final bookedSeats = schedules.fold(0, (sum, s) => sum + s.bookedSeats);

    return ScheduleDashboardStats(
      totalSchedules: schedules.length,
      activeSchedules: active,
      inactiveSchedules: inactive,
      cancelledSchedules: cancelled,
      totalSeats: totalSeats,
      bookedSeats: bookedSeats,
    );
  }
}

// 🔥 Get Schedule Stats
ScheduleDashboardStats getScheduleDashboardStats() {
  return ScheduleDashboardStats.fromSchedules(sampleSchedules);
}

// 🔥 Get Available Schedules (with seats available)
List<ScheduleModel> getAvailableSchedules() {
  return sampleSchedules.where((s) => 
    s.status == 'Active' && s.availableSeats > 0
  ).toList();
}