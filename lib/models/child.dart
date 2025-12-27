class Child {
  final String id;
  final String name;
  final int age;
  final String room;
  final String roomName;
  final List<String> allergies;
  final List<String> medicalInfo;
  final List<EmergencyContact> emergencyContacts;
  final String? notes;
  final String? photoUrl;
  final bool isCheckedIn;
  final DateTime? checkInTime;
  final DateTime? checkOutTime;

  Child({
    required this.id,
    required this.name,
    required this.age,
    required this.room,
    required this.roomName,
    this.allergies = const [],
    this.medicalInfo = const [],
    this.emergencyContacts = const [],
    this.notes,
    this.photoUrl,
    required this.isCheckedIn,
    this.checkInTime,
    this.checkOutTime,
  });
}

class EmergencyContact {
  final String name;
  final String relationship;
  final String phone;
  final String? email;

  EmergencyContact({
    required this.name,
    required this.relationship,
    required this.phone,
    this.email,
  });
}