import 'package:flutter/material.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lifeinfotech_ams/feaure/bottom_navigation_bar/presentation/widgets/custom_nav_widget.dart';
import 'package:lifeinfotech_ams/feaure/auth/presentation/screens/login_screen.dart';
import 'package:lifeinfotech_ams/resources/ImageAssets/ImageAssets.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Apne project ke imports yahan rakho
// import 'package:your_app/constants/image_assets.dart';
// import 'package:your_app/screens/login_screen.dart';
// import 'package:your_app/screens/bottom_nav_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // =========================================================
    // ANIMATION
    // =========================================================

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.75,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );

    _animationController.forward();

    // =========================================================
    // CHECK LOGIN
    // =========================================================

    _checkLoginStatus();
  }

  // =========================================================
  // CHECK LOGIN STATUS
  // =========================================================

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();

    final String? token = prefs.getString('access_token');

    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;

      if (token != null && token.isNotEmpty) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const BottomNavScreen(),
          ),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const LoginScreen(),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        // =====================================================
        // BACKGROUND
        // =====================================================

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF3A8583),
              Color(0xFF2F7472),
              Color(0xFF245E5C),
            ],
          ),
        ),

        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Column(
                children: [

                  // =================================================
                  // TOP SPACE
                  // =================================================

                  const Spacer(flex: 3),

                  // =================================================
                  // LOGO
                  // =================================================

                  Container(
                    height: 220,
                    width: 220,

                    // Increased padding
                    // White background becomes more visible
                    // Logo becomes smaller
                    padding: const EdgeInsets.all(55),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.20),
                          blurRadius: 35,
                          spreadRadius: 5,
                          offset: const Offset(0, 15),
                        ),
                      ],
                    ),

                    child: Image.asset(
                      ImageAssets.applogo,
                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // =================================================
                  // APP NAME
                  // =================================================

                  const Text(
                    "Life Infotech",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 0.8,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // =================================================
                  // TAGLINE
                  // =================================================

                  const Text(
                    "Office Management",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: Colors.white70,
                      letterSpacing: 1.2,
                    ),
                  ),

                  const SizedBox(height: 35),

                  // =================================================
                  // SMALL LINE
                  // =================================================

                  Container(
                    height: 3,
                    width: 45,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),

                  // =================================================
                  // MIDDLE SPACE
                  // =================================================

                  const Spacer(),

                  // =================================================
                  // LOADING
                  // =================================================

                  const SizedBox(
                    height: 25,
                    width: 25,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  const Text(
                    "Please wait...",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.5,
                    ),
                  ),

                  const Spacer(),

                  // =================================================
                  // BOTTOM BRANDING
                  // =================================================

                  const Padding(
                    padding: EdgeInsets.only(bottom: 25),
                    child: Column(
                      children: [
                        Text(
                          "Powered by",
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.white54,
                            letterSpacing: 0.5,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          "Life Infotech",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}