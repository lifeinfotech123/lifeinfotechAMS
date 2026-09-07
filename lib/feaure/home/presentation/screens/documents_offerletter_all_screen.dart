import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/data/services/auth_service.dart';
import '../../data/repositories/id_card_repositeries.dart';
import '../../logics/id_card.state.dart';
import '../../logics/id_card_bloc.dart';
import '../../logics/id_card_event.dart';

class DocumentsOfferletterAllScreen extends StatelessWidget {
  const DocumentsOfferletterAllScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  BlocProvider(
      create: (_) => IdCardBloc(
        repository: IdCardRepository(
          AuthService(),
        ),
      )..add(
        FetchIdCard(),
      ),
      child: const _DocumentsOfferletterView(),
    );
  }
}

class _DocumentsOfferletterView extends StatelessWidget {
  const _DocumentsOfferletterView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'ID Card',
          style: TextStyle(
            color: Color(0xFF1E293B),
            fontSize: 19,
            fontWeight: FontWeight.w700,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xFF1E293B),
        ),
      ),

      body: BlocBuilder<IdCardBloc, IdCardState>(
        builder: (context, state) {
          // ================= LOADING =================

          if (state is IdCardLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // ================= ERROR =================

          if (state is IdCardError) {
            return _buildError(
              context,
              state.message,
            );
          }

          // ================= SUCCESS =================

          if (state is IdCardLoaded) {
            final data = state.idCard.data;

            return RefreshIndicator(
              onRefresh: () async {
                context.read<IdCardBloc>().add(
                  FetchIdCard(),
                );
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // ================= ID CARDS =================

                    _buildIdCards(
                      frontImage: data.cardAssets.frontBg,
                      backImage: data.cardAssets.backBg,
                      profileImage: data.profilePicture,
                      employeeName: data.employeeName,
                      designation: data.designation,
                      employeeCode: data.employeeCode,
                      email: data.email,
                    ),

                    const SizedBox(height: 20),

                    // ================= EMPLOYEE DETAILS =================

                    _buildEmployeeInfo(
                      name: data.employeeName,
                      designation: data.designation,
                      employeeCode: data.employeeCode,
                      email: data.email,
                      phone: data.phone,
                    ),

                    const SizedBox(height: 16),

                    // ================= COMPANY DETAILS =================

                    _buildCompanyInfo(
                      company: data.companyInfo,
                    ),

                    const SizedBox(height: 25),
                  ],
                ),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  // ============================================================
  // ID CARDS
  // ============================================================

  Widget _buildIdCards({
    required String frontImage,
    required String backImage,
    required String profileImage,
    required String employeeName,
    required String designation,
    required String employeeCode,
    required String email,
  }) {
    return Column(
      children: [
        _buildFrontCard(
          backgroundImage: frontImage,
          profileImage: profileImage,
          employeeName: employeeName,
          designation: designation,
          employeeCode: employeeCode,
          email: email,
        ),

        const SizedBox(height: 20),

        _buildBackCard(
          backgroundImage: backImage,
        ),
      ],
    );
  }

  // ============================================================
  // FRONT CARD
  // ============================================================

  Widget _buildFrontCard({
    required String backgroundImage,
    required String profileImage,
    required String employeeName,
    required String designation,
    required String employeeCode,
    required String email,
  }) {
    return AspectRatio(
      aspectRatio: 400 / 650,

      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),

        child: LayoutBuilder(
          builder: (context, constraints) {
            final double cardWidth = constraints.maxWidth;
            final double cardHeight = constraints.maxHeight;

            // Profile size responsive
            final double profileSize = cardWidth * 0.31;

            return Stack(
              fit: StackFit.expand,
              children: [
                // ==================================================
                // BACKGROUND IMAGE
                // ==================================================

                Image.network(
                  backgroundImage,
                  fit: BoxFit.cover,

                  loadingBuilder: (
                      context,
                      child,
                      loadingProgress,
                      ) {
                    if (loadingProgress == null) {
                      return child;
                    }

                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  },

                  errorBuilder: (
                      context,
                      error,
                      stackTrace,
                      ) {
                    return Container(
                      color: Colors.grey.shade300,
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 45,
                          color: Colors.grey,
                        ),
                      ),
                    );
                  },
                ),

                // ==================================================
                // PROFILE IMAGE
                // ==================================================

                Positioned(
                  top: cardHeight * 0.355,
                  left: 0,
                  right: 0,

                  child: Center(
                    child: Container(
                      width: profileSize,
                      height: profileSize,

                      padding: const EdgeInsets.all(3),

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,

                        border: Border.all(
                          color: const Color(0xFFFF8C42),
                          width: 4,
                        ),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.25),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),

                      child: ClipOval(
                        child: Image.network(
                          profileImage,

                          width: profileSize,
                          height: profileSize,

                          fit: BoxFit.cover,

                          loadingBuilder: (
                              context,
                              child,
                              loadingProgress,
                              ) {
                            if (loadingProgress == null) {
                              return child;
                            }

                            return const Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            );
                          },

                          errorBuilder: (
                              context,
                              error,
                              stackTrace,
                              ) {
                            return Container(
                              color: Colors.grey.shade200,
                              child: const Center(
                                child: Icon(
                                  Icons.person,
                                  size: 55,
                                  color: Colors.grey,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),

                // ==================================================
                // EMPLOYEE DETAILS
                // ==================================================

                Positioned(
                  left: cardWidth * 0.06,
                  right: cardWidth * 0.06,
                  bottom: cardHeight * 0.045,

                  child: Column(
                    children: [
                      // ================= NAME =================

                      Text(
                        employeeName,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,

                        style: TextStyle(
                          fontSize: cardWidth * 0.057,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,

                          shadows: const [
                            Shadow(
                              color: Colors.black54,
                              blurRadius: 4,
                              offset: Offset(1, 1),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 3),

                      // ================= DESIGNATION =================

                      Text(
                        designation,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,

                        style: TextStyle(
                          fontSize: cardWidth * 0.035,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFFF6B35),

                          shadows: const [
                            Shadow(
                              color: Colors.black38,
                              blurRadius: 2,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 8),

                      // ================= EMPLOYEE CODE =================

                      Row(
                        children: [
                          Text(
                            'Emp. Code : ',
                            style: TextStyle(
                              fontSize: cardWidth * 0.027,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),

                          Expanded(
                            child: Text(
                              employeeCode,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,

                              style: TextStyle(
                                fontSize: cardWidth * 0.027,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 3),

                      // ================= EMAIL =================

                      Row(
                        children: [
                          Text(
                            'E-mail : ',
                            style: TextStyle(
                              fontSize: cardWidth * 0.027,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),

                          Expanded(
                            child: Text(
                              email,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,

                              style: TextStyle(
                                fontSize: cardWidth * 0.027,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // ============================================================
  // BACK CARD
  // ============================================================

  Widget _buildBackCard({
    required String backgroundImage,
  }) {
    return AspectRatio(
      aspectRatio: 400 / 650,

      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),

        child: Image.network(
          backgroundImage,
          fit: BoxFit.cover,

          loadingBuilder: (
              context,
              child,
              loadingProgress,
              ) {
            if (loadingProgress == null) {
              return child;
            }

            return const Center(
              child: CircularProgressIndicator(),
            );
          },

          errorBuilder: (
              context,
              error,
              stackTrace,
              ) {
            return Container(
              color: Colors.grey.shade300,

              child: const Center(
                child: Icon(
                  Icons.image_not_supported_outlined,
                  size: 45,
                  color: Colors.grey,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ============================================================
  // EMPLOYEE INFORMATION
  // ============================================================

  Widget _buildEmployeeInfo({
    required String name,
    required String designation,
    required String employeeCode,
    required String email,
    required String phone,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),

        border: Border.all(
          color: const Color(0xFFE2E8F0),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Text(
            'Employee Details',

            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),

          const SizedBox(height: 15),

          _infoRow(
            Icons.person_outline,
            'Name',
            name,
          ),

          _infoRow(
            Icons.work_outline,
            'Designation',
            designation,
          ),

          _infoRow(
            Icons.badge_outlined,
            'Employee Code',
            employeeCode,
          ),

          _infoRow(
            Icons.email_outlined,
            'Email',
            email,
          ),

          _infoRow(
            Icons.phone_outlined,
            'Phone',
            phone,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // COMPANY INFORMATION
  // ============================================================

  Widget _buildCompanyInfo({
    required dynamic company,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),

        border: Border.all(
          color: const Color(0xFFE2E8F0),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                padding: const EdgeInsets.all(5),

                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),

                child: Image.network(
                  company.companyLogo,
                  fit: BoxFit.contain,

                  errorBuilder: (
                      context,
                      error,
                      stackTrace,
                      ) {
                    return const Icon(
                      Icons.business,
                      color: Colors.grey,
                    );
                  },
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  company.companyName,

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          _infoRow(
            Icons.location_on_outlined,
            'Address',
            company.companyAddress,
          ),

          _infoRow(
            Icons.phone_outlined,
            'Phone',
            company.companyPhone,
          ),

          _infoRow(
            Icons.email_outlined,
            'Email',
            company.companyEmail,
          ),

          _infoRow(
            Icons.language_outlined,
            'Website',
            company.companyWebsite,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // INFO ROW
  // ============================================================

  Widget _infoRow(
      IconData icon,
      String title,
      String value,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(
            icon,
            size: 20,
            color: const Color(0xFF6366F1),
          ),

          const SizedBox(width: 10),

          SizedBox(
            width: 105,

            child: Text(
              title,

              style: const TextStyle(
                color: Color(0xFF64748B),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(width: 5),

          Expanded(
            child: Text(
              value,

              style: const TextStyle(
                color: Color(0xFF1E293B),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ERROR
  // ============================================================

  Widget _buildError(
      BuildContext context,
      String message,
      ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const Icon(
              Icons.error_outline,
              size: 65,
              color: Colors.redAccent,
            ),

            const SizedBox(height: 15),

            const Text(
              'Something went wrong',

              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              message,

              textAlign: TextAlign.center,

              style: const TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () {
                context.read<IdCardBloc>().add(
                  FetchIdCard(),
                );
              },

              icon: const Icon(Icons.refresh),

              label: const Text(
                'Retry',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

