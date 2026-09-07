import 'package:flutter/material.dart';

class StudentCourseScreen extends StatefulWidget {
  const StudentCourseScreen({super.key});

  @override
  State<StudentCourseScreen> createState() => _StudentCourseScreenState();
}

class _StudentCourseScreenState extends State<StudentCourseScreen> {
  final TextEditingController searchController = TextEditingController();

  String selectedModule = "All Sub Courses / Modules";
  String selectedShow = "10";

  final List<String> modules = [
    "All Sub Courses / Modules",
    "Computer Basics",
    "MS Word",
    "MS Excel",
    "PowerPoint",
    "Internet",
  ];

  final List<String> showItems = [
    "10",
    "25",
    "50",
    "100",
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isMobile = constraints.maxWidth < 700;

            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(isMobile ? 12 : 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // =====================================================
                    // HEADER
                    // =====================================================
                    _buildHeader(context, isMobile),

                    const SizedBox(height: 24),

                    // =====================================================
                    // SEARCH / FILTER CARD
                    // =====================================================
                    _buildFilterCard(isMobile),

                    const SizedBox(height: 30),

                    // =====================================================
                    // TABLE
                    // =====================================================
                    _buildStudyMaterialTable(isMobile),

                    const SizedBox(height: 0),

                    // =====================================================
                    // FOOTER
                    // =====================================================
                    _buildFooter(isMobile),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ===============================================================
  // HEADER
  // ===============================================================

  Widget _buildHeader(BuildContext context, bool isMobile) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // Left side
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(
                      Icons.menu_book_outlined,
                      color: Color(0xFF1684D8),
                      size: 30,
                    ),
                  ),

                  const SizedBox(width: 8),

                  Flexible(
                    child: Text(
                      "Study Materials",
                      style: TextStyle(
                        fontSize: isMobile ? 24 : 28,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF3D5D7D),
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 3),

              RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: "Course: ",
                      style: TextStyle(
                        color: Color(0xFF70809A),
                        fontSize: 15,
                      ),
                    ),
                    TextSpan(
                      text: "Basic Computer",
                      style: TextStyle(
                        color: Color(0xFF087ED3),
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 10),

        // Dashboard Button
        OutlinedButton.icon(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back,
            size: 18,
            color: Color(0xFF53657B),
          ),
          label: const Text(
            "Dashboard",
            style: TextStyle(
              color: Color(0xFF53657B),
              fontSize: 15,
            ),
          ),
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 10 : 14,
              vertical: 10,
            ),
            side: const BorderSide(
              color: Color(0xFFD3DCE8),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            backgroundColor: Colors.transparent,
          ),
        ),
      ],
    );
  }

  // ===============================================================
  // FILTER CARD
  // ===============================================================

  Widget _buildFilterCard(bool isMobile) {
    if (isMobile) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            _buildSearchBox(),
            const SizedBox(height: 12),
            _buildModuleDropdown(),
            const SizedBox(height: 12),
            _buildShowDropdown(),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [

          // Search
          Expanded(
            flex: 5,
            child: _buildSearchBox(),
          ),

          const SizedBox(width: 10),

          // Module
          Expanded(
            flex: 4,
            child: _buildModuleDropdown(),
          ),

          const SizedBox(width: 25),

          // Show
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Show:",
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF75849A),
                ),
              ),
              const SizedBox(width: 7),
              SizedBox(
                width: 88,
                child: _buildShowDropdown(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ===============================================================
  // SEARCH BOX
  // ===============================================================

  Widget _buildSearchBox() {
    return Container(
      height: 38,
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFFCBD6E5),
        ),
        borderRadius: BorderRadius.circular(5),
        color: Colors.white,
      ),
      child: Row(
        children: [

          Container(
            width: 37,
            height: double.infinity,
            decoration: const BoxDecoration(
              border: Border(
                right: BorderSide(
                  color: Color(0xFFCBD6E5),
                ),
              ),
            ),
            child: const Icon(
              Icons.search,
              size: 20,
              color: Color(0xFF58718D),
            ),
          ),

          Expanded(
            child: TextField(
              controller: searchController,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF52657D),
              ),
              decoration: const InputDecoration(
                hintText: "Search Title, Notes, Sub Course...",
                hintStyle: TextStyle(
                  color: Color(0xFF8A9AB0),
                  fontSize: 14,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 9,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===============================================================
  // MODULE DROPDOWN
  // ===============================================================

  Widget _buildModuleDropdown() {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFFCBD6E5),
        ),
        borderRadius: BorderRadius.circular(5),
        color: Colors.white,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedModule,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: Color(0xFF29435F),
          ),
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF344A63),
          ),
          items: modules.map((module) {
            return DropdownMenuItem<String>(
              value: module,
              child: Text(module),
            );
          }).toList(),
          onChanged: (value) {
            if (value == null) return;

            setState(() {
              selectedModule = value;
            });
          },
        ),
      ),
    );
  }

  // ===============================================================
  // SHOW DROPDOWN
  // ===============================================================

  Widget _buildShowDropdown() {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFFCBD6E5),
        ),
        borderRadius: BorderRadius.circular(5),
        color: Colors.white,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedShow,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: Color(0xFF29435F),
            size: 20,
          ),
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF344A63),
          ),
          items: showItems.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            );
          }).toList(),
          onChanged: (value) {
            if (value == null) return;

            setState(() {
              selectedShow = value;
            });
          },
        ),
      ),
    );
  }

  // ===============================================================
  // TABLE
  // ===============================================================

  Widget _buildStudyMaterialTable(bool isMobile) {
    if (isMobile) {
      return _buildMobileTable();
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFFD6DFEA),
        ),
      ),
      child: Column(
        children: [

          // ---------------------------------------------------------
          // TABLE HEADER
          // ---------------------------------------------------------

          Container(
            height: 50,
            color: const Color(0xFF348ED0),
            child: const Row(
              children: [

                _TableHeader(
                  title: "S.No.",
                  flex: 1,
                ),

                _TableHeader(
                  title: "Sub Course / Module",
                  flex: 4,
                ),

                _TableHeader(
                  title: "Title",
                  flex: 4,
                ),

                _TableHeader(
                  title: "Notes",
                  flex: 4,
                ),

                _TableHeader(
                  title: "PDF",
                  flex: 2,
                  center: true,
                ),

                _TableHeader(
                  title: "Video",
                  flex: 2,
                  center: true,
                ),

                _TableHeader(
                  title: "Action",
                  flex: 3,
                  center: true,
                ),
              ],
            ),
          ),

          // ---------------------------------------------------------
          // EMPTY STATE
          // ---------------------------------------------------------

          Container(
            height: 254,
            color: const Color(0xFFF7FAFE),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Container(
                    width: 44,
                    height: 48,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xFFD4DFEC),
                        width: 3,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.close,
                        size: 19,
                        color: Color(0xFFD4DFEC),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "No Study Materials Available",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF4C6077),
                    ),
                  ),

                  const SizedBox(height: 7),

                  const Text(
                    "Study materials for your enrolled course will be displayed here as they are uploaded.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: Color(0xFF8292A8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===============================================================
  // MOBILE TABLE
  // ===============================================================

  Widget _buildMobileTable() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFFD6DFEA),
        ),
      ),
      child: Column(
        children: [

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            color: const Color(0xFF348ED0),
            child: const Text(
              "Study Materials",
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          Container(
            height: 280,
            color: const Color(0xFFF7FAFE),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Container(
                      width: 44,
                      height: 48,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xFFD4DFEC),
                          width: 3,
                        ),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(
                        Icons.close,
                        size: 19,
                        color: Color(0xFFD4DFEC),
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      "No Study Materials Available",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF4C6077),
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Study materials for your enrolled course will be displayed here as they are uploaded.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF8292A8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===============================================================
  // FOOTER
  // ===============================================================

  Widget _buildFooter(bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 8 : 15,
        vertical: 14,
      ),
      child: isMobile
          ? const Column(
        children: [
          Text(
            "© LifeInfo Office 2026",
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF506783),
            ),
          ),
          SizedBox(height: 10),
          Text(
            "</> Developed by Life Infotech",
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF506783),
            ),
          ),
        ],
      )
          : const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "© LifeInfo Office 2026",
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF506783),
            ),
          ),
          Text(
            "</> Developed by Life Infotech",
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF506783),
            ),
          ),
        ],
      ),
    );
  }
}

// ===============================================================
// TABLE HEADER WIDGET
// ===============================================================

class _TableHeader extends StatelessWidget {
  final String title;
  final int flex;
  final bool center;

  const _TableHeader({
    required this.title,
    required this.flex,
    this.center = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Align(
          alignment:
          center ? Alignment.center : Alignment.centerLeft,
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
///  Amrita Kumari

