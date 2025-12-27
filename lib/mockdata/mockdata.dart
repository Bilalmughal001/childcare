import '../models/attendence.dart';
import '../models/child.dart';

// Mock Children Data
List<Child> mockChildren = [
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
    photoUrl: null,
    isCheckedIn: true,
    checkInTime: DateTime.now().subtract(Duration(hours: 2)),
    checkOutTime: null,
  ),
  Child(
    id: '2',
    name: 'Liam Jones',
    age: 3,
    room: 'B',
    roomName: 'Preschool',
    allergies: [],
    medicalInfo: [],
    emergencyContacts: [
      EmergencyContact(
        name: 'Sarah Jones',
        relationship: 'Mom',
        phone: '(555) 234-5678',
      ),
    ],
    notes: null,
    photoUrl: null,
    isCheckedIn: true,
    checkInTime: DateTime.now().subtract(Duration(hours: 3)),
    checkOutTime: null,
  ),
  Child(
    id: '3',
    name: 'Noah Brown',
    age: 5,
    room: 'C',
    roomName: 'Kindergarten',
    allergies: [],
    medicalInfo: [],
    emergencyContacts: [
      EmergencyContact(
        name: 'James Brown',
        relationship: 'Dad',
        phone: '(555) 345-6789',
      ),
    ],
    notes: null,
    photoUrl: null,
    isCheckedIn: false,
    checkInTime: null,
    checkOutTime: DateTime.now().subtract(Duration(hours: 1)),
  ),
  Child(
    id: '4',
    name: 'Olivia Davis',
    age: 4,
    room: 'A',
    roomName: 'Toddlers',
    allergies: ['Lactose Intolerant'],
    medicalInfo: [],
    emergencyContacts: [
      EmergencyContact(
        name: 'Emily Davis',
        relationship: 'Mom',
        phone: '(555) 456-7890',
      ),
    ],
    notes: null,
    photoUrl: null,
    isCheckedIn: true,
    checkInTime: DateTime.now().subtract(Duration(hours: 1)),
    checkOutTime: null,
  ),
  Child(
    id: '5',
    name: 'Sophia Wilson',
    age: 3,
    room: 'B',
    roomName: 'Preschool',
    allergies: [],
    medicalInfo: [],
    emergencyContacts: [
      EmergencyContact(
        name: 'David Wilson',
        relationship: 'Dad',
        phone: '(555) 567-8901',
      ),
    ],
    notes: null,
    photoUrl: null,
    isCheckedIn: true,
    checkInTime: DateTime.now().subtract(Duration(hours: 2, minutes: 30)),
    checkOutTime: null,
  ),
];

// Mock Attendance Records for Emma Smith
List<AttendanceRecord> mockAttendanceRecords = [
  AttendanceRecord(
    id: '1',
    childId: '1',
    checkInTime: DateTime(2025, 12, 20, 8, 15),
    checkOutTime: null,
  ),
  AttendanceRecord(
    id: '2',
    childId: '1',
    checkInTime: DateTime(2025, 12, 19, 8, 0),
    checkOutTime: DateTime(2025, 12, 19, 17, 30),
  ),
  AttendanceRecord(
    id: '3',
    childId: '1',
    checkInTime: DateTime(2025, 12, 18, 8, 30),
    checkOutTime: DateTime(2025, 12, 18, 17, 45),
  ),
  AttendanceRecord(
    id: '4',
    childId: '1',
    checkInTime: DateTime(2025, 12, 17, 8, 10),
    checkOutTime: DateTime(2025, 12, 17, 17, 15),
  ),
  AttendanceRecord(
    id: '5',
    childId: '1',
    checkInTime: DateTime(2025, 12, 16, 8, 20),
    checkOutTime: DateTime(2025, 12, 16, 17, 0),
  ),
];