import 'package:flutter/material.dart';



import 'package:flutter/material.dart';

class MontlyYearlyLeadsWidgets extends StatelessWidget {
  final String title;

  final int totalLeads;
  final int followUpLeads;
  final int closedleads;
  final int finalprojectleads;

  const MontlyYearlyLeadsWidgets({
    super.key,
    required this.title,
    required this.totalLeads,
    required this.followUpLeads,
    required this.closedleads,
    required this.finalprojectleads,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(14),

        border: Border.all(
          color: Colors.blue.shade100,
          width: 0.8,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.08),
            blurRadius: 10,
            spreadRadius: 1,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [

          // =====================================================
          // TITLE
          // =====================================================

          Row(
            children: [
              Container(
                height: 32,
                width: 32,

                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(9),
                ),

                child: const Icon(
                  Icons.people_alt_outlined,
                  size: 18,
                  color: Colors.blue,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // =====================================================
          // STATS
          // =====================================================

          Row(
            children: [

              Expanded(
                child: _buildStat(
                  title: "Total",
                  value: totalLeads,
                ),
              ),

              _buildDivider(),

              Expanded(
                child: _buildStat(
                  title: "Follow Up",
                  value: followUpLeads,
                ),
              ),

              _buildDivider(),

              Expanded(
                child: _buildStat(
                  title: "Closed",
                  value: closedleads,
                ),
              ),

              _buildDivider(),

              Expanded(
                child: _buildStat(
                  title: "Project",
                  value: finalprojectleads,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat({
    required String title,
    required int value,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        Text(
          value.toString(),

          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),

        const SizedBox(height: 3),

        Text(
          title,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,

          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }


  Widget _buildDivider() {
    return Container(
      height: 30,
      width: 1,
      color: Colors.grey.shade200,
    );
  }
}



