import 'dart:math';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeinfotech_ams/feaure/bottom_navigation_bar/presentation/widgets/custom_nav_widget.dart';
import 'package:lifeinfotech_ams/resources/ImageAssets/ImageAssets.dart';
import 'package:lifeinfotech_ams/widgets/custom_text_field.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../logics/auth_bloc.dart';
import '../../logics/auth_event.dart';
import '../../logics/auth_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _rememberMe = false;

  late AnimationController _bgController;
  late AnimationController _contentController;

  @override
  void initState() {
    super.initState();
    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 25),
    )..repeat();

    _contentController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _contentController.forward();
  }

  @override
  void dispose() {
    _bgController.dispose();
    _contentController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus(); // close keyboard
      context.read<AuthBloc>().add(
            LoginEvent(
              _emailController.text.trim(),
              _passwordController.text.trim(),
            ),
          );
    }
  }

  Future<void> _launchWebsite() async {
    final Uri url = Uri.parse('https://lifeinfotech.in/');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _callPhone() async {
    final Uri phone = Uri.parse('tel:+917905079440');
    if (await canLaunchUrl(phone)) {
      await launchUrl(phone);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLoginSuccess) {
          Get.snackbar(
            'Success',
            'Successfully logged in!',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
          Get.offAll(() => BottomNavScreen());
        } else if (state is AuthFailure) {
          Get.snackbar(
            'Error',
            state.error,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
          );
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFF),
        body: Stack(
          children: [
            // Advanced Background Animation
            AnimatedBuilder(
              animation: _bgController,
              builder: (context, child) {
                return CustomPaint(
                  size: Size.infinite,
                  painter: BackgroundPainter(progress: _bgController.value),
                );
              },
            ),

            SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 50),

                      // Top Section with Animated Fade-in
                      FadeTransition(
                        opacity: _contentController,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, -0.2),
                            end: Offset.zero,
                          ).animate(CurvedAnimation(
                            parent: _contentController,
                            curve: const Interval(0, 0.6, curve: Curves.easeOutCubic),
                          )),
                          child: Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.blue.withOpacity(0.1),
                                      blurRadius: 20,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: Image.asset(
                                  ImageAssets.applogo,
                                  height: 90,
                                ),
                              ),
                              const SizedBox(height: 20),
                              RichText(
                                textAlign: TextAlign.center,
                                text: const TextSpan(
                                  style: TextStyle(
                                    fontSize: 34,
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFF1A237E),
                                    letterSpacing: -0.5,
                                  ),
                                  children: [
                                    TextSpan(text: 'Life Infotech '),
                                    TextSpan(
                                      text: 'Crm',
                                      style: TextStyle(color: Color(0xFF1565C0)),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                width: 40,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1565C0),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Login to your account',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),

                      // Main Login Card
                      FadeTransition(
                        opacity: _contentController,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0, 0.1),
                            end: Offset.zero,
                          ).animate(CurvedAnimation(
                            parent: _contentController,
                            curve: const Interval(0.4, 1.0, curve: Curves.easeOutCubic),
                          )),
                          child: Container(
                            padding: const EdgeInsets.all(32),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.92),
                              borderRadius: BorderRadius.circular(35),
                              border: Border.all(
                                color: Colors.blue.withOpacity(0.5),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF1A237E).withOpacity(0.08),
                                  blurRadius: 30,
                                  offset: const Offset(0, 15),
                                ),
                                BoxShadow(
                                  color: Colors.blue.withOpacity(0.03),
                                  blurRadius: 15,
                                  offset: const Offset(0, -5),
                                ),
                              ],
                            ),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [


                                  /// Username
                                  NewCustomTextField(
                                    hint: 'Email or Username',
                                    controller: _emailController,
                                    icon: Icons.alternate_email_rounded,
                                    keyboardType: TextInputType.emailAddress,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Username/Email is required';
                                      }
                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 20),

                                  /// Password
                                  NewCustomTextField(
                                    hint: 'Password',
                                    controller: _passwordController,
                                    icon: Icons.lock_open_rounded,
                                    obscureText: true,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Password is required';
                                      }
                                      if (value.length < 6) {
                                        return 'Minimum 6 characters';
                                      }
                                      return null;
                                    },
                                  ),

                                  const SizedBox(height: 12),

                                  // Remember Me & Forgot Password
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          SizedBox(
                                            height: 24,
                                            width: 24,
                                            child: Checkbox(
                                              value: _rememberMe,
                                              activeColor: const Color(0xFF1565C0),
                                              onChanged: (value) {
                                                setState(() {
                                                  _rememberMe = value!;
                                                });
                                              },
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(6),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            'Remember me',
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: Colors.grey.shade600,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                      TextButton(
                                        onPressed: () {},
                                        style: TextButton.styleFrom(
                                          padding: EdgeInsets.zero,
                                          minimumSize: const Size(0, 0),
                                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        child: const Text(
                                          'Forgot Password?',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Color(0xFF1565C0),
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 30),

                                  /// Login Button
                                  BlocBuilder<AuthBloc, AuthState>(
                                    builder: (context, state) {
                                      if (state is AuthLoading) {
                                        return const Center(
                                          child: CircularProgressIndicator(),
                                        );
                                      }
                                      return Container(
                                        width: double.infinity,
                                        height: 58,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(18),
                                          boxShadow: [
                                            BoxShadow(
                                              color: const Color(0xFF1565C0).withOpacity(0.3),
                                              blurRadius: 15,
                                              offset: const Offset(0, 8),
                                            ),
                                          ],
                                        ),
                                        child: ElevatedButton(
                                          onPressed: _login,
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.transparent,
                                            shadowColor: Colors.transparent,
                                            padding: EdgeInsets.zero,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(18),
                                            ),
                                          ),
                                          child: Ink(
                                            decoration: BoxDecoration(
                                              gradient: const LinearGradient(
                                                colors: [
                                                  Color(0xFF2196F3),
                                                  Color(0xFF0D47A1),
                                                ],
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                              ),
                                              borderRadius: BorderRadius.circular(18),
                                            ),
                                            child: Container(
                                              alignment: Alignment.center,
                                              child: const Text(
                                                'LOGIN',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w800,
                                                  color: Colors.white,
                                                  letterSpacing: 1.2,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  
                                  const SizedBox(height: 24),


                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),

                      // Footer
                      FadeTransition(
                        opacity: _contentController,
                        child: Column(
                          children: [
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey.shade500,
                                  height: 1.5,
                                ),
                                children: [
                                  const TextSpan(text: 'Life Infotech IT Solutions\n'),
                                  const TextSpan(text: 'Website: '),
                                  TextSpan(
                                    text: 'https://lifeinfotech.in',
                                    style: const TextStyle(
                                      color: Colors.blue,
                                      fontWeight: FontWeight.bold,
                                      decoration: TextDecoration.underline,
                                    ),
                                    recognizer: TapGestureRecognizer()..onTap = _launchWebsite,
                                  ),
                                  const TextSpan(text: ' | Contact: '),
                                  TextSpan(
                                    text: '+91 79050 79440',
                                    style: const TextStyle(
                                      color: Color(0xFF2E7D32),
                                      fontWeight: FontWeight.bold,
                                    ),
                                    recognizer: TapGestureRecognizer()..onTap = _callPhone,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 30),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BackgroundPainter extends CustomPainter {
  final double progress;
  BackgroundPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    
    // Smooth Radial Background Gradient
    final Rect rect = Rect.fromLTWH(0, 0, size.width, size.height);
    const gradient = RadialGradient(
      center: Alignment(-0.6, -0.7),
      radius: 1.5,
      colors: [
        Color(0xFFFFFFFF),
        Color(0xFFF2F6FF),
        Color(0xFFE8EFFF),
      ],
    );
    paint.shader = gradient.createShader(rect);
    canvas.drawRect(rect, paint);
    paint.shader = null;

    // Organic Floating Shape 1 (Top Right)
    final path1 = Path();
    double drift1 = sin(progress * 2 * pi) * 30;
    paint.color = const Color(0xFF2196F3).withOpacity(0.06);
    path1.moveTo(size.width, 0);
    path1.lineTo(size.width * 0.3, 0);
    path1.quadraticBezierTo(
      size.width * 0.5 + drift1, 
      size.height * 0.25, 
      size.width, 
      size.height * 0.4 + drift1
    );
    path1.close();
    canvas.drawPath(path1, paint);

    // Organic Floating Shape 2 (Bottom Left)
    final path2 = Path();
    double drift2 = cos(progress * 2 * pi) * 40;
    paint.color = const Color(0xFF1A237E).withOpacity(0.04);
    path2.moveTo(0, size.height);
    path2.lineTo(0, size.height * 0.55);
    path2.quadraticBezierTo(
      size.width * 0.45 + drift2, 
      size.height * 0.75, 
      size.width * 0.1, 
      size.height
    );
    path2.close();
    canvas.drawPath(path2, paint);

    // Subtle Glass Orbs
    final orbPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFF1565C0).withOpacity(0.02);
      
    canvas.drawCircle(
      Offset(size.width * 0.15 + (sin(progress * pi) * 20), 
             size.height * 0.2 + (cos(progress * pi) * 15)),
      size.width * 0.12,
      orbPaint,
    );

    canvas.drawCircle(
      Offset(size.width * 0.85 + (cos(progress * pi) * 25), 
             size.height * 0.85 + (sin(progress * pi) * 20)),
      size.width * 0.18,
      orbPaint,
    );

    // Elegant Moving Mesh Lines
    final meshPaint = Paint()
      ..color = const Color(0xFF3949AB).withOpacity(0.04)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    double spacing = 50;
    double meshOffset = progress * spacing;
    
    for (double i = -spacing * 2; i < size.width + spacing * 2; i += spacing) {
      canvas.drawLine(
        Offset(i + meshOffset, 0),
        Offset(i + meshOffset - 150, size.height),
        meshPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
