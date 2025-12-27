import 'package:flutter/material.dart';
import '../../models/child.dart';
import '../../utils/theme.dart';

class ChildProfileStaff extends StatelessWidget {
  final Child child;

  ChildProfileStaff({required this.child});

  void _editChildProfile(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit Child Profile'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: InputDecoration(
                  labelText: 'Child Name',
                  border: OutlineInputBorder(),
                ),
                controller: TextEditingController(text: child.name),
              ),
              SizedBox(height: 16),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Age',
                  border: OutlineInputBorder(),
                ),
                controller: TextEditingController(text: child.age.toString()),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 16),
              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Notes',
                  border: OutlineInputBorder(),
                ),
                controller: TextEditingController(text: child.notes ?? ''),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Profile updated successfully')),
              );
            },
            child: Text('SAVE'),
          ),
        ],
      ),
    );
  }

  void _shareChildProfile(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Sharing child profile...')),
    );
  }

  void _showMedicalInfoDetail(BuildContext context, String info) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Medical Information'),
        content: Text('$info\n\nLocation: Main office cabinet\nLast updated: Dec 15, 2025'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('CLOSE'),
          ),
        ],
      ),
    );
  }

  void _makePhoneCall(BuildContext context, String phone) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Call Emergency Contact'),
        content: Text('Call $phone?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Calling $phone...')),
              );
            },
            child: Text('CALL'),
          ),
        ],
      ),
    );
  }

  void _sendMessage(BuildContext context, String phone) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Send Message'),
        content: TextField(
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Type your message...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Message sent to $phone')),
              );
            },
            child: Text('SEND'),
          ),
        ],
      ),
    );
  }

  void _checkInChild(BuildContext context) {
    Navigator.pushNamed(context, '/check-in-confirmation');
  }

  void _checkOutChild(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Check Out Confirmation'),
        content: Text('Are you sure you want to check out ${child.name}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${child.name} checked out successfully')),
              );
            },
            child: Text('CHECK OUT'),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    final hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : hour;
    return '$displayHour:$minute $period';
  }

  Widget _buildSection({
    required BuildContext context,
    required String title,
    required IconData icon,
    required Color color,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
          child: Row(
            children: [
              Icon(icon, color: color, size: 24),
              SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
        ...children,
        Divider(height: 1, thickness: 1),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Child Profile'),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () {
              _editChildProfile(context);
            },
          ),
          IconButton(
            icon: Icon(Icons.share),
            onPressed: () {
              _shareChildProfile(context);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Profile Header
              Container(
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.blue[50]!, Colors.white],
                  ),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.blue[100],
                      child: child.photoUrl != null
                          ? ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: Image.network(child.photoUrl!),
                      )
                          : Text(
                        child.name[0],
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      '${child.name}, Age ${child.age}',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '${child.room} - ${child.roomName}',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 16),
                    // Status Card
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: child.isCheckedIn ? Colors.green[50] : Colors.orange[50],
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: child.isCheckedIn ? Colors.green : Colors.orange,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                child.isCheckedIn ? Icons.check_circle : Icons.pending,
                                color: child.isCheckedIn ? Colors.green : Colors.orange,
                              ),
                              SizedBox(width: 8),
                              Text(
                                child.isCheckedIn ? 'Checked In' : 'Checked Out',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: child.isCheckedIn ? Colors.green : Colors.orange,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            child.isCheckedIn && child.checkInTime != null
                                ? 'Time: ${_formatTime(child.checkInTime!)}'
                                : child.checkOutTime != null
                                ? 'Time: ${_formatTime(child.checkOutTime!)}'
                                : 'Time: --',
                            style: TextStyle(
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Allergy Alert Section
              if (child.allergies.isNotEmpty)
                _buildSection(
                  context: context,
                  title: 'ALLERGY ALERT',
                  icon: Icons.warning,
                  color: Colors.red,
                  children: child.allergies
                      .map((allergy) => ListTile(
                    leading: Icon(Icons.warning, color: Colors.red),
                    title: Text(
                      allergy,
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    subtitle: Text(allergy.contains('Severe')
                        ? 'Requires immediate attention'
                        : 'Monitor closely'),
                  ))
                      .toList(),
                ),
              // Medical Info Section
              if (child.medicalInfo.isNotEmpty)
                _buildSection(
                  context: context,
                  title: 'MEDICAL INFO',
                  icon: Icons.medical_services,
                  color: Colors.blue,
                  children: child.medicalInfo
                      .map((info) => ListTile(
                    leading: Icon(Icons.medical_services, color: Colors.blue),
                    title: Text(info),
                    trailing: IconButton(
                      icon: Icon(Icons.info, color: Colors.blue),
                      onPressed: () {
                        _showMedicalInfoDetail(context, info);
                      },
                    ),
                  ))
                      .toList(),
                ),
              // Emergency Contacts Section
              _buildSection(
                context: context,
                title: 'EMERGENCY CONTACTS',
                icon: Icons.contacts,
                color: Colors.green,
                children: child.emergencyContacts
                    .map((contact) => ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.green[100],
                    child: Icon(Icons.person, color: Colors.green),
                  ),
                  title: Text(contact.name),
                  subtitle: Text(contact.relationship),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.phone, color: Colors.green),
                        onPressed: () {
                          _makePhoneCall(context, contact.phone);
                        },
                      ),

                    ],
                  ),
                ))
                    .toList(),
              ),
              // Notes Section
              if (child.notes != null && child.notes!.isNotEmpty)
                _buildSection(
                  context: context,
                  title: 'NOTES',
                  icon: Icons.notes,
                  color: Colors.purple,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        child.notes!,
                        style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                      ),
                    ),
                  ],
                ),
              // Full-width Check In / Check Out Button
              Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: child.isCheckedIn
                        ? () {
                      _checkOutChild(context);
                    }
                        : () {
                      _checkInChild(context);
                    },
                    icon: Icon(child.isCheckedIn ? Icons.exit_to_app : Icons.login),
                    label: Text(child.isCheckedIn ? 'CHECK OUT' : 'CHECK IN'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: child.isCheckedIn ? Colors.orange : Colors.green,
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
