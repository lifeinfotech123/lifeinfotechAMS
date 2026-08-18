import 'package:flutter/material.dart';

class DynamicTabBarDelegate extends SliverPersistentHeaderDelegate {
  final List<Tab> tabs;

  DynamicTabBarDelegate({required this.tabs});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF2F4F8), // Match background color
        boxShadow: [
          if (shrinkOffset > 0)
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
        ],
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        padding: const EdgeInsets.all(4),
        child: TabBar(
          isScrollable: true,
          physics: const BouncingScrollPhysics(),
          tabAlignment: TabAlignment.start,
          dividerColor: Colors.transparent,
          indicator: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: const Color(0xFF0052CC), // Professional Blue
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0052CC).withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.grey.shade600,
          labelStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.3,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
          tabs: tabs.map((tab) => Tab(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(tab.text ?? ''),
            ),
          )).toList(),
        ),
      ),
    );
  }

  @override
  double get maxExtent => 74; // Adjusted for new design

  @override
  double get minExtent => 74;

  @override
  bool shouldRebuild(covariant DynamicTabBarDelegate oldDelegate) {
    return oldDelegate.tabs.length != tabs.length || oldDelegate.tabs != tabs;
  }
}
