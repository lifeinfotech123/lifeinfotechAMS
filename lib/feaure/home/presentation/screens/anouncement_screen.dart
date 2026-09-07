import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../logics/announcement_bloc.dart';
import '../../logics/announcement_event.dart';
import '../../logics/announcement_state.dart';


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class AnouncementScreen extends StatefulWidget {
  const AnouncementScreen({super.key});

  @override
  State<AnouncementScreen> createState() => _AnouncementScreenState();
}

class _AnouncementScreenState extends State<AnouncementScreen> {

  // ===========================================================
  // INIT
  // ===========================================================

  @override
  void initState() {
    super.initState();

    context.read<AnnouncementBloc>().add(
      FetchAnnouncementsEvent(),
    );
  }

  // ===========================================================
  // DATE FORMAT
  // ===========================================================

  String formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) {
      return "N/A";
    }

    try {
      final date = DateTime.parse(dateString).toLocal();

      return DateFormat(
        'dd MMM yyyy, hh:mm a',
      ).format(date);
    } catch (e) {
      return dateString;
    }
  }

  // ===========================================================
  // READ STATUS
  // ===========================================================

  Widget _buildReadStatus(bool isRead) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: isRead
            ? Colors.green.withOpacity(0.10)
            : Colors.orange.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isRead
                ? Icons.check_circle_outline
                : Icons.mark_email_unread_outlined,
            size: 15,
            color: isRead ? Colors.green : Colors.orange,
          ),
          const SizedBox(width: 5),
          Text(
            isRead ? "Read" : "Unread",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isRead ? Colors.green : Colors.orange,
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================
  // INFO ROW
  // ===========================================================

  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
    Color iconColor = const Color(0xFF1A237E),
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 19,
              color: iconColor,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade500,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  value.isEmpty ? "N/A" : value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF263238),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================
  // EMPLOYEE CARD
  // Employee Name removed
  // Employee ID removed
  // Only Email and Phone
  // ===========================================================

  Widget _buildEmployeeCard(dynamic item) {
    final employee = item.employee;

    if (employee == null) {
      return const SizedBox.shrink();
    }

    final String employeeEmail = employee.email ?? "N/A";
    final String employeePhone = employee.phone ?? "N/A";

    return Container(
      margin: const EdgeInsets.only(top: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF1A237E).withOpacity(0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // -----------------------------------------------------
          // EMPLOYEE DETAILS HEADER
          // -----------------------------------------------------

          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A237E).withOpacity(0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.person_outline,
                  color: Color(0xFF1A237E),
                  size: 22,
                ),
              ),

              const SizedBox(width: 12),

              const Text(
                "Employee Details",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A237E),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // -----------------------------------------------------
          // EMAIL
          // -----------------------------------------------------

          _buildInfoRow(
            icon: Icons.email_outlined,
            title: "Email",
            value: employeeEmail,
            iconColor: Colors.blue,
          ),

          // -----------------------------------------------------
          // PHONE
          // -----------------------------------------------------

          _buildInfoRow(
            icon: Icons.phone_outlined,
            title: "Phone",
            value: employeePhone,
            iconColor: Colors.green,
          ),
        ],
      ),
    );
  }

  // ===========================================================
  // ANNOUNCEMENT CARD
  // ===========================================================

  Widget _buildAnnouncementCard(
      BuildContext context,
      dynamic item,
      int index,
      ) {
    final bool isRead = item.isRead ?? false;

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),

          childrenPadding: const EdgeInsets.fromLTRB(
            16,
            0,
            16,
            18,
          ),

          // ===================================================
          // ICON
          // ===================================================

          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF1A237E),
                  Color(0xFF3949AB),
                ],
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.campaign_outlined,
              color: Colors.white,
              size: 25,
            ),
          ),

          // ===================================================
          // TITLE
          // Announcement ID removed
          // Employee Name removed
          // ===================================================

          title: const Text(
            "Announcement",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A237E),
            ),
          ),

          // ===================================================
          // DATE
          // ===================================================

          subtitle: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              formatDate(item.createdAt),
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ),

          // ===================================================
          // FULL DETAILS
          // ===================================================

          children: [
            const Divider(
              height: 1,
              thickness: 0.7,
            ),

            const SizedBox(height: 15),

            // -------------------------------------------------
            // READ STATUS
            // -------------------------------------------------

            Align(
              alignment: Alignment.centerLeft,
              child: _buildReadStatus(isRead),
            ),

            const SizedBox(height: 18),

            // -------------------------------------------------
            // MESSAGE SECTION
            // -------------------------------------------------

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FC),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: Colors.grey.shade200,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A237E)
                              .withOpacity(0.10),
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: const Icon(
                          Icons.description_outlined,
                          color: Color(0xFF1A237E),
                          size: 19,
                        ),
                      ),

                      const SizedBox(width: 10),

                      const Expanded(
                        child: Text(
                          "Announcement Message",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A237E),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  Text(
                    item.message ?? "No message available",
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.65,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ],
              ),
            ),

            // -------------------------------------------------
            // EMPLOYEE DETAILS
            // -------------------------------------------------

            _buildEmployeeCard(item),

            const SizedBox(height: 14),

            // -------------------------------------------------
            // CREATED / UPDATED
            // -------------------------------------------------

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [

                  // =================================================
                  // CREATED AT
                  // =================================================

                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 18,
                        color: Colors.blueGrey,
                      ),

                      const SizedBox(width: 8),

                      const Text(
                        "Created At",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.blueGrey,
                        ),
                      ),

                      const Spacer(),

                      Flexible(
                        child: Text(
                          formatDate(item.createdAt),
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  const Divider(height: 1),

                  const SizedBox(height: 10),

                  // =================================================
                  // UPDATED AT
                  // =================================================

                  Row(
                    children: [
                      const Icon(
                        Icons.update,
                        size: 18,
                        color: Colors.blueGrey,
                      ),

                      const SizedBox(width: 8),

                      const Text(
                        "Updated At",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.blueGrey,
                        ),
                      ),

                      const Spacer(),

                      Flexible(
                        child: Text(
                          formatDate(item.updatedAt),
                          textAlign: TextAlign.right,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================
  // EMPTY VIEW
  // ===========================================================

  Widget _buildEmptyView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFF1A237E).withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_off_outlined,
                size: 50,
                color: Color(0xFF1A237E),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "No Announcements",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263238),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "There are no announcements available at the moment.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================
  // ERROR VIEW
  // ===========================================================

  Widget _buildErrorView(
      BuildContext context,
      String message,
      ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline,
                size: 48,
                color: Colors.red,
              ),
            ),

            const SizedBox(height: 18),

            const Text(
              "Something went wrong",
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () {
                context.read<AnnouncementBloc>().add(
                  FetchAnnouncementsEvent(),
                );
              },
              icon: const Icon(Icons.refresh),
              label: const Text("Retry"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A237E),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================
  // BUILD
  // ===========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      // =======================================================
      // APP BAR
      // =======================================================

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF1A237E),

        title: const Text(
          "Announcements",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: false,

        actions: [
          BlocBuilder<AnnouncementBloc, AnnouncementState>(
            builder: (context, state) {
              if (state is AnnouncementLoaded) {
                return Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "${state.announcements.length}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ],
      ),

      // =======================================================
      // BODY
      // =======================================================

      body: BlocBuilder<AnnouncementBloc, AnnouncementState>(
        builder: (context, state) {

          // ---------------------------------------------------
          // LOADING
          // ---------------------------------------------------

          if (state is AnnouncementLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF1A237E),
              ),
            );
          }

          // ---------------------------------------------------
          // ERROR
          // ---------------------------------------------------

          if (state is AnnouncementError) {
            return _buildErrorView(
              context,
              state.message,
            );
          }

          // ---------------------------------------------------
          // LOADED
          // ---------------------------------------------------

          if (state is AnnouncementLoaded) {

            if (state.announcements.isEmpty) {
              return _buildEmptyView();
            }

            return RefreshIndicator(
              color: const Color(0xFF1A237E),

              onRefresh: () async {
                context.read<AnnouncementBloc>().add(
                  FetchAnnouncementsEvent(),
                );
              },

              child: ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),

                padding: const EdgeInsets.fromLTRB(
                  16,
                  18,
                  16,
                  30,
                ),

                itemCount: state.announcements.length,

                itemBuilder: (context, index) {
                  final item = state.announcements[index];

                  return _buildAnnouncementCard(
                    context,
                    item,
                    index,
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

