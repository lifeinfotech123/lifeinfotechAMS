import 'package:flutter/material.dart';

import '../screen/student_course_screen.dart';
import '../screen/student_dashbord_screen.dart';
import '../screen/student_id_card_screen.dart';
import '../screen/student_profile_screen.dart';

class StudentBottomBar extends StatefulWidget {
  const StudentBottomBar({super.key});

  @override
  State<StudentBottomBar> createState() => _StudentBottomBarState();
}

class _StudentBottomBarState extends State<StudentBottomBar> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    StudentDashboardPage(),
    StudentProfileScreen(),
    // ReceiptsPaymentsPage(),
    StudentIdCardScreen(),
    StudentCourseScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      body: _pages[_currentIndex],

      // ================= BOTTOM NAVIGATION =================
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 8,
            ),
            child: BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },

              type: BottomNavigationBarType.fixed,

              backgroundColor: Colors.white,

              elevation: 0,

              selectedItemColor: const Color(0xFF4F46E5),
              unselectedItemColor: const Color(0xFF8B8F9C),

              selectedFontSize: 11,
              unselectedFontSize: 10,

              selectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w700,
              ),

              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
              ),

              items: const [

                // ================= DASHBOARD =================
                BottomNavigationBarItem(
                  icon: Icon(Icons.dashboard_outlined),
                  activeIcon: Icon(Icons.dashboard),
                  label: "Dashboard",
                ),

                // ================= PROFILE =================
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  activeIcon: Icon(Icons.person),
                  label: "My Profile",
                ),

                // ================= RECEIPTS =================
                // BottomNavigationBarItem(
                //   icon: Icon(Icons.receipt_long_outlined),
                //   activeIcon: Icon(Icons.receipt_long),
                //   label: "Payments",
                // ),

                // ================= CERTIFICATE =================
                BottomNavigationBarItem(
                  icon: Icon(Icons.workspace_premium_outlined),
                  activeIcon: Icon(Icons.workspace_premium),
                  label: "Certificate",
                ),

                // ================= STUDY MATERIAL =================
                BottomNavigationBarItem(
                  icon: Icon(Icons.menu_book_outlined),
                  activeIcon: Icon(Icons.menu_book),
                  label: "Study",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

///  Amrita Kumari

