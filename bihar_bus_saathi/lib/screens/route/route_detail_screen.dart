import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../models/route_model.dart';
import '../../themes/app_theme.dart';
import '../live_tracking/live_tracking_screen.dart';

class RouteDetailScreen extends StatelessWidget {
  final RouteModel route;
  final Color districtColor;

  const RouteDetailScreen({
    super.key,
    required this.route,
    required this.districtColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(route.name),
        backgroundColor: districtColor,
        foregroundColor: Colors.white,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [districtColor, districtColor.withValues(alpha: 0.7)],
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('📤 Share route details'),
                  backgroundColor: Colors.blue,
                ),
              );
            },
            icon: const Icon(Icons.share_rounded),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: AnimationLimiter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bus Info Card
              AnimationConfiguration.staggeredList(
                position: 0,
                duration: const Duration(milliseconds: 400),
                child: SlideAnimation(
                  verticalOffset: 30,
                  child: FadeInAnimation(
                    child: _buildBusInfoCard(),
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // 🔴 LIVE TRACKING BUTTON
              AnimationConfiguration.staggeredList(
                position: 1,
                duration: const Duration(milliseconds: 400),
                child: SlideAnimation(
                  verticalOffset: 30,
                  child: FadeInAnimation(
                    child: _buildLiveTrackingButton(context),
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Stops List Header
              AnimationConfiguration.staggeredList(
                position: 2,
                duration: const Duration(milliseconds: 400),
                child: SlideAnimation(
                  verticalOffset: 30,
                  child: FadeInAnimation(
                    child: _buildStopsHeader(),
                  ),
                ),
              ),
              
              const SizedBox(height: 12),
              
              // Stops List with Animation
              _buildStopsList(),
              
              const SizedBox(height: 20),
              
              // Quick Info Card
              AnimationConfiguration.staggeredList(
                position: 3,
                duration: const Duration(milliseconds: 400),
                child: SlideAnimation(
                  verticalOffset: 30,
                  child: FadeInAnimation(
                    child: _buildQuickInfo(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔥 Bus Info Card - Redesigned
  Widget _buildBusInfoCard() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white,
            districtColor.withValues(alpha: 0.03),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: districtColor.withValues(alpha: 0.15),
            blurRadius: 20,
            spreadRadius: 5,
            offset: const Offset(0, 5),
          ),
        ],
        border: Border.all(
          color: districtColor.withValues(alpha: 0.2),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Bus Icon with Gradient
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      districtColor,
                      districtColor.withValues(alpha: 0.6),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: districtColor.withValues(alpha: 0.3),
                      blurRadius: 15,
                      spreadRadius: 2,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.directions_bus_rounded,
                  size: 30,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          route.busNumber,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.black,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            route.busType,
                            style: TextStyle(
                              fontSize: 9,
                              color: Colors.green,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.route_rounded,
                          size: 14,
                          color: AppTheme.grey,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            route.name,
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.grey,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.person_rounded,
                          size: 12,
                          color: AppTheme.grey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Driver: ${route.driverName}',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppTheme.grey,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(
                          Icons.people_rounded,
                          size: 12,
                          color: AppTheme.grey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${route.bookedSeats}/${route.totalSeats} seats',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppTheme.grey,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Status Badge
              _buildStatusBadge(),
            ],
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildInfoItem('🚀 Departure', route.departureTime),
              _buildInfoItem('🏁 Arrival', route.arrivalTime),
              _buildInfoItem('📍 Stops', '${route.stopsCount}'),
              _buildInfoItem('⏱️ Duration', route.duration),
            ],
          ),
        ],
      ),
    );
  }

  // 🔥 Live Tracking Button - Redesigned
  Widget _buildLiveTrackingButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const LiveTrackingScreen(),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          shadowColor: Colors.green.withValues(alpha: 0.3),
        ),
        icon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 10),
          ],
        ),
        label: const Text(
          '🔴 Track Live Bus',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }

  // 🔥 Stops Header
  Widget _buildStopsHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(
              Icons.location_on_rounded,
              size: 22,
              color: AppTheme.primaryColor,
            ),
            const SizedBox(width: 8),
            Text(
              'Stops (${route.stops.length})',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.black,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            color: districtColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: districtColor.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: Text(
            '${route.stops.length - 1} halts',
            style: TextStyle(
              fontSize: 12,
              color: districtColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  // 🔥 Stops List with Animation
  Widget _buildStopsList() {
    return AnimationLimiter(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: route.stops.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final stop = route.stops[index];
          final isFirst = index == 0;
          final isLast = index == route.stops.length - 1;
          
          return AnimationConfiguration.staggeredList(
            position: index,
            duration: const Duration(milliseconds: 400),
            delay: const Duration(milliseconds: 50),
            child: SlideAnimation(
              verticalOffset: 20,
              child: FadeInAnimation(
                child: _buildStopItem(stop, index, isFirst, isLast),
              ),
            ),
          );
        },
      ),
    );
  }

  // 🔥 Stop Item - Redesigned
  Widget _buildStopItem(StopModel stop, int index, bool isFirst, bool isLast) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          // Stop Indicator
          Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  gradient: isFirst
                      ? const LinearGradient(colors: [Colors.green, Colors.lightGreen])
                      : isLast
                          ? const LinearGradient(colors: [Colors.red, Colors.orange])
                          : LinearGradient(
                              colors: [
                                districtColor,
                                districtColor.withValues(alpha: 0.6),
                              ],
                            ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: (isFirst
                              ? Colors.green
                              : isLast
                                  ? Colors.red
                                  : districtColor)
                          .withValues(alpha: 0.3),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 30,
                  color: Colors.grey.shade300,
                ),
            ],
          ),
          const SizedBox(width: 16),
          
          // Stop Info
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    isFirst || isLast
                        ? (isFirst ? Colors.green.withValues(alpha: 0.05) : Colors.red.withValues(alpha: 0.05))
                        : Colors.grey.shade50,
                    Colors.white,
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isFirst
                      ? Colors.green.withValues(alpha: 0.2)
                      : isLast
                          ? Colors.red.withValues(alpha: 0.2)
                          : Colors.grey.shade200,
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              stop.name,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.black,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              stop.landmark,
                              style: TextStyle(
                                fontSize: 10,
                                color: AppTheme.grey,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: stop.stopTypeColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: stop.stopTypeColor.withValues(alpha: 0.2),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          stop.stopTypeDisplay,
                          style: TextStyle(
                            fontSize: 8,
                            fontWeight: FontWeight.w600,
                            color: stop.stopTypeColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Arrival
                      Row(
                        children: [
                          const Icon(
                            Icons.arrow_downward_rounded,
                            size: 14,
                            color: Colors.green,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            stop.arrivalTime,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppTheme.black,
                            ),
                          ),
                        ],
                      ),
                      // Departure
                      Row(
                        children: [
                          const Icon(
                            Icons.arrow_upward_rounded,
                            size: 14,
                            color: Colors.orange,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            stop.departureTime,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppTheme.black,
                            ),
                          ),
                        ],
                      ),
                      // Halt
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Colors.blue.withValues(alpha: 0.2),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          '⏱ ${stop.haltDuration} min',
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.blue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (isFirst)
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        '🟢 Starting Point',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.green,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  if (isLast)
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        '🔴 End Point',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.red,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔥 Quick Info - Redesigned
  Widget _buildQuickInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            districtColor.withValues(alpha: 0.05),
            Colors.white,
            districtColor.withValues(alpha: 0.02),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: districtColor.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: districtColor.withValues(alpha: 0.05),
            blurRadius: 10,
            spreadRadius: 2,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  districtColor,
                  districtColor.withValues(alpha: 0.7),
                ],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: districtColor.withValues(alpha: 0.3),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Icon(
              Icons.info_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '🕐 Estimated Journey Time',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: districtColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _calculateTotalTime(),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.black,
                  ),
                ),
                Text(
                  '${route.distance} km • ${route.frequency}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔥 Status Badge - Redesigned
  Widget _buildStatusBadge() {
    Color statusColor;
    String statusText;
    String statusEmoji;
    
    switch (route.status) {
      case 'active':
        statusColor = Colors.green;
        statusText = 'Active';
        statusEmoji = '🟢';
        break;
      case 'delayed':
        statusColor = Colors.orange;
        statusText = 'Delayed';
        statusEmoji = '🟡';
        break;
      case 'cancelled':
        statusColor = Colors.red;
        statusText = 'Cancelled';
        statusEmoji = '🔴';
        break;
      default:
        statusColor = Colors.grey;
        statusText = 'Unknown';
        statusEmoji = '⚪';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            statusColor.withValues(alpha: 0.1),
            statusColor.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: statusColor.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            statusEmoji,
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(width: 4),
          if (route.status == 'active')
            AnimatedContainer(
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOut,
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: statusColor,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: statusColor.withValues(alpha: 0.5),
                    spreadRadius: 2,
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          if (route.status == 'active') const SizedBox(width: 4),
          Text(
            statusText,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: statusColor,
            ),
          ),
        ],
      ),
    );
  }

  // 🔥 Info Item - Redesigned
  Widget _buildInfoItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: AppTheme.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: districtColor.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: districtColor.withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          child: Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: districtColor,
            ),
          ),
        ),
      ],
    );
  }

  // 🔥 Calculate Total Time
  String _calculateTotalTime() {
    if (route.stops.isEmpty) return 'N/A';
    
    try {
      final firstStop = route.stops.first;
      final lastStop = route.stops.last;
      
      final firstTime = _parseTime(firstStop.departureTime);
      final lastTime = _parseTime(lastStop.arrivalTime);
      
      if (firstTime != null && lastTime != null) {
        final diff = lastTime.difference(firstTime);
        final hours = diff.inHours;
        final minutes = diff.inMinutes % 60;
        
        if (hours > 0) {
          return '$hours hr $minutes min';
        } else {
          return '$minutes minutes';
        }
      }
      
      return '${(route.stops.length * 5) + 10} minutes';
    } catch (e) {
      return '${(route.stops.length * 5) + 10} minutes';
    }
  }

  DateTime? _parseTime(String timeStr) {
    try {
      final parts = timeStr.split(' ');
      if (parts.length == 2) {
        final timeParts = parts[0].split(':');
        final hour = int.parse(timeParts[0]);
        final minute = int.parse(timeParts[1]);
        final isPM = parts[1].toUpperCase() == 'PM';
        
        var finalHour = hour;
        if (isPM && hour != 12) finalHour = hour + 12;
        if (!isPM && hour == 12) finalHour = 0;
        
        final now = DateTime.now();
        return DateTime(now.year, now.month, now.day, finalHour, minute);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}