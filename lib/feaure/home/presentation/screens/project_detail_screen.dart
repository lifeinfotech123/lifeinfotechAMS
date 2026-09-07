import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ProjectDetailScreen extends StatefulWidget {
  const ProjectDetailScreen({super.key});

  @override
  State<ProjectDetailScreen> createState() =>
      _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends State<ProjectDetailScreen> {
  // ============================================================
  // PROJECT PROGRESS
  // ============================================================

  double _projectProgress = 0.72;

  @override
  Widget build(BuildContext context) {
    // =========================
    // Dummy Project Data
    // =========================

    final String projectName = 'Mobile App Redesign';

    final DateTime startDate = DateTime(2025, 1, 1);
    final DateTime endDate = DateTime(2025, 3, 31);

    final String status = 'In Progress';

    final String remark =
        'The project is progressing well. UI phase is completed and API integration is ongoing.';

    final dateFormatter = DateFormat('dd MMM yyyy');

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      // ========================================================
      // APP BAR
      // ========================================================

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: const Color(0xFF1F2937),
        centerTitle: false,

        title: const Text(
          'Project Details',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      // ========================================================
      // BODY
      // ========================================================

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),

        padding: const EdgeInsets.fromLTRB(
          16,
          8,
          16,
          30,
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // ==================================================
            // PROJECT HEADER
            // ==================================================

            _projectHeaderCard(
              projectName: projectName,
              status: status,
            ),

            const SizedBox(height: 20),

            // ==================================================
            // PROJECT DURATION
            // ==================================================

            _sectionTitle(
              'Project Duration',
              Icons.calendar_month_rounded,
            ),

            _infoCard(
              child: Row(
                children: [
                  Expanded(
                    child: _dateColumn(
                      icon: Icons.play_circle_outline_rounded,
                      label: 'Start Date',
                      value: dateFormatter.format(startDate),
                    ),
                  ),

                  Container(
                    height: 45,
                    width: 1,
                    color: Colors.grey.shade200,
                  ),

                  Expanded(
                    child: _dateColumn(
                      icon: Icons.flag_outlined,
                      label: 'End Date',
                      value: dateFormatter.format(endDate),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ==================================================
            // PROJECT PROGRESS
            // ==================================================

            _sectionTitle(
              'Project Progress',
              Icons.trending_up_rounded,
            ),

            _progressCard(),

            const SizedBox(height: 20),

            // ==================================================
            // PROJECT STATUS
            // ==================================================

            _sectionTitle(
              'Project Status',
              Icons.info_outline_rounded,
            ),

            _statusCard(status),

            const SizedBox(height: 20),

            // ==================================================
            // REMARK
            // ==================================================

            _sectionTitle(
              'Remark',
              Icons.notes_rounded,
            ),

            _infoCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 42,
                    width: 42,

                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF2FF),
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: const Icon(
                      Icons.comment_rounded,
                      color: Color(0xFF6366F1),
                      size: 21,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      remark,

                      style: const TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: Color(0xFF4B5563),
                        fontWeight: FontWeight.w500,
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

  // ============================================================
  // PROJECT HEADER CARD
  // ============================================================

  Widget _projectHeaderCard({
    required String projectName,
    required String status,
  }) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF6366F1),
            Color(0xFF8B5CF6),
          ],

          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),

        borderRadius: BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1)
                .withOpacity(0.25),

            blurRadius: 18,

            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Row(
        children: [
          // Project Icon

          Container(
            height: 58,
            width: 58,

            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.18),
              borderRadius: BorderRadius.circular(17),
            ),

            child: const Icon(
              Icons.phone_android_rounded,
              color: Colors.white,
              size: 30,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [
                const Text(
                  'CURRENT PROJECT',

                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  projectName,

                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 8),

                _smallStatusChip(status),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SMALL STATUS CHIP
  // ============================================================

  Widget _smallStatusChip(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 7,
            width: 7,

            decoration: const BoxDecoration(
              color: Color(0xFFFFD166),
              shape: BoxShape.circle,
            ),
          ),

          const SizedBox(width: 6),

          Text(
            status,

            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SECTION TITLE
  // ============================================================

  Widget _sectionTitle(
      String title,
      IconData icon,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),

      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color: const Color(0xFF6366F1),
          ),

          const SizedBox(width: 7),

          Text(
            title,

            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2937),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // INFO CARD
  // ============================================================

  Widget _infoCard({
    required Widget child,
  }) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(17),

        border: Border.all(
          color: Colors.grey.shade100,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: child,
    );
  }

  // ============================================================
  // DATE COLUMN
  // ============================================================

  Widget _dateColumn({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 5,
      ),

      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,

            decoration: BoxDecoration(
              color: const Color(0xFFF0F2FF),
              borderRadius: BorderRadius.circular(11),
            ),

            child: Icon(
              icon,
              color: const Color(0xFF6366F1),
              size: 20,
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [
                Text(
                  label,

                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,

                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF1F2937),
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
  // REAL INTERACTIVE PROGRESS SLIDER
  // ============================================================

  Widget _progressCard() {
    final int percentage =
    (_projectProgress * 100).round();

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.fromLTRB(
        18,
        18,
        18,
        20,
      ),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        border: Border.all(
          color: Colors.grey.shade100,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [
          // ==================================================
          // TOP ROW
          // ==================================================

          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

            children: [
              const Row(
                children: [
                  Icon(
                    Icons.trending_up_rounded,
                    size: 19,
                    color: Color(0xFF6366F1),
                  ),

                  SizedBox(width: 7),

                  Text(
                    'Overall Completion',

                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF374151),
                    ),
                  ),
                ],
              ),

              // Percentage Badge

              AnimatedContainer(
                duration:
                const Duration(milliseconds: 200),

                padding:
                const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),

                decoration: BoxDecoration(
                  gradient:
                  const LinearGradient(
                    colors: [
                      Color(0xFF6366F1),
                      Color(0xFF8B5CF6),
                    ],
                  ),

                  borderRadius:
                  BorderRadius.circular(20),
                ),

                child: Text(
                  '$percentage%',

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          // ==================================================
          // SLIDER
          // ==================================================

          SliderTheme(
            data: SliderTheme.of(context).copyWith(

              // Track Height

              trackHeight: 10,

              // Active Track

              activeTrackColor:
              const Color(0xFF6366F1),

              // Inactive Track

              inactiveTrackColor:
              const Color(0xFFEDEFF5),

              // Thumb

              thumbColor:
              const Color(0xFF6366F1),

              thumbShape:
              const RoundSliderThumbShape(
                enabledThumbRadius: 11,
              ),

              // Touch Overlay

              overlayColor:
              const Color(0xFF6366F1)
                  .withOpacity(0.12),

              overlayShape:
              const RoundSliderOverlayShape(
                overlayRadius: 21,
              ),

              // Remove Tick Marks

              activeTickMarkColor:
              Colors.transparent,

              inactiveTickMarkColor:
              Colors.transparent,

              // Rounded Track

              trackShape:
              const RoundedRectSliderTrackShape(),
            ),

            child: Slider(
              value: _projectProgress,

              min: 0.0,

              max: 1.0,

              divisions: 100,

              onChanged: (value) {
                setState(() {
                  _projectProgress = value;
                });
              },
            ),
          ),

          // ==================================================
          // CURRENT PROGRESS
          // ==================================================

          Center(
            child: AnimatedSwitcher(
              duration:
              const Duration(milliseconds: 150),

              child: Text(
                '$percentage% Completed',

                key: ValueKey(percentage),

                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF6366F1),
                ),
              ),
            ),
          ),

          const SizedBox(height: 14),

          // ==================================================
          // BOTTOM LABELS
          // ==================================================

          const Padding(
            padding:
            EdgeInsets.symmetric(horizontal: 4),

            child: Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

              children: [
                Text(
                  '0%',

                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                Text(
                  'Started',

                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),

                Text(
                  '100%',

                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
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
  // STATUS CARD
  // ============================================================

  Widget _statusCard(String status) {
    final Color color =
    _getStatusColor(status);

    return _infoCard(
      child: Row(
        children: [
          Container(
            height: 45,
            width: 45,

            decoration: BoxDecoration(
              color: color.withOpacity(0.10),
              shape: BoxShape.circle,
            ),

            child: Icon(
              _getStatusIcon(status),
              color: color,
              size: 22,
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [
                const Text(
                  'Current Status',

                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  status,

                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),

            decoration: BoxDecoration(
              color: color.withOpacity(0.10),
              borderRadius:
              BorderRadius.circular(20),
            ),

            child: Row(
              children: [
                Container(
                  height: 7,
                  width: 7,

                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),

                const SizedBox(width: 5),

                Text(
                  'Active',

                  style: TextStyle(
                    fontSize: 11,
                    color: color,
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
  // STATUS COLOR
  // ============================================================

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return Colors.green;

      case 'in progress':
        return Colors.orange;

      case 'on hold':
        return Colors.red;

      case 'pending':
        return Colors.blue;

      default:
        return Colors.grey;
    }
  }

  // ============================================================
  // STATUS ICON
  // ============================================================

  IconData _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return Icons.check_circle_rounded;

      case 'in progress':
        return Icons.timelapse_rounded;

      case 'on hold':
        return Icons.pause_circle_rounded;

      case 'pending':
        return Icons.pending_actions_rounded;

      default:
        return Icons.info_rounded;
    }
  }
}