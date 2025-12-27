import 'package:flutter/material.dart';
import 'package:medicalcare/screens/QRScreens.dart';
import 'package:medicalcare/screens/allChildrenlist.dart';
import 'package:medicalcare/screens/attendencehistory.dart';
import 'package:medicalcare/screens/check_in_confirmation.dart';
import 'package:medicalcare/screens/childProfileParent.dart';
import 'package:medicalcare/screens/childProfileScreen.dart';
import 'package:medicalcare/screens/login_screen.dart';
import 'package:medicalcare/screens/parent_dashboard.dart';
import 'package:medicalcare/screens/search_child.dart';
import 'package:medicalcare/screens/staff_dashboard.dart';
import 'mockdata/mockdata.dart';
import 'utils/theme.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Childcare Check-In',
      theme: appTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => LoginScreen(),
        '/staff-dashboard': (context) => StaffDashboard(),
        '/parent-dashboard': (context) => ParentDashboard(),
        '/qr-scanner': (context) => QRScanScreen(),
        '/search-child': (context) => SearchChildScreen(),
        '/child-profile-staff': (context) => ChildProfileStaff(child: mockChildren[0]),
        '/check-in-confirmation': (context) => CheckInConfirmation(
          childName: 'Emma Smith',
          allergies: ['Peanuts (Severe)'],
        ),
        '/all-children-list': (context) => AllChildrenList(),
        '/child-profile-parent': (context) => ChildProfileParent(child: mockChildren[0]),
        '/attendance-history': (context) => AttendanceHistory(child: mockChildren[0]),
      },
    );
  }
}