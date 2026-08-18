import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {
  final String totalProjects;
  final String projects;
  final String projectsIcons;

  final String totalCompletedProjects;
  final String completedProjects;
  final String completedProjectsIcons;

  final String totalProgressProjects;
  final String progressProjects;
  final String totalprogressProjectsIcons;

  const StatCard({
    Key? key,
    required this.totalProjects,
    required this.projects,
    required this.projectsIcons,
    required this.totalCompletedProjects,
    required this.completedProjects,
    required this.completedProjectsIcons,
    required this.totalProgressProjects,
    required this.progressProjects,
    required this.totalprogressProjectsIcons,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFF0D9E8),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1A237E).withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // ==========================================================
          // TOTAL
          // ==========================================================

          _statItem(
            iconPath: projectsIcons,
            value: totalProjects,
            label: projects,
            gradientColors: const [
              Color(0xFF42A5F5),
              Color(0xFF1E88E5),
            ],
          ),

          _miniDivider(),

          // ==========================================================
          // COMPLETED / CONVERTED
          // ==========================================================

          _statItem(
            iconPath: completedProjectsIcons,
            value: totalCompletedProjects,
            label: completedProjects,
            gradientColors: const [
              Color(0xFF66BB6A),
              Color(0xFF43A047),
            ],
          ),

          _miniDivider(),

          // ==========================================================
          // PROGRESS / FOLLOW UP
          // ==========================================================

          _statItem(
            iconPath: totalprogressProjectsIcons,
            value: totalProgressProjects,
            label: progressProjects,
            gradientColors: const [
              Color(0xFFFFA726),
              Color(0xFFFB8C00),
            ],
          ),
        ],
      ),
    );
  }

  // ================================================================
  // STAT ITEM
  // NAME TOP
  // ICON + NUMBER BELOW
  // ================================================================

  Widget _statItem({
    required String iconPath,
    required String value,
    required String label,
    required List<Color> gradientColors,
  }) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ==========================================================
          // LABEL / NAME
          // ==========================================================

          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF374151),
              fontWeight: FontWeight.w700,
              letterSpacing: 0.1,
            ),
          ),

          const SizedBox(height: 8),

          // ==========================================================
          // ICON + NUMBER
          // ==========================================================

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ICON
              Container(
                width: 34,
                height: 34,
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      gradientColors[0].withOpacity(0.15),
                      gradientColors[1].withOpacity(0.05),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Image.asset(
                  iconPath,
                  width: 19,
                  height: 19,
                  fit: BoxFit.contain,
                  color: gradientColors[1],
                ),
              ),

              // GAP BETWEEN ICON AND 0
              const SizedBox(width: 9),

              // NUMBER
              Text(
                value,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                  color: gradientColors[1],
                  height: 1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ================================================================
  // DIVIDER
  // ================================================================

  Widget _miniDivider() {
    return Container(
      width: 1,
      height: 48,
      margin: const EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.grey.shade300,
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}