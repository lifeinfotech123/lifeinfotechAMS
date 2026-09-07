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

    // ============================================================
    // ANIMATION
    // ============================================================

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.92,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );

    _animationController.forward();

    _checkLoginStatus();
  }

  // ============================================================
  // CHECK LOGIN STATUS
  // ============================================================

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

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final Size screen = MediaQuery.of(context).size;

    // Screen height ke according image size
    final bool smallScreen = screen.height < 700;

    final double headerHeight = smallScreen ? 140 : 155;

    final double logoSize = smallScreen ? 62 : 68;

    final double splashImageHeight =
    smallScreen ? 210 : 245;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,

          child: ScaleTransition(
            scale: _scaleAnimation,

            child: Column(
              children: [

                // ==================================================
                // BLUE TOP HEADER
                // ==================================================

                Container(
                  width: double.infinity,
                  height: headerHeight,

                  decoration: const BoxDecoration(
                    color: Color(0xFF0645B8),

                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(42),
                      bottomRight: Radius.circular(42),
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 12,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [

                      // ==================================================
                      // TOP LOGO
                      // ==================================================

                      Container(
                        height: logoSize,
                        width: logoSize,

                        padding: const EdgeInsets.all(7),

                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),

                        child: ClipOval(
                          child: Image.asset(
                            ImageAssets.applogo,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      const SizedBox(height: 5),

                      // ==================================================
                      // COMPANY NAME
                      // ==================================================

                      const Text(
                        "Life Infotech",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 0.4,
                        ),
                      ),

                      const SizedBox(height: 1),

                      // ==================================================
                      // IT SOLUTION
                      // ==================================================

                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.center,

                        children: [

                          Container(
                            width: 30,
                            height: 1,
                            color: Colors.white70,
                          ),

                          const SizedBox(width: 6),

                          const Text(
                            "IT SOLUTION",
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 3.2,
                            ),
                          ),

                          const SizedBox(width: 6),

                          Container(
                            width: 30,
                            height: 1,
                            color: Colors.white70,
                          ),
                        ],
                      ),

                      const SizedBox(height: 2),

                      const Text(
                        "We Code Your Success",
                        style: TextStyle(
                          fontSize: 9,
                          color: Colors.white70,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                // ==================================================
                // MAIN AREA
                // ==================================================

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),

                    child: Column(
                      children: [

                        // ==================================================
                        // MAIN SERVICE IMAGE
                        // ==================================================

                        Expanded(
                          flex: 5,

                          child: Container(
                            width: double.infinity,

                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 5,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.white,

                              borderRadius:
                              BorderRadius.circular(25),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black
                                      .withOpacity(0.06),

                                  blurRadius: 15,

                                  offset:
                                  const Offset(0, 6),
                                ),
                              ],
                            ),

                            child: Column(
                              children: [

                                // ==================================================
                                // CENTER IMAGE - SMALLER
                                // ==================================================

                                Expanded(
                                  child: Image.asset(
                                    ImageAssets.splashLogo,

                                    width: double.infinity,

                                    fit: BoxFit.contain,
                                  ),
                                ),

                                const SizedBox(height: 2),

                                // ==================================================
                                // OFFICE MANAGEMENT
                                // ==================================================

                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.center,

                                  children: [

                                    const Text(
                                      "✦",
                                      style: TextStyle(
                                        color:
                                        Color(0xFF1976D2),
                                        fontSize: 12,
                                      ),
                                    ),

                                    const SizedBox(width: 5),

                                    const Text(
                                      "Office Management",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight:
                                        FontWeight.w800,
                                        color:
                                        Color(0xFF0D47A1),
                                      ),
                                    ),

                                    const SizedBox(width: 5),

                                    const Text(
                                      "✦",
                                      style: TextStyle(
                                        color:
                                        Color(0xFF1976D2),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),

                                const Text(
                                  "Smart Solutions for Smarter Business",
                                  style: TextStyle(
                                    fontSize: 9,
                                    color: Color(0xFF555555),
                                    fontWeight:
                                    FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 7),

                        // ==================================================
                        // FEATURES
                        // ==================================================

                        Expanded(
                          flex: 2,

                          child: Container(
                            width: double.infinity,

                            padding:
                            const EdgeInsets.symmetric(
                              vertical: 6,
                              horizontal: 4,
                            ),

                            decoration: BoxDecoration(
                              color:
                              const Color(0xFFF8F9FD),

                              borderRadius:
                              BorderRadius.circular(18),

                              border: Border.all(
                                color:
                                const Color(0xFFE1E6F0),
                              ),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black
                                      .withOpacity(0.04),

                                  blurRadius: 10,

                                  offset:
                                  const Offset(0, 4),
                                ),
                              ],
                            ),

                            child: Row(
                              children: [

                                Expanded(
                                  child: _buildFeatureItem(
                                    icon: Icons
                                        .verified_user_rounded,
                                    title: "Reliable",
                                    subtitle:
                                    "Trusted by\nBusinesses",
                                  ),
                                ),

                                _buildVerticalDivider(),

                                Expanded(
                                  child: _buildFeatureItem(
                                    icon: Icons
                                        .rocket_launch_rounded,
                                    title: "Innovative",
                                    subtitle:
                                    "Cutting-edge\nTechnology",
                                  ),
                                ),

                                _buildVerticalDivider(),

                                Expanded(
                                  child: _buildFeatureItem(
                                    icon: Icons.groups_rounded,
                                    title: "Professional",
                                    subtitle:
                                    "Experienced\nTeam",
                                  ),
                                ),

                                _buildVerticalDivider(),

                                Expanded(
                                  child: _buildFeatureItem(
                                    icon: Icons
                                        .headset_mic_rounded,
                                    title: "24/7 Support",
                                    subtitle:
                                    "We are always\nhere for you",
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 7),

                        // ==================================================
                        // CONTACT CARD
                        // ==================================================

                        Expanded(
                          flex: 2,

                          child: Container(
                            width: double.infinity,

                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 7,
                            ),

                            decoration: BoxDecoration(
                              gradient:
                              const LinearGradient(
                                colors: [
                                  Color(0xFF064BC3),
                                  Color(0xFF0D47A1),
                                ],

                                begin:
                                Alignment.topCenter,

                                end:
                                Alignment.bottomCenter,
                              ),

                              borderRadius:
                              BorderRadius.circular(20),

                              boxShadow: [
                                BoxShadow(
                                  color:
                                  const Color(0xFF0D47A1)
                                      .withOpacity(0.25),

                                  blurRadius: 12,

                                  offset:
                                  const Offset(0, 5),
                                ),
                              ],
                            ),

                            child: Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,

                              children: [

                                // ==================================================
                                // PHONE + WEBSITE
                                // ==================================================

                                Expanded(
                                  child: Row(
                                    children: [

                                      // PHONE
                                      Expanded(
                                        child: Row(
                                          children: [

                                            Container(
                                              height: 35,
                                              width: 35,

                                              decoration:
                                              const BoxDecoration(
                                                color:
                                                Colors.white,
                                                shape:
                                                BoxShape.circle,
                                              ),

                                              child: const Icon(
                                                Icons
                                                    .phone_in_talk_rounded,
                                                color:
                                                Color(0xFF0D47A1),
                                                size: 19,
                                              ),
                                            ),

                                            const SizedBox(
                                              width: 7,
                                            ),

                                            const Expanded(
                                              child: Column(
                                                mainAxisAlignment:
                                                MainAxisAlignment
                                                    .center,

                                                crossAxisAlignment:
                                                CrossAxisAlignment
                                                    .start,

                                                children: [

                                                  Text(
                                                    "Call Us",
                                                    style:
                                                    TextStyle(
                                                      color: Colors
                                                          .white70,
                                                      fontSize: 8,
                                                    ),
                                                  ),

                                                  Text(
                                                    "+91 87420 57751",
                                                    maxLines: 1,
                                                    overflow:
                                                    TextOverflow
                                                        .ellipsis,

                                                    style:
                                                    TextStyle(
                                                      color:
                                                      Colors.white,
                                                      fontSize: 10,
                                                      fontWeight:
                                                      FontWeight
                                                          .bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      Container(
                                        height: 35,
                                        width: 1,
                                        color: Colors.white38,
                                      ),

                                      const SizedBox(width: 7),

                                      // WEBSITE
                                      Expanded(
                                        child: Row(
                                          children: [

                                            Container(
                                              height: 35,
                                              width: 35,

                                              decoration:
                                              const BoxDecoration(
                                                color:
                                                Colors.white,
                                                shape:
                                                BoxShape.circle,
                                              ),

                                              child: const Icon(
                                                Icons
                                                    .language_rounded,
                                                color:
                                                Color(0xFF0D47A1),
                                                size: 19,
                                              ),
                                            ),

                                            const SizedBox(
                                              width: 7,
                                            ),

                                            const Expanded(
                                              child: Column(
                                                mainAxisAlignment:
                                                MainAxisAlignment
                                                    .center,

                                                crossAxisAlignment:
                                                CrossAxisAlignment
                                                    .start,

                                                children: [

                                                  Text(
                                                    "Visit Our Website",
                                                    style:
                                                    TextStyle(
                                                      color: Colors
                                                          .white70,
                                                      fontSize: 8,
                                                    ),
                                                  ),

                                                  Text(
                                                    "www.lifeinfotech.com",
                                                    maxLines: 1,
                                                    overflow:
                                                    TextOverflow
                                                        .ellipsis,

                                                    style:
                                                    TextStyle(
                                                      color:
                                                      Colors.white,
                                                      fontSize: 9,
                                                      fontWeight:
                                                      FontWeight
                                                          .bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 5),

                                // ==================================================
                                // ADDRESS
                                // ==================================================

                                Container(
                                  width: double.infinity,

                                  padding:
                                  const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 5,
                                  ),

                                  decoration: BoxDecoration(
                                    color: Colors.black
                                        .withOpacity(0.15),

                                    borderRadius:
                                    BorderRadius.circular(15),
                                  ),

                                  child: Row(
                                    children: [

                                      const Icon(
                                        Icons
                                            .location_on_rounded,
                                        color: Colors.white,
                                        size: 17,
                                      ),

                                      const SizedBox(width: 6),

                                      const Expanded(
                                        child: Text(
                                          "Life Infotech IT Solution\n"
                                              "Gomti Nagar, Lucknow, Uttar Pradesh, India",

                                          maxLines: 2,

                                          overflow:
                                          TextOverflow.ellipsis,

                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 8,
                                            height: 1.25,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 5),

                        // ==================================================
                        // LOADING
                        // ==================================================

                        const SizedBox(
                          height: 18,
                          width: 18,

                          child:
                          CircularProgressIndicator(
                            strokeWidth: 2,

                            valueColor:
                            AlwaysStoppedAnimation<Color>(
                              Color(0xFF0D47A1),
                            ),
                          ),
                        ),

                        const SizedBox(height: 3),

                        const Text(
                          "Loading...",
                          style: TextStyle(
                            fontSize: 9,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================================================================
  // FEATURE ITEM
  // ================================================================

  Widget _buildFeatureItem({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        Container(
          height: 32,
          width: 32,

          decoration: BoxDecoration(
            color: const Color(0xFFEAF2FF),
            borderRadius: BorderRadius.circular(10),
          ),

          child: Icon(
            icon,
            color: const Color(0xFF0754C8),
            size: 18,
          ),
        ),

        const SizedBox(height: 3),

        Text(
          title,
          textAlign: TextAlign.center,

          maxLines: 1,
          overflow: TextOverflow.ellipsis,

          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w800,
            color: Color(0xFF14235C),
          ),
        ),

        const SizedBox(height: 1),

        Text(
          subtitle,
          textAlign: TextAlign.center,

          maxLines: 2,

          style: const TextStyle(
            fontSize: 7,
            height: 1.15,
            color: Color(0xFF555555),
          ),
        ),
      ],
    );
  }

  // ================================================================
  // VERTICAL DIVIDER
  // ================================================================

  Widget _buildVerticalDivider() {
    return Container(
      height: 50,
      width: 1,
      color: const Color(0xFFDDE2EC),
    );
  }
}