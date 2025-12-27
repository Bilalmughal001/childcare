import 'package:flutter/material.dart';
import '../models/attendence.dart';
import '../models/child.dart';

class DataService with ChangeNotifier {
  List<Child> _children = [];
  List<AttendanceRecord> _attendanceRecords = [];

  List<Child> get children => _children;
  List<Child> get recentCheckIns => _children
      .where((child) => child.isCheckedIn)
      .take(5)
      .toList();

  Future<void> loadData() async {
    // Load data from API or local storage
    _children = [
      // Sample data
      Child(
        id: '1',
        name: 'Emma Smith',
        age: 4,
        room: 'A',
        roomName: 'Toddlers',
        allergies: ['Peanuts (Severe)', 'Dairy (Mild)'],
        medicalInfo: ['Asthma Inhaler', 'EpiPen in office'],
        emergencyContacts: [
          EmergencyContact(
            name: 'Jennifer Smith',
            relationship: 'Mom',
            phone: '(555) 123-4567',
          ),
          EmergencyContact(
            name: 'Michael Smith',
            relationship: 'Dad',
            phone: '(555) 123-4568',
          ),
        ],
        notes: 'Prefers quiet activities',
        isCheckedIn: true,
        checkInTime: DateTime(2025, 12, 20, 8, 15),
      ),
      // Add more children...
    ];

    notifyListeners();
  }

  Future<void> checkInChild(String childId, String? notes) async {
    // Handle check-in logic
    notifyListeners();
  }

  Future<void> checkOutChild(String childId) async {
    // Handle check-out logic
    notifyListeners();
  }
}