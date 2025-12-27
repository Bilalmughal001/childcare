class AttendanceRecord {
  final String id;
  final String childId;
  final DateTime checkInTime;
  final DateTime? checkOutTime;
  final String? notes;

  AttendanceRecord({
    required this.id,
    required this.childId,
    required this.checkInTime,
    this.checkOutTime,
    this.notes,
  });

  String get formattedDate {
    return '${checkInTime.month}/${checkInTime.day}';
  }

  String get dayOfWeek {
    List<String> days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[checkInTime.weekday - 1];
  }
}