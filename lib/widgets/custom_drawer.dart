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
import '../feaure/home/presentation/screens/documents_offerletter_all_screen.dart';
import '../feaure/home/presentation/screens/lead_and_projec_tabar_screen.dart';
import '../feaure/home/presentation/screens/social_media_screen.dart';


class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  // ==========================================================================
  // COLORS
  // ==========================================================================

  static const Color primaryColor = Color(0xFF4F46E5);
  static const Color secondaryColor = Color(0xFF7C3AED);

  static const Color backgroundColor = Color(0xFFF7F8FC);
  static const Color textColor = Color(0xFF1F2937);
  static const Color subTextColor = Color(0xFF6B7280);

  // ==========================================================================
  // ROLE
  // ==========================================================================

  String _getRoleName(AuthState state) {
    if (state is AuthProfileSuccess) {
      final roles = state.profileResponse.data?.roles;

      if (roles != null && roles.isNotEmpty) {
        return roles.first.name ?? '';
      }
    }

    return '';
  }

  // ==========================================================================
  // WEBSITE
  // ==========================================================================

  Future<void> _launchWebsite() async {
    final Uri url = Uri.parse('https://lifeinfotech.in/');

    if (await canLaunchUrl(url)) {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  // ==========================================================================
  // PHONE
  // ==========================================================================

  Future<void> _callPhone() async {
    final Uri phone = Uri.parse('tel:+917905079440');

    if (await canLaunchUrl(phone)) {
      await launchUrl(phone);
    }
  }

  // ==========================================================================
  // ABOUT US
  // ==========================================================================

  Future<void> _launchAboutUs() async {
    final Uri url = Uri.parse(
      'https://lifeinfotech.in/about-our-company/',
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(
        url,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  // ==========================================================================
  // ANNOUNCEMENT
  // ==========================================================================

  void _showAnnouncement(BuildContext context) {
    Navigator.pop(context);

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ---------------------------------------------------------------
              // ICON
              // ---------------------------------------------------------------

              Container(
                height: 65,
                width: 65,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      primaryColor,
                      secondaryColor,
                    ],
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.campaign_rounded,
                  color: Colors.white,
                  size: 32,
                ),
              ),

              const SizedBox(height: 18),

              // ---------------------------------------------------------------
              // TITLE
              // ---------------------------------------------------------------

              const Text(
                'Announcement',
                style: TextStyle(
                  color: textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(height: 8),

              // ---------------------------------------------------------------
              // DESCRIPTION
              // ---------------------------------------------------------------

              const Text(
                'No new announcement available.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: subTextColor,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 22),

              // ---------------------------------------------------------------
              // CLOSE BUTTON
              // ---------------------------------------------------------------

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      vertical: 13,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Close',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================================================
  // LEADS DROPDOWN
  // ==========================================================================

  Widget _buildLeadsDropdown(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),

        border: Border.all(
          color: const Color(0xFFE0E7FF),
          width: 1,
        ),

        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),

      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),

        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 2,
          ),

          childrenPadding: const EdgeInsets.only(
            left: 12,
            right: 12,
            bottom: 10,
          ),

          // ================================================================
          // LEADS ICON
          // ================================================================

          leading: Container(
            padding: const EdgeInsets.all(9),

            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFEEF2FF),
                  Color(0xFFEDE9FE),
                ],
              ),
              borderRadius: BorderRadius.circular(11),
            ),

            child: const Icon(
              Icons.leaderboard_rounded,
              color: Color(0xFF4F46E5),
              size: 22,
            ),
          ),

          // ================================================================
          // TITLE
          // ================================================================

          title: const Text(
            'Leads',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),

          subtitle: const Text(
            'Monthly & Yearly Leads',
            style: TextStyle(
              fontSize: 11,
              color: Color(0xFF94A3B8),
            ),
          ),

          iconColor: primaryColor,

          collapsedIconColor: const Color(0xFF64748B),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          backgroundColor: const Color(0xFFF8FAFC),

          collapsedBackgroundColor: Colors.white,

          // ================================================================
          // CHILDREN
          // ================================================================

          children: [
            // ==============================================================
            // MONTHLY LEADS
            // ==============================================================

            _leadMenuItem(
              title: 'Lead Monthly',
              subtitle: 'View monthly leads',
              icon: Icons.calendar_month_rounded,
              iconColor: const Color(0xFF2563EB),
              iconBackground: const Color(0xFFDBEAFE),
              borderColor: const Color(0xFFBFDBFE),

              onTap: () {
                Navigator.pop(context);

                Get.to(
                      () => const LeadAndProjecTabarScreen(),
                );
              },
            ),

            // ==============================================================
            // YEARLY LEADS
            // ==============================================================

            _leadMenuItem(
              title: 'Lead Year',
              subtitle: 'View yearly leads',
              icon: Icons.calendar_today_rounded,
              iconColor: const Color(0xFF4F46E5),
              iconBackground: const Color(0xFFE0E7FF),
              borderColor: const Color(0xFFC7D2FE),

              onTap: () {
                Navigator.pop(context);

                Get.to(
                      () => const LeadAndProjecTabarScreen(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================================
  // LEAD ITEM
  // ==========================================================================

  Widget _leadMenuItem({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required Color iconBackground,
    required Color borderColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(13),
      onTap: onTap,

      child: Container(
        margin: const EdgeInsets.only(bottom: 8),

        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 12,
        ),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(13),

          border: Border.all(
            color: borderColor,
            width: 1,
          ),

          boxShadow: [
            BoxShadow(
              color: iconColor.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),

        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),

              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(9),
              ),

              child: Icon(
                icon,
                color: iconColor,
                size: 20,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF334155),
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: Color(0xFF94A3B8),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================================
  // PROJECTS DROPDOWN
  // ==========================================================================

  Widget _buildProjectsDropdown(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(
          color: const Color(0xFFDDE3FF),
          width: 1,
        ),

        boxShadow: [
          BoxShadow(
            color: primaryColor.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),

      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),

        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 2,
          ),

          childrenPadding: const EdgeInsets.only(
            left: 12,
            right: 12,
            bottom: 10,
          ),

          // ================================================================
          // PROJECT ICON
          // ================================================================

          leading: Container(
            padding: const EdgeInsets.all(9),

            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFEEF2FF),
                  Color(0xFFEDE9FE),
                ],
              ),

              borderRadius: BorderRadius.circular(11),
            ),

            child: const Icon(
              Icons.folder_open_rounded,
              color: Color(0xFF4F46E5),
              size: 22,
            ),
          ),

          // ================================================================
          // TITLE
          // ================================================================

          title: const Text(
            'Projects',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),

          subtitle: const Text(
            'All & Completed Projects',
            style: TextStyle(
              fontSize: 11,
              color: Color(0xFF94A3B8),
            ),
          ),

          iconColor: const Color(0xFF4F46E5),

          collapsedIconColor: const Color(0xFF64748B),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          backgroundColor: const Color(0xFFF8FAFC),

          collapsedBackgroundColor: Colors.white,

          // ================================================================
          // CHILDREN
          // ================================================================

          children: [
            // ==============================================================
            // ALL PROJECT
            // ==============================================================

            _projectMenuItem(
              title: 'All Project',
              subtitle: 'View all projects',
              icon: Icons.folder_open_rounded,
              iconColor: const Color(0xFF2563EB),
              iconBackground: const Color(0xFFDBEAFE),
              borderColor: const Color(0xFFBFDBFE),

              onTap: () {
                Navigator.pop(context);

                Get.to(
                      () => const LeadAndProjecTabarScreen(),
                );
              },
            ),

            // ==============================================================
            // COMPLETED PROJECT
            // ==============================================================

            _projectMenuItem(
              title: 'Completed Project',
              subtitle: 'View completed projects',
              icon: Icons.task_alt_rounded,
              iconColor: const Color(0xFF16A34A),
              iconBackground: const Color(0xFFDCFCE7),
              borderColor: const Color(0xFFBBF7D0),

              onTap: () {
                Navigator.pop(context);

                Get.to(
                      () => const LeadAndProjecTabarScreen(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================================
  // PROJECT ITEM
  // ==========================================================================

  Widget _projectMenuItem({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required Color iconBackground,
    required Color borderColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(13),
      onTap: onTap,

      child: Container(
        margin: const EdgeInsets.only(bottom: 8),

        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 12,
        ),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(13),

          border: Border.all(
            color: borderColor,
            width: 1,
          ),

          boxShadow: [
            BoxShadow(
              color: iconColor.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),

        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),

              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(9),
              ),

              child: Icon(
                icon,
                color: iconColor,
                size: 20,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF334155),
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: Color(0xFF94A3B8),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================================
  // DOCUMENTS DROPDOWN
  // ==========================================================================

  Widget _buildDocumentsDropdown(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),

      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),

        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 2,
          ),

          childrenPadding: const EdgeInsets.only(
            left: 12,
            right: 12,
            bottom: 10,
          ),

          // ================================================================
          // DOCUMENT ICON
          // ================================================================

          leading: Container(
            padding: const EdgeInsets.all(9),

            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(11),
            ),

            child: const Icon(
              Icons.description_outlined,
              color: Color(0xFF2563EB),
              size: 22,
            ),
          ),

          // ================================================================
          // TITLE
          // ================================================================

          title: const Text(
            'Documents',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),

          subtitle: const Text(
            'ID Card, Registration & Offer',
            style: TextStyle(
              fontSize: 11,
              color: Color(0xFF94A3B8),
            ),
          ),

          iconColor: const Color(0xFF2563EB),

          collapsedIconColor: const Color(0xFF64748B),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          backgroundColor: const Color(0xFFF8FAFC),

          collapsedBackgroundColor: Colors.white,

          // ================================================================
          // CHILDREN
          // ================================================================

          children: [
            // ==============================================================
            // ID CARD
            // ==============================================================

            _documentItem(
              title: 'ID Card',
              subtitle: 'View your employee ID card',
              icon: Icons.badge_outlined,
              iconColor: const Color(0xFF2563EB),
              iconBackground: const Color(0xFFDBEAFE),
              borderColor: const Color(0xFFBFDBFE),

              onTap: () {

                Get.to(() => const DocumentsOfferletterAllScreen());
              },
            ),

            // ==============================================================
            // REGISTRATION
            // ==============================================================

            _documentItem(
              title: 'Registration',
              subtitle: 'Registration details',
              icon: Icons.app_registration_outlined,
              iconColor: const Color(0xFF4F46E5),
              iconBackground: const Color(0xFFE0E7FF),
              borderColor: const Color(0xFFC7D2FE),

              onTap: () {
                // Navigator.pop(context);

                Get.to(() => const DocumentsOfferletterAllScreen());
              },
            ),

            // ==============================================================
            // OFFER LETTER
            // ==============================================================

            _documentItem(
              title: 'Offer Letter',
              subtitle: 'View your offer letter',
              icon: Icons.mark_email_read_outlined,
              iconColor: const Color(0xFFDB2777),
              iconBackground: const Color(0xFFFCE7F3),
              borderColor: const Color(0xFFFBCFE8),

              onTap: () {
                // Navigator.pop(context);

                Get.to(() => const DocumentsOfferletterAllScreen());
              },
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================================
  // DOCUMENT ITEM
  // ==========================================================================

  Widget _documentItem({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required Color iconBackground,
    required Color borderColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(13),
      onTap: onTap,

      child: Container(
        margin: const EdgeInsets.only(bottom: 8),

        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 12,
        ),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(13),

          border: Border.all(
            color: borderColor,
            width: 1,
          ),

          boxShadow: [
            BoxShadow(
              color: iconColor.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),

        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),

              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(9),
              ),

              child: Icon(
                icon,
                color: iconColor,
                size: 20,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF334155),
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: Color(0xFF94A3B8),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================================
  // BUILD
  // ==========================================================================

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: backgroundColor,
      elevation: 10,

      child: SafeArea(
        child: Column(
          children: [
            // ==================================================================
            // HEADER
            // ==================================================================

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

                  margin: const EdgeInsets.all(12),

                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        primaryColor,
                        secondaryColor,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),

                    borderRadius: BorderRadius.circular(24),

                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.25),
                        blurRadius: 15,
                        offset: const Offset(0, 7),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      // ========================================================
                      // COMPANY LOGO + NAME
                      // ========================================================

                      Row(
                        children: [
                          Container(
                            height: 52,
                            width: 52,

                            padding: const EdgeInsets.all(5),

                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),

                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),

                              child: Image.asset(
                                ImageAssets.applogo,

                                fit: BoxFit.contain,

                                errorBuilder: (
                                    context,
                                    error,
                                    stackTrace,
                                    ) {
                                  return const Icon(
                                    Icons.business_rounded,
                                    color: primaryColor,
                                    size: 30,
                                  );
                                },
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          const Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,

                              children: [
                                Text(
                                  'Life Infotech',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),

                                SizedBox(height: 3),

                                Text(
                                  'IT Solutions',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Container(
                            padding: const EdgeInsets.all(8),

                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              shape: BoxShape.circle,
                            ),

                            child: const Icon(
                              Icons.more_horiz_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 22),

                      // ========================================================
                      // USER PROFILE
                      // ========================================================

                      Container(
                        width: double.infinity,

                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.13),

                          borderRadius: BorderRadius.circular(16),

                          border: Border.all(
                            color: Colors.white.withOpacity(0.15),
                          ),
                        ),

                        child: Row(
                          children: [
                            Container(
                              height: 46,
                              width: 46,

                              decoration: BoxDecoration(
                                shape: BoxShape.circle,

                                color: Colors.white,

                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),

                              child: ClipOval(
                                child:
                                profileImageUrl != null &&
                                    profileImageUrl!.isNotEmpty
                                    ? Image.network(
                                  profileImageUrl!,
                                  fit: BoxFit.cover,

                                  errorBuilder: (
                                      context,
                                      error,
                                      stackTrace,
                                      ) {
                                    return const Icon(
                                      Icons.person_rounded,
                                      color: primaryColor,
                                      size: 28,
                                    );
                                  },
                                )
                                    : const Icon(
                                  Icons.person_rounded,
                                  color: primaryColor,
                                  size: 28,
                                ),
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children: [
                                  Text(
                                    userName,

                                    maxLines: 1,

                                    overflow:
                                    TextOverflow.ellipsis,

                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    userEmail,

                                    maxLines: 1,

                                    overflow:
                                    TextOverflow.ellipsis,

                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 11,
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
                );
              },
            ),

            // ==================================================================
            // MENU
            // ==================================================================

            Expanded(
              child: BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  final roleName = _getRoleName(authState);

                  final bool isTelecaller =
                  roleName.toLowerCase().contains(
                    'telecaller',
                  );

                  final bool isDeveloper =
                  roleName.toLowerCase().contains(
                    'developer',
                  );

                  return ListView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),

                    children: [
                      // ========================================================
                      // MAIN MENU
                      // ========================================================

                      const DrawerSectionTitle(
                        title: 'MAIN MENU',
                      ),

                      // ========================================================
                      // PROFILE
                      // ========================================================

                      DrawerItem(
                        icon: Icons.person_outline_rounded,
                        title: 'Profile',

                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),

                      // ========================================================
                      // TELECALLER LEADS
                      // ========================================================

                      if (isTelecaller)
                        _buildLeadsDropdown(context),

                      // ========================================================
                      // DEVELOPER PROJECTS
                      // ========================================================

                      if (isDeveloper)
                        _buildProjectsDropdown(context),

                      // ========================================================
                      // ATTENDANCE & FINANCE
                      // ========================================================

                      const DrawerSectionTitle(
                        title: 'ATTENDANCE & FINANCE',
                      ),

                      // --------------------------------------------------------
                      // LEAVES
                      // --------------------------------------------------------

                      DrawerItem(
                        icon: Icons.event_note_rounded,
                        title: 'Leaves',

                        onTap: () {
                          Navigator.pop(context);

                          Get.to(
                                () => const AttendanceDetailScreen(),
                          );
                        },
                      ),

                      // --------------------------------------------------------
                      // SALARY
                      // --------------------------------------------------------

                      DrawerItem(
                        icon:
                        Icons.account_balance_wallet_rounded,
                        title: 'Salary',

                        onTap: () {
                          Navigator.pop(context);

                          Get.to(
                                () => const SalaryScreen(),
                          );
                        },
                      ),

                      // ========================================================
                      // ACTIVITIES
                      // ========================================================

                      const DrawerSectionTitle(
                        title: 'ACTIVITIES',
                      ),

                      // --------------------------------------------------------
                      // BIRTHDAY
                      // --------------------------------------------------------

                      DrawerItem(
                        icon: Icons.cake_rounded,
                        title: 'Birthday',

                        onTap: () {
                          Navigator.pop(context);

                          Get.to(
                                () => const BirthdayScreen(),
                          );
                        },
                      ),

                      // --------------------------------------------------------
                      // SOCIAL MEDIA
                      // --------------------------------------------------------

                      DrawerItem(
                        icon: Icons.share_rounded,
                        title: 'Social Media',

                        onTap: () {
                          Navigator.pop(context);

                          Get.to(
                                () => const SocialMediaScreen(),
                          );
                        },
                      ),

                      // --------------------------------------------------------
                      // AWARD
                      // --------------------------------------------------------

                      DrawerItem(
                        icon: Icons.emoji_events_rounded,
                        title: 'Award',

                        onTap: () {
                          Navigator.pop(context);

                          Get.to(
                                () => AwardsScreen(),
                          );
                        },
                      ),

                      // --------------------------------------------------------
                      // ANNOUNCEMENT
                      // --------------------------------------------------------

                      DrawerItem(
                        icon: Icons.campaign_rounded,
                        title: 'Announcement',

                        onTap: () {
                          _showAnnouncement(context);
                        },
                      ),

                      // ========================================================
                      // OTHER
                      // ========================================================

                      const DrawerSectionTitle(
                        title: 'OTHER',
                      ),

                      // ========================================================
                      // DOCUMENTS
                      // ========================================================

                      _buildDocumentsDropdown(context),

                      // ========================================================
                      // ABOUT COMPANY
                      // ========================================================

                      DrawerItem(
                        icon: Icons.info_outline_rounded,
                        title: 'About the Company',

                        onTap: () {
                          Navigator.pop(context);

                          _launchAboutUs();
                        },
                      ),
                    ],
                  );
                },
              ),
            ),

            // ==================================================================
            // FOOTER
            // ==================================================================

            Container(
              margin: const EdgeInsets.fromLTRB(
                12,
                0,
                12,
                12,
              ),

              padding: const EdgeInsets.all(14),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(20),

                border: Border.all(
                  color: const Color(0xFFE5E7EB),
                ),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),

              child: Column(
                children: [
                  // ==========================================================
                  // WEBSITE
                  // ==========================================================

                  GestureDetector(
                    onTap: _launchWebsite,

                    child: const Text(
                      'Website: lifeinfotech.in',

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 11,
                        color: primaryColor,
                        fontWeight: FontWeight.w600,
                        decoration:
                        TextDecoration.underline,
                      ),
                    ),
                  ),

                  const SizedBox(height: 5),

                  // ==========================================================
                  // CONTACT
                  // ==========================================================

                  GestureDetector(
                    onTap: _callPhone,

                    child: const Text(
                      'Contact: +91 79050 79440',

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF16A34A),
                        fontWeight: FontWeight.w600,
                        decoration:
                        TextDecoration.underline,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ==========================================================
                  // LOGOUT
                  // ==========================================================

                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton.icon(
                      onPressed: () {
                        // ====================================================
                        // LOGOUT LOGIC
                        // ====================================================

                        // Add your logout Bloc/GetX logic here.
                      },

                      icon: const Icon(
                        Icons.logout_rounded,
                        size: 19,
                      ),

                      label: const Text(
                        'Logout',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      style:
                      ElevatedButton.styleFrom(
                        backgroundColor:
                        const Color(0xFFFFEEF0),

                        foregroundColor:
                        const Color(0xFFE53935),

                        elevation: 0,

                        padding:
                        const EdgeInsets.symmetric(
                          vertical: 12,
                        ),

                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(14),
                        ),
                      ),
                    ),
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



// ============================================================================
// DRAWER SECTION TITLE
// ============================================================================

class DrawerSectionTitle extends StatelessWidget {
  final String title;

  const DrawerSectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, top: 12, bottom: 7),

      child: Text(
        title,

        style: const TextStyle(
          color: Color(0xFF9CA3AF),
          fontSize: 10,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}

// ============================================================================
// DRAWER ITEM
// ============================================================================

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
    final Color itemColor = color ?? const Color(0xFF374151);

    return Container(
      margin: const EdgeInsets.only(bottom: 6),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(15),

        border: Border.all(color: const Color(0xFFEEF0F5)),
      ),

      child: Material(
        color: Colors.transparent,

        child: InkWell(
          onTap: onTap,

          borderRadius: BorderRadius.circular(15),

          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),

            child: Row(
              children: [
                // ============================================================
                // ICON BOX
                // ============================================================
                Container(
                  height: 40,
                  width: 40,

                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F2FF),

                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: Icon(icon, color: const Color(0xFF4F46E5), size: 21),
                ),

                const SizedBox(width: 13),

                // ============================================================
                // TITLE
                // ============================================================
                Expanded(
                  child: Text(
                    title,

                    style: TextStyle(
                      color: itemColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                // ============================================================
                // ARROW
                // ============================================================
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: Color(0xFFB8BCC6),
                  size: 14,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
