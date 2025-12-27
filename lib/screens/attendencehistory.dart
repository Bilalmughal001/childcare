import 'package:flutter/material.dart';
import '../../models/child.dart';
import '../../utils/theme.dart';
import 'package:intl/intl.dart';

import '../mockdata/mockdata.dart';
import '../models/attendence.dart';

class AttendanceHistory extends StatefulWidget {
  final Child child;

  AttendanceHistory({required this.child});

  @override
  _AttendanceHistoryState createState() => _AttendanceHistoryState();
}

class _AttendanceHistoryState extends State<AttendanceHistory> {
  String _selectedPeriod = 'This Month';
  final List<String> _periods = ['This Week', 'This Month', 'Last Month', 'Custom'];
  List<AttendanceRecord> _filteredRecords = mockAttendanceRecords;

  @override
  void initState() {
    super.initState();
    _filterRecords();
  }

  void _filterRecords() {
    setState(() {
      if (_selectedPeriod == 'This Week') {
        final weekAgo = DateTime.now().subtract(Duration(days: 7));
        _filteredRecords = mockAttendanceRecords
            .where((record) => record.checkInTime.isAfter(weekAgo))
            .toList();
      } else if (_selectedPeriod == 'This Month') {
        final monthAgo = DateTime.now().subtract(Duration(days: 30));
        _filteredRecords = mockAttendanceRecords
            .where((record) => record.checkInTime.isAfter(monthAgo))
            .toList();
      } else if (_selectedPeriod == 'Last Month') {
        final lastMonthStart = DateTime(2025, 11, 1);
        final lastMonthEnd = DateTime(2025, 11, 30);
        _filteredRecords = mockAttendanceRecords
            .where((record) =>
        record.checkInTime.isAfter(lastMonthStart) &&
            record.checkInTime.isBefore(lastMonthEnd))
            .toList();
      } else {
        _filteredRecords = mockAttendanceRecords;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${widget.child.name}'s Attendance"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Period Selector
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.grey[50],
              child: Row(
                children: [
                  Text(
                    'Period:',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedPeriod,
                          items: _periods.map((period) {
                            return DropdownMenuItem(
                              value: period,
                              child: Text(period),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedPeriod = value!;
                              _filterRecords();
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Stats Summary
            Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem('Days Present', '20', Colors.green),
                      _buildStatItem('Days Absent', '2', Colors.orange),
                      _buildStatItem('Late Arrivals', '3', Colors.red),
                    ],
                  ),
                ),
              ),
            ),
            // Attendance List
            Expanded(
              child: _filteredRecords.isEmpty
                  ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.calendar_today, size: 60, color: Colors.grey[400]),
                    SizedBox(height: 16),
                    Text(
                      'No attendance records',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Try selecting a different period',
                      style: TextStyle(color: Colors.grey[500]),
                    ),
                  ],
                ),
              )
                  : ListView.builder(
                padding: EdgeInsets.only(bottom: 20),
                itemCount: _filteredRecords.length,
                itemBuilder: (context, index) {
                  final record = _filteredRecords[index];
                  return _buildAttendanceItem(record);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildAttendanceItem(AttendanceRecord record) {
    final isToday = DateFormat('yyyy-MM-dd').format(record.checkInTime) ==
        DateFormat('yyyy-MM-dd').format(DateTime.now());

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      DateFormat('MMM dd').format(record.checkInTime),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      record.dayOfWeek,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                if (isToday)
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.blue),
                    ),
                    child: Text(
                      'Today',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Check In',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      DateFormat('hh:mm a').format(record.checkInTime),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.green[700],
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Check Out',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      record.checkOutTime != null
                          ? DateFormat('hh:mm a').format(record.checkOutTime!)
                          : '--',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: record.checkOutTime != null ? Colors.orange[700] : Colors.grey[500],
                      ),
                    ),
                  ],
                ),
                // Column(
                //   crossAxisAlignment: CrossAxisAlignment.start,
                //   children: [
                //     Text(
                //       'Duration',
                //       style: TextStyle(
                //         fontSize: 12,
                //         color: Colors.grey[600],
                //       ),
                //     ),
                //     SizedBox(height: 4),
                //     Text(
                //       record.checkOutTime != null
                //           ? '${record.checkOutTime!.difference(record.checkInTime).inHours}h'
                //           : '--',
                //       style: TextStyle(
                //         fontSize: 16,
                //         fontWeight: FontWeight.w600,
                //         color: Colors.blue[700],
                //       ),
                //     ),
                //   ],
                // ),
              ],
            ),
            if (record.notes != null && record.notes!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.notes, size: 16, color: Colors.grey[600]),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          record.notes!,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}