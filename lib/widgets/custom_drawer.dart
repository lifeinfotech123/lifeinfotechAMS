import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lifeinfotech_ams/feaure/auth/logics/auth_bloc.dart';
import 'package:lifeinfotech_ams/feaure/auth/logics/auth_state.dart';
import 'package:lifeinfotech_ams/feaure/birthday/presentation/screen/birthday_screen.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/screens/attendace_detail_screen.dart';
import 'package:lifeinfotech_ams/feaure/salary/presentation/screens/salary_screen.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/presentation/screens/telecaller_leads_screen.dart';
import 'package:lifeinfotech_ams/resources/ImageAssets/ImageAssets.dart';
import 'package:url_launcher/url_launcher.dart';

import '../feaure/home/presentation/screens/awards_screen.dart';
import '../feaure/home/presentation/screens/social_media_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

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

  Future<void> _launchAboutUs() async {
    final Uri url = Uri.parse('https://lifeinfotech.in/about-our-company/');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            BlocBuilder<AuthBloc, AuthState>(
              builder: (context, state) {
                String userName = 'Guest User';
                String userEmail = 'Not available';
                String? profileImageUrl;

                if (state is AuthProfileSuccess) {
                  final user = state.profileResponse.data;
                  userName = user?.name ?? 'Guest User';
                  userEmail = user?.email ?? 'Not available';
                  profileImageUrl = user?.profilePicture;
                }

                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Color(0xFF0D47A1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Image.asset(
                              ImageAssets.applogo,
                              height: 40,
                              width: 40,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(Icons.business, size: 40, color: Colors.blue),
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              "Life Infotech\nIT Solutions",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      const SizedBox(height: 12),
                      Text(
                        userName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        userEmail,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 10),

            /// MENU ITEMS
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  DrawerItem(
                    icon: Icons.person_outline,
                    title: "Profile",
                    onTap: () {
                      Navigator.pop(context);
                      // Navigate to profile screen
                    },
                  ),
                  DrawerItem(
                    icon: Icons.list_alt,
                    title: "All Leads",
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(() => const TelecallerLeadsScreen());
                    },
                  ),
                  DrawerItem(
                    icon: Icons.today_outlined,
                    title: "Today's Leads",
                    onTap: () {
                      Navigator.pop(context);
                      // Navigate to today's leads
                    },
                  ),
                  DrawerItem(
                    icon: Icons.event_note,
                    title: "Leaves",
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(() => const AttendanceDetailScreen());
                    },
                  ),
                  DrawerItem(
                    icon: Icons.payments_outlined,
                    title: "Salary",
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(() => const SalaryScreen());
                    },

                  ),
                  DrawerItem(
                    icon: Icons.cake_rounded,
                    title: "Birthday",
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(() => const BirthdayScreen());
                    },
                  ),

                  DrawerItem(
                    icon: Icons.share_rounded,
                    title: "Social Media",
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(() => const SocialMediaScreen());
                    },
                  ),
                  ListTile(
                    leading: Icon(Icons.article),
                    title: Text("Awards"),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => AwardsScreen()),
                      );
                    },
                  ),
                  DrawerItem(
                    icon: Icons.description_outlined,
                    title: "Documents",
                    onTap: () {
                      Navigator.pop(context);
                      // Navigate to documents screen
                    },
                  ),
                  DrawerItem(
                    icon: Icons.info_outline,
                    title: "About the company",
                    onTap: () {
                      Navigator.pop(context);
                      _launchAboutUs();
                    },
                  ),
                ],
              ),
            ),

            const Divider(),

            /// FOOTER
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                      children: [
                        const TextSpan(
                          text: 'Life Infotech IT Solutions\n| Website: ',
                        ),
                        TextSpan(
                          text: 'https://lifeinfotech.in',
                          style: const TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = _launchWebsite,
                        ),
                        const TextSpan(
                          text: ' | Contact Us: ',
                        ),
                        TextSpan(
                          text: '+91 79050 79440',
                          style: const TextStyle(
                            color: Colors.green,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = _callPhone,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  DrawerItem(
                    icon: Icons.logout,
                    title: "Logout",
                    color: Colors.redAccent,
                    onTap: () {
                      // Handle logout
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? color;

  const DrawerItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: color ?? Colors.black87, size: 22),
      title: Text(
        title,
        style: TextStyle(
          color: color ?? Colors.black87,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
      dense: true,
      visualDensity: VisualDensity.compact,
    );
  }
}
