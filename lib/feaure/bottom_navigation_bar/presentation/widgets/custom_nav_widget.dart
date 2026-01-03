import 'package:flutter/material.dart';
import 'package:lifeinfotech_ams/feaure/bottom_navigation_bar/presentation/screens/profile_screen.dart';
// import 'package:lifeinfotech_ams/feaure/bottom_navigation_bar/presentation/screens/profile_screen.dart';
import 'package:lifeinfotech_ams/feaure/bottom_navigation_bar/presentation/screens/report_screen.dart';
import 'package:lifeinfotech_ams/feaure/bottom_navigation_bar/presentation/screens/setting_screen.dart';
import 'package:lifeinfotech_ams/feaure/dashboard_screen/presentation/screens/dash_board_screen.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/screens/home_screen.dart';



class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({Key? key}) : super(key: key);

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ReportScreen(),
    const DashBoardScreen(), // FAB placeholder (index 2)
    const ProfileScreen(),
    const SettingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _screens[_selectedIndex],
      bottomNavigationBar: ClipPath(
        clipper: BottomNavClipper(),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1E3A5F),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildNavItem(
                    icon: Icons.home_outlined,
                    label: 'Home',
                    index: 0,
                  ),
                  _buildNavItem(
                    icon: Icons.description_outlined,
                    label: 'Report',
                    index: 1,
                  ),
                  const SizedBox(width: 48),
                  _buildNavItem(
                    icon: Icons.person_outline,
                    label: 'Profile',
                    index: 3,
                  ),
                  _buildNavItem(
                    icon: Icons.settings_outlined,
                    label: 'Setting',
                    index: 4,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFE91E63), Color(0xFFF06292)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE91E63).withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () {
            setState(() {
              _selectedIndex = 2;
            });
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: const Icon(
            Icons.print,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.white60,
              size: 26,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.white60,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BottomNavClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    double centerX = size.width / 2;
    double curveDepth = 15.0;
    double notchDepth = 15.0; // Increased depth for the center notch

    // Start from top left (0, curveDepth)
    path.moveTo(0, curveDepth);

    // Create arc from left side to center (curving downward)
    path.quadraticBezierTo(
      centerX / 2, // Control point X at quarter width
      0,           // Control point Y at top
      centerX - 40, // End point X (left of FAB)
      0,           // End point Y at top
    );

    // Create deeper notch for FAB
    path.quadraticBezierTo(
      centerX - 35,
      0,
      centerX - 35,
      notchDepth,
    );

    path.arcToPoint(
      Offset(centerX + 35, notchDepth),
      radius: const Radius.circular(40),
      clockwise: false,
    );

    path.quadraticBezierTo(
      centerX + 35,
      0,
      centerX + 40,
      0,
    );

    // Create arc from center to right side (curving downward)
    path.quadraticBezierTo(
      centerX + (size.width - centerX) / 2, // Control point X at three-quarter width
      0,                                      // Control point Y at top
      size.width,                             // End point X at right edge
      curveDepth,                            // End point Y with curve depth
    );

    // Complete the rectangle
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}