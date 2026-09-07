import 'package:flutter/material.dart';


import 'package:flutter/material.dart';

class StudentDashboardPage extends StatelessWidget {
  const StudentDashboardPage({super.key});

  // ============================================================
  // COLORS
  // ============================================================

  static const Color primary = Color(0xFF2563EB);
  static const Color primaryLight = Color(0xFFEFF6FF);
  static const Color dark = Color(0xFF0F172A);
  static const Color textDark = Color(0xFF334155);
  static const Color textLight = Color(0xFF94A3B8);
  static const Color border = Color(0xFFE2E8F0);
  static const Color background = Color(0xFFF6F8FC);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: background,

      // ==========================================================
      // APP BAR
      // ==========================================================

      appBar: AppBar(
        toolbarHeight: 68,
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,

        titleSpacing: 20,

        title: Row(
          children: [
            Container(
              height: 38,
              width: 38,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF3B82F6),
                    Color(0xFF2563EB),
                  ],
                ),
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(
                Icons.dashboard_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),

            const SizedBox(width: 11),

            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Student Dashboard',
                  style: TextStyle(
                    color: dark,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Welcome back, Satish 👋',
                  style: TextStyle(
                    color: textLight,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),

        actions: [
          // Notification
          Container(
            margin: const EdgeInsets.only(right: 7),
            child: Stack(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.notifications_none_rounded,
                    color: textDark,
                    size: 23,
                  ),
                ),

                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    height: 8,
                    width: 8,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Menu
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.menu_rounded,
              color: textDark,
              size: 24,
            ),
          ),

          const SizedBox(width: 10),
        ],
      ),

      // ==========================================================
      // BODY
      // ==========================================================

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),

        padding: EdgeInsets.fromLTRB(
          width < 700 ? 14 : 24,
          18,
          width < 700 ? 14 : 24,
          30,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ====================================================
            // PROFILE HERO CARD
            // ====================================================

            _buildProfileCard(width),

            const SizedBox(height: 20),

            // ====================================================
            // QUICK STATS
            // ====================================================

            _sectionTitle(
              'Internship Overview',
              'Your internship summary',
            ),

            const SizedBox(height: 12),

            _buildStatsGrid(width),

            const SizedBox(height: 20),

            // ====================================================
            // INTERNSHIP DETAILS
            // ====================================================

            _buildInternshipDetails(width),

            const SizedBox(height: 20),

            // ====================================================
            // PROGRESS
            // ====================================================

            _buildProgressCard(),

            const SizedBox(height: 20),

            // ====================================================
            // BOTTOM INFORMATION
            // ====================================================

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildRecentActivity(),
                ),

                if (width >= 750) ...[
                  const SizedBox(width: 18),
                  Expanded(
                    child: _buildImportantInfo(),
                  ),
                ],
              ],
            ),

            if (width < 750) ...[
              const SizedBox(height: 18),
              _buildImportantInfo(),
            ],
          ],
        ),
      ),
    );
  }

  // ============================================================
  // PROFILE CARD
  // ============================================================

  Widget _buildProfileCard(double width) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(width < 600 ? 18 : 24),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF2563EB),
            Color(0xFF3B82F6),
            Color(0xFF60A5FA),
          ],
        ),

        borderRadius: BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2563EB).withOpacity(0.20),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: width < 650
          ? Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _profileImage(),
              const SizedBox(width: 15),
              Expanded(
                child: _profileName(),
              ),
            ],
          ),

          const SizedBox(height: 18),

          _profileTags(),

          const SizedBox(height: 15),

          _profileContact(),

          const SizedBox(height: 18),

          SizedBox(
            width: double.infinity,
            child: _viewProfileButton(),
          ),
        ],
      )
          : Row(
        children: [
          _profileImage(),

          const SizedBox(width: 20),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _profileTags(),

                const SizedBox(height: 7),

                _profileName(),

                const SizedBox(height: 7),

                _profileContact(),
              ],
            ),
          ),

          const SizedBox(width: 20),

          _viewProfileButton(),
        ],
      ),
    );
  }

  // ============================================================
  // PROFILE IMAGE
  // ============================================================

  Widget _profileImage() {
    return Stack(
      children: [
        Container(
          height: 78,
          width: 78,

          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.22),
            shape: BoxShape.circle,

            border: Border.all(
              color: Colors.white.withOpacity(0.85),
              width: 3,
            ),
          ),

          child: const Icon(
            Icons.person_rounded,
            color: Colors.white,
            size: 50,
          ),
        ),

        Positioned(
          right: 1,
          bottom: 2,
          child: Container(
            height: 19,
            width: 19,

            decoration: BoxDecoration(
              color: const Color(0xFF22C55E),
              shape: BoxShape.circle,

              border: Border.all(
                color: Colors.white,
                width: 3,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // PROFILE TAGS
  // ============================================================

  Widget _profileTags() {
    return Wrap(
      spacing: 7,
      runSpacing: 5,
      children: [
        _tag(
          'ID: INT-2026-00003',
          Colors.white.withOpacity(0.18),
          Colors.white,
        ),

        _tag(
          '● Active Intern',
          const Color(0xFFDCFCE7),
          const Color(0xFF15803D),
        ),
      ],
    );
  }

  // ============================================================
  // PROFILE NAME
  // ============================================================

  Widget _profileName() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Satish Gautam',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white,
            fontSize: 23,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
          ),
        ),

        SizedBox(height: 5),

        Row(
          children: [
            Icon(
              Icons.school_outlined,
              color: Color(0xFFDCEBFF),
              size: 15,
            ),

            SizedBox(width: 5),

            Text(
              'Internship Program',
              style: TextStyle(
                color: Color(0xFFE0EDFF),
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),

            SizedBox(width: 10),

            Text(
              '•',
              style: TextStyle(
                color: Color(0xFFDBEAFE),
              ),
            ),

            SizedBox(width: 10),

            Icon(
              Icons.access_time_rounded,
              color: Color(0xFFDCEBFF),
              size: 14,
            ),

            SizedBox(width: 4),

            Text(
              '3 Months',
              style: TextStyle(
                color: Color(0xFFE0EDFF),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ============================================================
  // CONTACT
  // ============================================================

  Widget _profileContact() {
    return Wrap(
      spacing: 15,
      runSpacing: 5,
      children: const [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.email_outlined,
              color: Color(0xFFDCEBFF),
              size: 14,
            ),
            SizedBox(width: 5),
            Text(
              'satish@gmail.com',
              style: TextStyle(
                color: Color(0xFFE0EDFF),
                fontSize: 11,
              ),
            ),
          ],
        ),

        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.phone_outlined,
              color: Color(0xFFDCEBFF),
              size: 14,
            ),
            SizedBox(width: 5),
            Text(
              '6388396187',
              style: TextStyle(
                color: Color(0xFFE0EDFF),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ============================================================
  // VIEW PROFILE BUTTON
  // ============================================================

  Widget _viewProfileButton() {
    return ElevatedButton.icon(
      onPressed: () {},

      icon: const Icon(
        Icons.person_outline_rounded,
        size: 17,
      ),

      label: const Text(
        'View Profile',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),

      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: primary,
        elevation: 0,

        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  // ============================================================
  // TAG
  // ============================================================

  Widget _tag(
      String text,
      Color bg,
      Color textColor,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),

      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 9.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // ============================================================
  // SECTION TITLE
  // ============================================================

  Widget _sectionTitle(
      String title,
      String subtitle,
      ) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: dark,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                subtitle,
                style: const TextStyle(
                  color: textLight,
                  fontSize: 10.5,
                ),
              ),
            ],
          ),
        ),

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 6,
          ),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: border,
            ),
          ),

          child: const Row(
            children: [
              Icon(
                Icons.more_horiz_rounded,
                color: textLight,
                size: 18,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ============================================================
  // STATS GRID
  // ============================================================

  Widget _buildStatsGrid(double width) {
    int count;

    if (width >= 1200) {
      count = 5;
    } else if (width >= 850) {
      count = 3;
    } else if (width >= 500) {
      count = 2;
    } else {
      count = 2;
    }

    return GridView.count(
      crossAxisCount: count,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),

      crossAxisSpacing: 12,
      mainAxisSpacing: 12,

      childAspectRatio: width < 500 ? 1.55 : 1.8,

      children: [
        _dashboardCard(
          icon: Icons.assignment_outlined,
          title: 'Assignments',
          value: '08',
          subtitle: 'Total assignments',
          iconColor: const Color(0xFF2563EB),
          iconBg: const Color(0xFFEFF6FF),
        ),

        _dashboardCard(
          icon: Icons.task_alt_rounded,
          title: 'Completed',
          value: '05',
          subtitle: 'Tasks completed',
          iconColor: const Color(0xFF16A34A),
          iconBg: const Color(0xFFF0FDF4),
        ),

        _dashboardCard(
          icon: Icons.pending_actions_rounded,
          title: 'Pending',
          value: '03',
          subtitle: 'Tasks pending',
          iconColor: const Color(0xFFF59E0B),
          iconBg: const Color(0xFFFFFBEB),
        ),

        _dashboardCard(
          icon: Icons.calendar_month_outlined,
          title: 'Attendance',
          value: '92%',
          subtitle: 'Overall attendance',
          iconColor: const Color(0xFF7C3AED),
          iconBg: const Color(0xFFF5F3FF),
        ),

        _dashboardCard(
          icon: Icons.emoji_events_outlined,
          title: 'Performance',
          value: 'Good',
          subtitle: 'Current performance',
          iconColor: const Color(0xFFDB2777),
          iconBg: const Color(0xFFFDF2F8),
        ),
      ],
    );
  }

  // ============================================================
  // DASHBOARD CARD
  // ============================================================

  Widget _dashboardCard({
    required IconData icon,
    required String title,
    required String value,
    required String subtitle,
    required Color iconColor,
    required Color iconBg,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(
          color: border,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 37,
                width: 37,

                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),

                child: Icon(
                  icon,
                  color: iconColor,
                  size: 20,
                ),
              ),

              const Spacer(),

              Icon(
                Icons.arrow_forward_rounded,
                color: Colors.grey.shade400,
                size: 17,
              ),
            ],
          ),

          const Spacer(),

          Text(
            title,
            style: const TextStyle(
              color: textLight,
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 3),

          Row(
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: dark,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(width: 7),

              Expanded(
                child: Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: textLight,
                    fontSize: 9,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // INTERNSHIP DETAILS
  // ============================================================

  Widget _buildInternshipDetails(double width) {
    return _cardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardHeader(
            icon: Icons.school_outlined,
            title: 'Internship Details',
            subtitle: 'Your internship information',
          ),

          const SizedBox(height: 17),

          LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth =
                  (constraints.maxWidth - 30) / 4;

              return Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  SizedBox(
                    width: width < 550
                        ? (constraints.maxWidth - 10) / 2
                        : itemWidth,
                    child: _detailBox(
                      Icons.work_outline_rounded,
                      'Program',
                      'Internship',
                    ),
                  ),

                  SizedBox(
                    width: width < 550
                        ? (constraints.maxWidth - 10) / 2
                        : itemWidth,
                    child: _detailBox(
                      Icons.calendar_month_outlined,
                      'Duration',
                      '3 Months',
                    ),
                  ),

                  SizedBox(
                    width: width < 550
                        ? (constraints.maxWidth - 10) / 2
                        : itemWidth,
                    child: _detailBox(
                      Icons.location_on_outlined,
                      'Location',
                      'U.P',
                    ),
                  ),

                  SizedBox(
                    width: width < 550
                        ? (constraints.maxWidth - 10) / 2
                        : itemWidth,
                    child: _detailBox(
                      Icons.check_circle_outline_rounded,
                      'Status',
                      'Active',
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // ============================================================
  // CARD HEADER
  // ============================================================

  Widget _cardHeader({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      children: [
        Container(
          height: 39,
          width: 39,

          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFFEFF6FF),
                Color(0xFFDBEAFE),
              ],
            ),
            borderRadius: BorderRadius.circular(10),
          ),

          child: Icon(
            icon,
            color: primary,
            size: 21,
          ),
        ),

        const SizedBox(width: 11),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: dark,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),

            const SizedBox(height: 2),

            Text(
              subtitle,
              style: const TextStyle(
                color: textLight,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ============================================================
  // DETAIL BOX
  // ============================================================

  Widget _detailBox(
      IconData icon,
      String title,
      String value,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 12,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),

        border: Border.all(
          color: const Color(0xFFE8EDF3),
        ),
      ),

      child: Row(
        children: [
          Container(
            height: 33,
            width: 33,

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(9),
            ),

            child: Icon(
              icon,
              color: primary,
              size: 17,
            ),
          ),

          const SizedBox(width: 9),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: textLight,
                    fontSize: 9,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PROGRESS CARD
  // ============================================================

  Widget _buildProgressCard() {
    return _cardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 40,
                width: 40,

                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  borderRadius: BorderRadius.circular(10),
                ),

                child: const Icon(
                  Icons.trending_up_rounded,
                  color: Color(0xFF16A34A),
                  size: 22,
                ),
              ),

              const SizedBox(width: 11),

              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Internship Progress',
                      style: TextStyle(
                        color: dark,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    SizedBox(height: 2),

                    Text(
                      'Keep completing your assigned tasks',
                      style: TextStyle(
                        color: textLight,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 7,
                ),

                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: const Text(
                  '75%',
                  style: TextStyle(
                    color: Color(0xFF15803D),
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 17),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),

            child: LinearProgressIndicator(
              value: 0.75,
              minHeight: 9,
              backgroundColor: const Color(0xFFEFF2F5),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFF22C55E),
              ),
            ),
          ),

          const SizedBox(height: 9),

          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Started',
                style: TextStyle(
                  color: textLight,
                  fontSize: 9,
                ),
              ),

              Text(
                '75% completed',
                style: TextStyle(
                  color: Color(0xFF16A34A),
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                ),
              ),

              Text(
                '100%',
                style: TextStyle(
                  color: textLight,
                  fontSize: 9,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // RECENT ACTIVITY
  // ============================================================

  Widget _buildRecentActivity() {
    return _cardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardHeader(
            icon: Icons.history_rounded,
            title: 'Recent Activity',
            subtitle: 'Your latest updates',
          ),

          const SizedBox(height: 18),

          _activityItem(
            icon: Icons.check_circle_rounded,
            color: const Color(0xFF22C55E),
            title: 'Assignment completed',
            subtitle: 'Flutter UI Design',
            time: 'Today',
          ),

          _activityDivider(),

          _activityItem(
            icon: Icons.upload_file_rounded,
            color: const Color(0xFF2563EB),
            title: 'Assignment submitted',
            subtitle: 'Dashboard Project',
            time: 'Yesterday',
          ),

          _activityDivider(),

          _activityItem(
            icon: Icons.event_available_rounded,
            color: const Color(0xFF8B5CF6),
            title: 'Attendance marked',
            subtitle: 'Present',
            time: 'Aug 31',
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ACTIVITY ITEM
  // ============================================================

  Widget _activityItem({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required String time,
  }) {
    return Row(
      children: [
        Container(
          height: 35,
          width: 35,

          decoration: BoxDecoration(
            color: color.withOpacity(0.10),
            shape: BoxShape.circle,
          ),

          child: Icon(
            icon,
            color: color,
            size: 18,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: textDark,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                subtitle,
                style: const TextStyle(
                  color: textLight,
                  fontSize: 9.5,
                ),
              ),
            ],
          ),
        ),

        Text(
          time,
          style: const TextStyle(
            color: textLight,
            fontSize: 9,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // DIVIDER
  // ============================================================

  Widget _activityDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 13,
        horizontal: 17,
      ),

      child: Container(
        height: 1,
        color: const Color(0xFFF1F5F9),
      ),
    );
  }

  // ============================================================
  // IMPORTANT INFORMATION
  // ============================================================

  Widget _buildImportantInfo() {
    return _cardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _cardHeader(
            icon: Icons.info_outline_rounded,
            title: 'Important Information',
            subtitle: 'Internship reminders',
          ),

          const SizedBox(height: 16),

          _infoTile(
            Icons.calendar_today_outlined,
            'Internship Duration',
            '3 Months',
            const Color(0xFF2563EB),
          ),

          const SizedBox(height: 10),

          _infoTile(
            Icons.assignment_turned_in_outlined,
            'Assignments',
            '5 of 8 completed',
            const Color(0xFF16A34A),
          ),

          const SizedBox(height: 10),

          _infoTile(
            Icons.star_outline_rounded,
            'Performance',
            'Good performance',
            const Color(0xFFF59E0B),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // INFO TILE
  // ============================================================

  Widget _infoTile(
      IconData icon,
      String title,
      String value,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(11),

      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(
          color: const Color(0xFFE8EDF3),
        ),
      ),

      child: Row(
        children: [
          Container(
            height: 34,
            width: 34,

            decoration: BoxDecoration(
              color: color.withOpacity(0.10),
              borderRadius: BorderRadius.circular(9),
            ),

            child: Icon(
              icon,
              color: color,
              size: 17,
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: textLight,
                    fontSize: 9,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  value,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          Icon(
            Icons.chevron_right_rounded,
            color: Colors.grey.shade400,
            size: 19,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // COMMON CARD
  // ============================================================

  Widget _cardContainer({
    required Widget child,
  }) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(17),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(17),

        border: Border.all(
          color: border,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: child,
    );
  }
}

