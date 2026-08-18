import 'package:flutter/material.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lifeinfotech_ams/feaure/bottom_navigation_bar/presentation/widgets/custom_nav_widget.dart';
import 'package:lifeinfotech_ams/feaure/auth/presentation/screens/login_screen.dart';
import 'package:lifeinfotech_ams/resources/ImageAssets/ImageAssets.dart';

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
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.80,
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
              Color(0xff3A8583FF),
              Color(0xFF3A8583FF),
              Color(0xFF3A8583FF),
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

                  const Spacer(flex: 2),

                  // =================================================
                  // LOGO
                  // =================================================

                  Container(
                    height: 150,
                    width: 150,
                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 25,
                          spreadRadius: 3,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),

                    child: Image.asset(
                      ImageAssets.applogo,
                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // =================================================
                  // APP NAME
                  // =================================================

                  const Text(
                    "Life Infotech",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: Colors.blue,
                      letterSpacing: 1.2,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // =================================================
                  // SUB TITLE
                  // =================================================

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.20),
                      ),
                    ),

                    child: const Text(
                      "Office Management App",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.blue,
                        letterSpacing: 0.5,
                      ),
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
                    height: 28,
                    width: 28,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "Loading...",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white70,
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  const Spacer(),

                  // =================================================
                  // VERSION / COPYRIGHT
                  // =================================================

                  const Padding(
                    padding: EdgeInsets.only(bottom: 25),
                    child: Text(
                      "Powered by Life Infotech",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white60,
                        letterSpacing: 0.4,
                      ),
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