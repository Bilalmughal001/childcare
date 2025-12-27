enum UserType { staff, parent }

class User {
  final String id;
  final String name;
  final String email;
  final UserType type;
  final List<String>? childrenIds; // For parents
  final String? facility;
  final String? phone;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.type,
    this.childrenIds,
    this.facility,
    this.phone,
  });
}