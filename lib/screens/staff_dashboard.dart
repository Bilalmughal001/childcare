import 'package:flutter/material.dart';
import 'package:medicalcare/screens/login_screen.dart';
import 'package:medicalcare/screens/staffProfileScreen.dart';
import '../mockdata/mockdata.dart';
import 'QRScreens.dart';

class StaffDashboard extends StatefulWidget {
  @override
  State<StaffDashboard> createState() => _StaffDashboardState();
}

class _StaffDashboardState extends State<StaffDashboard> {
  int checkedInCount = 16;
  int checkedOutCount = 8;
  int totalKids = 32;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.push(
              context, MaterialPageRoute(builder: (context) => LoginScreen())),
        ),
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Text('Springfield Daycare', style: TextStyle(fontSize: 18)),
            Text(
              'Good Morning, Sarah!',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'scan',
                child: const ListTile(
                  leading: Icon(Icons.qr_code_scanner),
                  title: Text('Scan QR Code'),
                ),
              ),
              PopupMenuItem(
                value: 'profile',
                child: const ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Profile'),
                ),
              ),
              PopupMenuItem(
                value: 'logout',
                child: const ListTile(
                  leading: Icon(Icons.logout),
                  title: Text('Logout'),
                ),
              ),
            ],
            onSelected: (value) {
              if (value == 'scan') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const QRScanScreen()),
                );
              } else if (value == 'profile') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const StaffProfileScreen(
                      name: 'Sarah Johnson',
                      role: 'Lead Teacher',
                      email: 'sarah.johnson@springfield.com',
                      phone: '(555) 123-4567',
                    ),
                  ),
                );
              } else if (value == 'logout') {
                // Handle logout
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                );
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _summaryCard(),
              const SizedBox(height: 32),
              _quickActions(),
              const SizedBox(height: 28),
              _recentCheckins(),
            ],
          ),
        ),
      ),
    );
  }

  // ===================== SUMMARY =====================
  Widget _summaryCard() {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "TODAY'S SUMMARY",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.blue.shade800,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatCard('Checked In', checkedInCount.toString(),
                    Colors.green, Icons.check_circle),
                _buildStatCard('Checked Out', checkedOutCount.toString(),
                    Colors.orange, Icons.exit_to_app),
                _buildStatCard('Total Kids', totalKids.toString(), Colors.blue,
                    Icons.child_care),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ===================== QUICK ACTIONS =====================
  Widget _quickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          childAspectRatio: 1.2,
          children: [
            _buildActionButton(
              icon: Icons.search,
              label: 'SEARCH\nCHILD',
              gradient: const LinearGradient(
                colors: [Color(0xFF43CEA2), Color(0xFF185A9D)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              onTap: () => Navigator.pushNamed(context, '/search-child'),
            ),
            _buildActionButton(
              icon: Icons.list_alt,
              label: 'VIEW ALL\nCHILDREN',
              gradient: const LinearGradient(
                colors: [Color(0xFFFFA726), Color(0xFFEF5350)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              onTap: () => Navigator.pushNamed(context, '/all-children-list'),
            ),
          ],
        ),
      ],
    );
  }

  // ===================== RECENT CHECK-INS =====================
  Widget _recentCheckins() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Check-Ins',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 280,
          child: Card(
            elevation: 3,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListView.builder(
              itemCount: mockChildren.take(5).length,
              itemBuilder: (context, index) {
                final child = mockChildren[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue.shade100,
                    child: Text(
                      child.name[0],
                      style: const TextStyle(color: Colors.blue),
                    ),
                  ),
                  title: Text(child.name),
                  subtitle: Text('Room ${child.room} - ${child.roomName}'),
                  trailing: Chip(
                    label: Text(child.isCheckedIn ? 'In' : 'Out'),
                    backgroundColor: child.isCheckedIn
                        ? Colors.green.shade100
                        : Colors.orange.shade100,
                  ),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/child-profile-staff',
                      arguments: child,
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  // ===================== REUSABLE =====================
  Widget _buildStatCard(
      String title, String value, Color color, IconData icon) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style:
          TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: color),
        ),
        const SizedBox(height: 4),
        Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required LinearGradient gradient,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Ink(
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 36, color: Colors.white),
              const SizedBox(height: 12),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}