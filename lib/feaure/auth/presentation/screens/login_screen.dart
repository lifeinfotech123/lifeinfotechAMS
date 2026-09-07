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

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController =
  TextEditingController();

  final TextEditingController _passwordController =
  TextEditingController();

  bool obscurePassword = true;
  bool _rememberMe = false;

  // =========================================================
  // DISPOSE
  // =========================================================

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // =========================================================
  // LOGIN
  // =========================================================

  void _login() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();

      context.read<AuthBloc>().add(
        LoginEvent(
          _emailController.text.trim(),
          _passwordController.text.trim(),
        ),
      );
    }
  }

  // =========================================================
  // OPEN URL
  // =========================================================

  Future<void> _openUrl(String url) async {
    final Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  // =========================================================
  // CALL
  // =========================================================

  Future<void> _callNumber() async {
    final Uri uri = Uri.parse("tel:8742057751");

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  // =========================================================
  // WHATSAPP
  // =========================================================

  Future<void> _openWhatsApp() async {
    final Uri uri = Uri.parse(
      "https://wa.me/918742057751",
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  // =========================================================
  // CUSTOM TEXT FIELD
  // =========================================================

  Widget customTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData prefixIcon,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword ? obscurePassword : false,
      keyboardType: keyboardType,

      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: Color(0xFF222222),
      ),

      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return isPassword
              ? 'Password is required'
              : 'Username/Email is required';
        }

        if (isPassword && value.length < 6) {
          return 'Minimum 6 characters';
        }

        return null;
      },

      decoration: InputDecoration(
        hintText: hintText,

        hintStyle: const TextStyle(
          color: Color(0xFF9E9E9E),
          fontSize: 14,
        ),

        prefixIcon: Icon(
          prefixIcon,
          color: const Color(0xFF1565C0),
          size: 22,
        ),

        suffixIcon: isPassword
            ? IconButton(
          onPressed: () {
            setState(() {
              obscurePassword = !obscurePassword;
            });
          },
          icon: Icon(
            obscurePassword
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: Colors.grey,
            size: 21,
          ),
        )
            : null,

        filled: true,
        fillColor: Colors.white,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 17,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFFE0E0E0),
            width: 1.2,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFF1565C0),
            width: 1.8,
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Colors.redAccent,
            width: 1.2,
          ),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Colors.redAccent,
            width: 1.8,
          ),
        ),
      ),
    );
  }

  // =========================================================
  // SECTION TITLE
  // =========================================================

  Widget _sectionTitle(
      String title,
      String subtitle,
      IconData icon,
      ) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 20,
        right: 20,
        bottom: 14,
      ),
      child: Row(
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFE3F2FD),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF1565C0),
              size: 23,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF222222),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: Color(0xFF888888),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // SERVICE BOX
  // =========================================================

  Widget _serviceBox({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(15),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),

          border: Border.all(
            color: const Color(0xFFE1EAF5),
            width: 1.1,
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.045),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [
            Container(
              height: 48,
              width: 48,

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF2196F3),
                    Color(0xFF1565C0),
                  ],
                ),
                borderRadius:
                BorderRadius.circular(15),
              ),

              child: Icon(
                icon,
                color: Colors.white,
                size: 25,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: Color(0xFF222222),
              ),
            ),

            const SizedBox(height: 4),

            Text(
              subtitle,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10.5,
                color: Color(0xFF888888),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // MODULE CHIP
  // =========================================================

  Widget _moduleChip(
      IconData icon,
      String title,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFFF3F7FC),
        borderRadius: BorderRadius.circular(30),

        border: Border.all(
          color: const Color(0xFFDCE8F5),
        ),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 17,
            color: const Color(0xFF1565C0),
          ),

          const SizedBox(width: 6),

          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Color(0xFF455A64),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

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
        }

        if (state is AuthFailure) {
          Get.snackbar(
            'Login Failed',
            state.error,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
          );
        }
      },

      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFF),

        body: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),

            child: Column(
              children: [

                // =====================================================
                // TOP BLUE HEADER
                // =====================================================

                Container(
                  width: double.infinity,
                  height: size.height * 0.32,

                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF2196F3),
                        Color(0xFF1565C0),
                        Color(0xFF0D47A1),
                      ],
                    ),

                    borderRadius: BorderRadius.only(
                      bottomLeft:
                      Radius.circular(40),
                      bottomRight:
                      Radius.circular(40),
                    ),
                  ),

                  child: Stack(
                    children: [

                      // TOP CIRCLE
                      Positioned(
                        top: -60,
                        right: -45,

                        child: Container(
                          height: 180,
                          width: 180,

                          decoration:
                          BoxDecoration(
                            shape:
                            BoxShape.circle,
                            color: Colors.white
                                .withOpacity(.08),
                          ),
                        ),
                      ),

                      // BOTTOM CIRCLE
                      Positioned(
                        bottom: -80,
                        left: -60,

                        child: Container(
                          height: 190,
                          width: 190,

                          decoration:
                          BoxDecoration(
                            shape:
                            BoxShape.circle,
                            color: Colors.white
                                .withOpacity(.07),
                          ),
                        ),
                      ),

                      // LOGO + TITLE
                      Center(
                        child: Column(
                          mainAxisAlignment:
                          MainAxisAlignment
                              .center,

                          children: [

                            Container(
                              height: 78,
                              width: 78,

                              decoration:
                              BoxDecoration(
                                color: Colors.white,
                                shape:
                                BoxShape.circle,

                                boxShadow: [
                                  BoxShadow(
                                    color: Colors
                                        .black
                                        .withOpacity(
                                        .15),
                                    blurRadius: 20,
                                    offset:
                                    const Offset(
                                      0,
                                      8,
                                    ),
                                  ),
                                ],
                              ),

                              child: Padding(
                                padding:
                                const EdgeInsets
                                    .all(13),

                                child: Image.asset(
                                  ImageAssets.applogo,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),

                            const SizedBox(
                              height: 12,
                            ),

                            const Text(
                              "Life Infotech",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 29,
                                fontWeight:
                                FontWeight.w800,
                              ),
                            ),

                            const SizedBox(
                              height: 3,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // =====================================================
                // LOGIN CARD
                // =====================================================

                Transform.translate(
                  offset: const Offset(0, -22),

                  child: Container(
                    margin:
                    const EdgeInsets.symmetric(
                      horizontal: 18,
                    ),

                    padding:
                    const EdgeInsets.all(22),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius:
                      BorderRadius.circular(22),

                      border: Border.all(
                        color:
                        const Color(0xFFD5E5F8),
                        width: 1.2,
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(.08),
                          blurRadius: 25,
                          offset:
                          const Offset(0, 10),
                        ),
                      ],
                    ),

                    child: Form(
                      key: _formKey,

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          const Text(
                            "Welcome Back! 👋",
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight:
                              FontWeight.w800,
                              color:
                              Color(0xFF222222),
                            ),
                          ),

                          const SizedBox(
                            height: 6,
                          ),

                          const Text(
                            "Login to continue to your account",
                            style: TextStyle(
                              fontSize: 13.5,
                              color:
                              Color(0xFF777777),
                            ),
                          ),

                          const SizedBox(
                            height: 25,
                          ),

                          const Text(
                            "Email or Username",
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight:
                              FontWeight.w700,
                              color:
                              Color(0xFF333333),
                            ),
                          ),

                          const SizedBox(
                            height: 8,
                          ),

                          customTextField(
                            controller:
                            _emailController,
                            hintText:
                            "Enter your email or username",
                            prefixIcon:
                            Icons.person_outline_rounded,
                          ),

                          const SizedBox(
                            height: 18,
                          ),

                          const Text(
                            "Password",
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight:
                              FontWeight.w700,
                              color:
                              Color(0xFF333333),
                            ),
                          ),

                          const SizedBox(
                            height: 8,
                          ),

                          customTextField(
                            controller:
                            _passwordController,
                            hintText:
                            "Enter your password",
                            prefixIcon:
                            Icons.lock_outline_rounded,
                            isPassword: true,
                          ),

                          const SizedBox(
                            height: 10,
                          ),

                          // REMEMBER + FORGOT
                          Row(
                            mainAxisAlignment:
                            MainAxisAlignment
                                .spaceBetween,

                            children: [

                              Row(
                                children: [

                                  SizedBox(
                                    height: 24,
                                    width: 24,

                                    child:
                                    Checkbox(
                                      value:
                                      _rememberMe,

                                      activeColor:
                                      const Color(
                                          0xFF1565C0),

                                      onChanged:
                                          (value) {
                                        setState(() {
                                          _rememberMe =
                                              value ??
                                                  false;
                                        });
                                      },

                                      shape:
                                      RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius
                                            .circular(
                                            6),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(
                                    width: 8,
                                  ),

                                  const Text(
                                    "Remember me",
                                    style: TextStyle(
                                      fontSize: 13,
                                      color:
                                      Color(0xFF777777),
                                      fontWeight:
                                      FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),

                              TextButton(
                                onPressed: () {
                                  Get.snackbar(
                                    "Forgot Password",
                                    "Forgot password feature coming soon",
                                  );
                                },

                                style:
                                TextButton.styleFrom(
                                  padding:
                                  EdgeInsets.zero,
                                  minimumSize:
                                  const Size(
                                      0, 0),
                                  tapTargetSize:
                                  MaterialTapTargetSize
                                      .shrinkWrap,
                                ),

                                child: const Text(
                                  "Forgot Password?",
                                  style: TextStyle(
                                    color:
                                    Color(0xFF1565C0),
                                    fontSize: 13,
                                    fontWeight:
                                    FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(
                            height: 22,
                          ),

                          // LOGIN BUTTON
                          BlocBuilder<AuthBloc,
                              AuthState>(
                            builder:
                                (context, state) {

                              if (state
                              is AuthLoading) {
                                return Container(
                                  width:
                                  double.infinity,
                                  height: 55,

                                  decoration:
                                  BoxDecoration(
                                    color:
                                    const Color(
                                        0xFF1565C0),
                                    borderRadius:
                                    BorderRadius
                                        .circular(
                                        14),
                                  ),

                                  child:
                                  const Center(
                                    child:
                                    CircularProgressIndicator(
                                      color:
                                      Colors.white,
                                      strokeWidth: 2.5,
                                    ),
                                  ),
                                );
                              }

                              return SizedBox(
                                width:
                                double.infinity,
                                height: 55,

                                child:
                                ElevatedButton(
                                  onPressed: _login,

                                  style:
                                  ElevatedButton
                                      .styleFrom(
                                    backgroundColor:
                                    const Color(
                                        0xFF1565C0),
                                    foregroundColor:
                                    Colors.white,
                                    elevation: 5,
                                    shadowColor:
                                    const Color(
                                        0x551565C0),
                                    shape:
                                    RoundedRectangleBorder(
                                      borderRadius:
                                      BorderRadius
                                          .circular(
                                          14),
                                    ),
                                  ),

                                  child: const Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment
                                        .center,
                                    children: [

                                      Text(
                                        "LOGIN",
                                        style:
                                        TextStyle(
                                          fontSize: 16,
                                          fontWeight:
                                          FontWeight
                                              .w800,
                                          letterSpacing:
                                          1,
                                        ),
                                      ),

                                      SizedBox(
                                        width: 10,
                                      ),

                                      Icon(
                                        Icons
                                            .arrow_forward_rounded,
                                        size: 21,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),

                          const SizedBox(
                            height: 22,
                          ),

                          // SECURITY
                          Container(
                            width: double.infinity,
                            padding:
                            const EdgeInsets.all(
                                14),

                            decoration:
                            BoxDecoration(
                              color:
                              const Color(
                                  0xFFF4F8FD),

                              borderRadius:
                              BorderRadius
                                  .circular(14),

                              border: Border.all(
                                color:
                                const Color(
                                    0xFFE0EAF5),
                              ),
                            ),

                            child: const Row(
                              children: [

                                Icon(
                                  Icons
                                      .verified_user_outlined,
                                  color:
                                  Color(0xFF1565C0),
                                ),

                                SizedBox(
                                  width: 10,
                                ),

                                Expanded(
                                  child: Text(
                                    "Your login information is securely protected.",
                                    style:
                                    TextStyle(
                                      fontSize: 11.5,
                                      color:
                                      Color(0xFF777777),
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

