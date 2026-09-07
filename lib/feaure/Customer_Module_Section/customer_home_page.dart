import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/banner_widget.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/social_media_wigets.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/common_home_widgets.dart';
import 'package:lifeinfotech_ams/resources/ImageAssets/ImageAssets.dart';

class CustomerHomePage extends StatefulWidget {
  const CustomerHomePage({super.key});

  @override
  State<CustomerHomePage> createState() => _CustomerHomePageState();
}


class _CustomerHomePageState extends State<CustomerHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F8),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0D47A1),
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Image.asset(
                ImageAssets.applogo,
                height: 24,
                width: 24,
              ),
            ),

            const SizedBox(width: 10),

            const Text(
              "Customer Dashboard",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.local_offer_outlined,
              color: Colors.white,
            ),
          ),

          const SizedBox(width: 8),

          const CircleAvatar(
            radius: 16,
            backgroundImage: NetworkImage(
              'https://i.pravatar.cc/150?img=12',
            ),
          ),

          const SizedBox(width: 16),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // BANNER
            const BannerWidget(),

            const SizedBox(height: 16),

            // UPCOMING HOLIDAYS
            _buildUpcomingHolidaysCard(),

            const SizedBox(height: 20),

            // STATUS CARDS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,

                childAspectRatio: 1.5,

                children: [
                  _buildStatusCard(
                    title: "TOTAL\nPROJECTS",
                    value: "1",
                    icon: Icons.folder_open,
                    color: const Color(0xFF4A90E2),
                  ),

                  _buildStatusCard(
                    title: "COMPLETED\nPROJECTS",
                    value: "0",
                    icon: Icons.check_circle_outline,
                    color: const Color(0xFF50C878),
                  ),

                  _buildStatusCard(
                    title: "IN PROGRESS\nPROJECTS",
                    value: "0",
                    icon: Icons.settings_outlined,
                    color: const Color(0xFF4DB6AC),
                  ),

                  _buildStatusCard(
                    title: "PENDING\nPROJECTS",
                    value: "0",
                    icon: Icons.hourglass_empty,
                    color: const Color(0xFFFFD700),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // MY PROJECTS
            _buildMyProjectsSection(),

            const SizedBox(height: 24),

            // SPECIAL OFFERS
            _buildSpecialOffersSection(),

            const SizedBox(height: 20),

            // TODAY POSTS
            SectionHeader(
              title: "Today's Social Media Posts 📱",
              icon: Icons.calendar_today,
              trailing: TextButton(
                onPressed: () {},
                child: const Text("View All Today Posts"),
              ),
            ),

            _buildEmptyPlaceholder(
              icon: Icons.close_fullscreen_outlined,
              message: "No posts available for today.",
            ),

            // PREVIOUS POSTS
            SectionHeader(
              title: "Previous Social Media Posts 📜",
              icon: Icons.history,
              trailing: TextButton(
                onPressed: () {},
                child: const Text("View All Previous Posts"),
              ),
            ),

            const SocialMediaWigets(
              profileImageUrl: '',
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // UPCOMING HOLIDAYS
  // ============================================================

  Widget _buildUpcomingHolidaysCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(16),

            child: Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

              children: [

                const Row(
                  children: [

                    Icon(
                      Icons.favorite_border,
                      color: Colors.pinkAccent,
                      size: 20,
                    ),

                    SizedBox(width: 8),

                    Text(
                      "Upcoming Holidays 🎉",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF424B5A),
                      ),
                    ),
                  ],
                ),

                TextButton(
                  onPressed: () {},

                  style: TextButton.styleFrom(
                    backgroundColor: Colors.pink.shade50,
                    foregroundColor: Colors.pinkAccent,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  child: const Text(
                    "View All Holidays",
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          _buildEmptyPlaceholder(
            icon: Icons.sentiment_satisfied_alt,
            message: "No upcoming holidays.",
          ),
        ],
      ),
    );
  }

  // ============================================================
  // STATUS CARD
  // ============================================================

  Widget _buildStatusCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),

        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Stack(
        children: [

          Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

            children: [

              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),

          Positioned(
            right: 0,
            top: 0,
            bottom: 0,

            child: Center(
              child: Container(
                padding: const EdgeInsets.all(8),

                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10),
                ),

                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // MY PROJECTS
  // ============================================================

  Widget _buildMyProjectsSection() {
    return Column(
      children: [

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),

          child: Row(
            children: [

              const Icon(
                Icons.dashboard_outlined,
                color: Colors.blueAccent,
              ),

              const SizedBox(width: 8),

              const Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(
                      "My Projects",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A237E),
                      ),
                    ),

                    Text(
                      "Showing all projects assigned to your account",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              // SEARCH
              Expanded(
                child: Container(
                  height: 40,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.circular(20),

                    border: Border.all(
                      color: Colors.grey.shade200,
                    ),
                  ),

                  child: const TextField(
                    decoration: InputDecoration(
                      hintText: "Search projects...",

                      hintStyle: TextStyle(
                        fontSize: 12,
                      ),

                      prefixIcon: Icon(
                        Icons.search,
                        size: 18,
                      ),

                      border: InputBorder.none,

                      contentPadding:
                      EdgeInsets.symmetric(
                        vertical: 10,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // PROJECT CARD
        Container(
          margin:
          const EdgeInsets.symmetric(horizontal: 16),

          padding: const EdgeInsets.all(16),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
            BorderRadius.circular(16),

            border: Border.all(
              color: Colors.grey.shade200,
            ),
          ),

          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              Row(
                children: [

                  Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius:
                      BorderRadius.circular(8),
                    ),

                    child: const Text(
                      "#PRJ-0009",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  Expanded(
                    child: Container(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius:
                        BorderRadius.circular(8),
                      ),

                      child: const Text(
                        "Payment-pending-client-close",
                        overflow:
                        TextOverflow.ellipsis,

                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              const Text(
                "cbkevmotors.co...",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0D47A1),
                ),
              ),

              const SizedBox(height: 4),

              Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 2,
                ),

                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius:
                  BorderRadius.circular(4),

                  border: Border.all(
                    color: Colors.blue.shade100,
                  ),
                ),

                child: const Text(
                  "Website Development",
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.blue,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ============================================================
  // SPECIAL OFFERS
  // ============================================================

  Widget _buildSpecialOffersSection() {
    return Column(
      children: [
        // Offer Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 5,
                        )
                      ],
                    ),
                    child: const Icon(
                      Icons.percent,
                      color: Color(0xFF5D6B82),
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Special Offers & Deals",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E3A59),
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            "Dashboard",
                            style: TextStyle(
                              color: Colors.grey.shade400,
                              fontSize: 12,
                            ),
                          ),
                          Icon(
                            Icons.chevron_right,
                            size: 14,
                            color: Colors.grey.shade400,
                          ),
                          Text(
                            "Offers",
                            style: TextStyle(
                              color: Colors.grey.shade400,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              // Search Box for Offers
              Container(
                width: 120,
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search...",
                    hintStyle: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 11,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.grey.shade400,
                      size: 16,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Offers Empty Card
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F4FF),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(
                    Icons.percent,
                    color: Color(0xFF3498DB),
                    size: 30,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "No Active Offers Available",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E3A59),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "There are currently no active promotional offers or deals listed. Please check back again soon!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade500,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3498DB),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "View All Offers",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ============================================================
  // EMPTY PLACEHOLDER
  // ============================================================

  Widget _buildEmptyPlaceholder({
    required IconData icon,
    required String message,
  }) {
    return Container(
      padding: const EdgeInsets.all(30),

      width: double.infinity,

      child: Column(
        children: [
          Icon(
            icon,
            size: 40,
            color: Colors.grey.shade300,
          ),

          const SizedBox(height: 12),

          Text(
            message,
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}