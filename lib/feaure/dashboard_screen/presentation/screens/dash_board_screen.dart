import 'package:flutter/material.dart';
import 'dart:math' as math;

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen>
    with TickerProviderStateMixin {
  late final AnimationController _headerController;
  late final AnimationController _cardsController;

  @override
  void initState() {
    super.initState();
    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
    _cardsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();
  }

  @override
  void dispose() {
    _headerController.dispose();
    _cardsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: Stack(
        children: [
          // Background ambient blobs
          Positioned(
            top: -80,
            right: -60,
            child: _AmbientBlob(color: Colors.blue.withOpacity(0.12), size: 280),
          ),
          Positioned(
            top: 300,
            left: -80,
            child: _AmbientBlob(color: Colors.purple.withOpacity(0.08), size: 220),
          ),
          Positioned(
            bottom: 200,
            right: -40,
            child: _AmbientBlob(color: Colors.teal.withOpacity(0.07), size: 200),
          ),

          // Main Content
          SafeArea(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                // ── Top Header ──
                SliverToBoxAdapter(child: _buildTopHeader()),

                // ── Leads Summary ──
                SliverToBoxAdapter(
                  child: _AnimatedSection(
                    delay: 0,
                    child: _buildSectionLabel(
                      'Leads Summary',
                      Icons.stacked_bar_chart_rounded,
                      Colors.blue,
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    delegate: SliverChildListDelegate([
                      const _AnimatedSection(
                        delay: 100,
                        child: _StatCard(
                          label: 'Total Leads',
                          value: '1,284',
                          subText: '+3% this week',
                          icon: Icons.groups_rounded,
                          color: Colors.blue,
                          glow: Color(0x262196F3),
                          isTrendUp: true,
                          sparkData: [0.3, 0.5, 0.4, 0.7, 0.6, 0.9, 1.0],
                        ),
                      ),
                      const _AnimatedSection(
                        delay: 150,
                        child: _StatCard(
                          label: 'Follow Up',
                          value: '342',
                          subText: '+8% this week',
                          icon: Icons.ring_volume_rounded,
                          color: Colors.orange,
                          glow: Color(0x26FF9800),
                          isTrendUp: true,
                          sparkData: [0.4, 0.6, 0.5, 0.8, 0.7, 0.85, 0.9],
                        ),
                      ),
                      const _AnimatedSection(
                        delay: 200,
                        child: _StatCard(
                          label: 'Final Leads',
                          value: '198',
                          subText: '-6% this week',
                          icon: Icons.assignment_turned_in_rounded,
                          color: Colors.green,
                          glow: Color(0x264CAF50),
                          isTrendUp: false,
                          sparkData: [0.9, 0.8, 0.7, 0.6, 0.65, 0.5, 0.45],
                        ),
                      ),
                      const _AnimatedSection(
                        delay: 250,
                        child: _StatCard(
                          label: 'Close Leads',
                          value: '87',
                          subText: '+9% this week',
                          icon: Icons.verified_rounded,
                          color: Colors.purple,
                          glow: Color(0x269C27B0),
                          isTrendUp: true,
                          sparkData: [0.2, 0.4, 0.5, 0.6, 0.75, 0.85, 1.0],
                        ),
                      ),
                    ]),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.25,
                    ),
                  ),
                ),

                // ── Attendance ──
                SliverToBoxAdapter(
                  child: _AnimatedSection(
                    delay: 300,
                    child: _buildSectionLabel(
                      'Attendance Report',
                      Icons.fact_check_rounded,
                      Colors.indigo,
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    delegate: SliverChildListDelegate([
                      const _AnimatedSection(
                        delay: 350,
                        child: _StatCard(
                          label: 'Working Days',
                          value: '22',
                          subText: '+3% this month',
                          icon: Icons.calendar_month_rounded,
                          color: Colors.indigo,
                          glow: Color(0x263F51B5),
                          isTrendUp: true,
                          sparkData: [0.5, 0.6, 0.7, 0.65, 0.8, 0.9, 0.85],
                        ),
                      ),
                      const _AnimatedSection(
                        delay: 400,
                        child: _StatCard(
                          label: 'Present',
                          value: '19',
                          subText: '+8% this month',
                          icon: Icons.how_to_reg_rounded,
                          color: Colors.teal,
                          glow: Color(0x26009688),
                          isTrendUp: true,
                          sparkData: [0.3, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0],
                        ),
                      ),
                      const _AnimatedSection(
                        delay: 450,
                        child: _StatCard(
                          label: 'Absent',
                          value: '3',
                          subText: '-6% this month',
                          icon: Icons.person_off_rounded,
                          color: Colors.red,
                          glow: Color(0x26F44336),
                          isTrendUp: false,
                          sparkData: [0.9, 0.7, 0.8, 0.6, 0.5, 0.4, 0.3],
                        ),
                      ),
                      const _AnimatedSection(
                        delay: 500,
                        child: _StatCard(
                          label: 'Attendance',
                          value: '86%',
                          subText: '+9% this month',
                          icon: Icons.donut_large_rounded,
                          color: Colors.cyan,
                          glow: Color(0x2600BCD4),
                          isTrendUp: true,
                          sparkData: [0.4, 0.5, 0.6, 0.75, 0.8, 0.85, 0.95],
                        ),
                      ),
                    ]),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.25,
                    ),
                  ),
                ),

                // ── General ──
                SliverToBoxAdapter(
                  child: _AnimatedSection(
                    delay: 550,
                    child: _buildSectionLabel(
                      'General',
                      Icons.grid_view_rounded,
                      Colors.brown,
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    delegate: SliverChildListDelegate([
                      const _AnimatedSection(
                        delay: 600,
                        child: _StatCard(
                          label: 'Leave Request',
                          value: '5',
                          subText: '+3% this week',
                          icon: Icons.beach_access_rounded,
                          color: Colors.brown,
                          glow: Color(0x26795548),
                          isTrendUp: true,
                          sparkData: [0.3, 0.4, 0.6, 0.5, 0.7, 0.8, 0.9],
                        ),
                      ),
                      const _AnimatedSection(
                        delay: 650,
                        child: _StatCard(
                          label: 'Complaints',
                          value: '2',
                          subText: '+8% this week',
                          icon: Icons.report_rounded,
                          color: Colors.deepOrange,
                          glow: Color(0x26FF5722),
                          isTrendUp: true,
                          sparkData: [0.2, 0.3, 0.5, 0.4, 0.6, 0.7, 0.8],
                        ),
                      ),
                      const _AnimatedSection(
                        delay: 700,
                        child: _StatCard(
                          label: 'Accessories',
                          value: '48',
                          subText: '-6% this week',
                          icon: Icons.inventory_2_rounded,
                          color: Color(0xFF64748B),
                          glow: Color(0x2664748B),
                          isTrendUp: false,
                          sparkData: [0.8, 0.7, 0.75, 0.6, 0.5, 0.55, 0.45],
                        ),
                      ),
                      const _AnimatedSection(
                        delay: 750,
                        child: _StatCard(
                          label: 'Your Docs',
                          value: 'View',
                          subText: 'Tap to explore',
                          icon: Icons.folder_shared_rounded,
                          color: Colors.pink,
                          glow: Color(0x26E91E63),
                          isTrendUp: true,
                          sparkData: [0.5, 0.6, 0.55, 0.7, 0.75, 0.8, 0.9],
                        ),
                      ),
                    ]),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.25,
                    ),
                  ),
                ),

                // ── Analytics Overview ──
                SliverToBoxAdapter(
                  child: _AnimatedSection(
                    delay: 800,
                    child: _buildSectionLabel(
                      'Analytics Overview',
                      Icons.insights_rounded,
                      Colors.green,
                    ),
                  ),
                ),
                const SliverToBoxAdapter(
                  child: _AnimatedSection(
                    delay: 850,
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: _BarChartWidget(),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(
                  child: _AnimatedSection(
                    delay: 900,
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: _WeeklyActivityWidget(),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 32)),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildTopHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Morning 👋',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF64748B),
                    letterSpacing: 0.3,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Dashboard',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1E293B),
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
            ),
            child: const Icon(Icons.notifications_outlined,
                color: Color(0xFF64748B), size: 22),
          ),
          const SizedBox(width: 10),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.blue, Colors.purple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(
              child: Text(
                'AK',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String title, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 14),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: color.withOpacity(0.25), width: 1),
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
              letterSpacing: -0.2,
            ),
          ),
          const Spacer(),
          Text(
            'See all',
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          Icon(Icons.chevron_right_rounded, size: 16, color: color),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: const Color(0xFFE2E8F0), width: 1)),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _NavItem(icon: Icons.grid_view_rounded, label: 'Home', active: true),
          _NavItem(icon: Icons.bar_chart_rounded, label: 'Reports'),
          _NavItem(icon: Icons.groups_rounded, label: 'Team'),
          _NavItem(icon: Icons.person_outline_rounded, label: 'Profile'),
        ],
      ),
    );
  }
}

// ─── Stat Card ───────────────────────────────────────────────────────────────
class _StatCard extends StatefulWidget {
  final String label;
  final String value;
  final String subText;
  final IconData icon;
  final Color color;
  final Color glow;
  final bool isTrendUp;
  final List<double> sparkData;

  const _StatCard({
    required this.label,
    required this.value,
    required this.subText,
    required this.icon,
    required this.color,
    required this.glow,
    required this.isTrendUp,
    required this.sparkData,
  });

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _sparkController;
  late final Animation<double> _sparkAnim;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _sparkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..forward();
    _sparkAnim = CurvedAnimation(
        parent: _sparkController, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _sparkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.08),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: widget.glow,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(widget.icon, size: 16, color: widget.color),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      color: widget.isTrendUp
                          ? Colors.green.withOpacity(0.12)
                          : Colors.red.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          widget.isTrendUp
                              ? Icons.arrow_upward_rounded
                              : Icons.arrow_downward_rounded,
                          size: 10,
                          color: widget.isTrendUp
                              ? Colors.green
                              : Colors.red,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          widget.subText.split('%').first.replaceAll('+', '').replaceAll('-', '').trim() + '%',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            color: widget.isTrendUp
                                ? Colors.green
                                : Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                widget.value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1E293B),
                  letterSpacing: -0.5,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                widget.label,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF64748B),
                ),
              ),
              const SizedBox(height: 8),
              // Sparkline
              AnimatedBuilder(
                animation: _sparkAnim,
                builder: (context, _) => CustomPaint(
                  size: const Size(double.infinity, 22),
                  painter: _SparklinePainter(
                    data: widget.sparkData,
                    color: widget.color,
                    progress: _sparkAnim.value,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Sparkline Painter ───────────────────────────────────────────────────────
class _SparklinePainter extends CustomPainter {
  final List<double> data;
  final Color color;
  final double progress;

  _SparklinePainter(
      {required this.data, required this.color, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [color.withOpacity(0.3), color.withOpacity(0.0)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();
    final fillPath = Path();

    final dx = size.width / (data.length - 1);
    final totalPoints = (data.length * progress).ceil();

    for (int i = 0; i < math.min(totalPoints, data.length); i++) {
      final x = i * dx;
      final y = size.height - (data[i] * size.height);

      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        final prevX = (i - 1) * dx;
        final prevY = size.height - (data[i - 1] * size.height);
        final cpX = (prevX + x) / 2;
        path.cubicTo(cpX, prevY, cpX, y, x, y);
        fillPath.cubicTo(cpX, prevY, cpX, y, x, y);
      }
    }

    final lastIdx = math.min(totalPoints, data.length) - 1;
    if (lastIdx >= 0) {
      final lastX = lastIdx * dx;
      fillPath.lineTo(lastX, size.height);
      fillPath.close();
    }

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_SparklinePainter old) =>
      old.progress != progress || old.color != color;
}

// ─── Bar Chart Widget ────────────────────────────────────────────────────────
class _BarChartWidget extends StatefulWidget {
  const _BarChartWidget();

  @override
  State<_BarChartWidget> createState() => _BarChartWidgetState();
}

class _BarChartWidgetState extends State<_BarChartWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _anim;

  final List<_BarData> data = [
    _BarData('Mon', 0.6, Colors.blue),
    _BarData('Tue', 0.85, Colors.purple),
    _BarData('Wed', 0.45, Colors.teal),
    _BarData('Thu', 0.9, Colors.green),
    _BarData('Fri', 0.7, Colors.orange),
    _BarData('Sat', 0.4, Colors.pink),
    _BarData('Sun', 0.55, Colors.cyan),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();
    _anim = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Weekly Leads',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'This Week',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.blue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          AnimatedBuilder(
            animation: _anim,
            builder: (context, _) {
              return SizedBox(
                height: 140,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: data.map((d) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              height: 110 * d.value * _anim.value,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    d.color.withOpacity(0.5),
                                    d.color,
                                  ],
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              d.label,
                              style: const TextStyle(
                                fontSize: 10,
                                color: Color(0xFF94A3B8),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _BarData {
  final String label;
  final double value;
  final Color color;
  _BarData(this.label, this.value, this.color);
}

// ─── Weekly Activity Chart ───────────────────────────────────────────────────
class _WeeklyActivityWidget extends StatefulWidget {
  const _WeeklyActivityWidget();

  @override
  State<_WeeklyActivityWidget> createState() => _WeeklyActivityWidgetState();
}

class _WeeklyActivityWidgetState extends State<_WeeklyActivityWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..forward();
    _anim = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  final List<double> line1 = [0.3, 0.55, 0.4, 0.75, 0.6, 0.9, 0.8];
  final List<double> line2 = [0.5, 0.35, 0.65, 0.5, 0.8, 0.6, 0.95];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Performance',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const Spacer(),
              const _LegendDot(color: Colors.blue, label: 'Leads'),
              const SizedBox(width: 12),
              const _LegendDot(color: Colors.green, label: 'Closed'),
            ],
          ),
          const SizedBox(height: 20),
          AnimatedBuilder(
            animation: _anim,
            builder: (context, _) => CustomPaint(
              size: const Size(double.infinity, 120),
              painter: _DualLinePainter(
                line1: line1,
                line2: line2,
                color1: Colors.blue,
                color2: Colors.green,
                progress: _anim.value,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                .map((d) => Text(
                      d,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF94A3B8),
                        fontWeight: FontWeight.w500,
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(label,
            style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF64748B),
                fontWeight: FontWeight.w500)),
      ],
    );
  }
}

class _DualLinePainter extends CustomPainter {
  final List<double> line1, line2;
  final Color color1, color2;
  final double progress;

  _DualLinePainter({
    required this.line1,
    required this.line2,
    required this.color1,
    required this.color2,
    required this.progress,
  });

  void _drawLine(Canvas canvas, Size size, List<double> data, Color color) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [color.withOpacity(0.2), color.withOpacity(0.0)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();
    final fillPath = Path();
    final dx = size.width / (data.length - 1);
    final totalPoints = (data.length * progress).ceil();

    for (int i = 0; i < math.min(totalPoints, data.length); i++) {
      final x = i * dx;
      final y = size.height - (data[i] * size.height);
      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        final px = (i - 1) * dx;
        final py = size.height - (data[i - 1] * size.height);
        final cpX = (px + x) / 2;
        path.cubicTo(cpX, py, cpX, y, x, y);
        fillPath.cubicTo(cpX, py, cpX, y, x, y);
      }
    }
    final lastIdx = math.min(totalPoints, data.length) - 1;
    if (lastIdx >= 0) {
      fillPath.lineTo(lastIdx * dx, size.height);
      fillPath.close();
    }
    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, paint);
  }

  @override
  void paint(Canvas canvas, Size size) {
    _drawLine(canvas, size, line1, color1);
    _drawLine(canvas, size, line2, color2);
  }

  @override
  bool shouldRepaint(_DualLinePainter old) => old.progress != progress;
}

// ─── Nav Item ────────────────────────────────────────────────────────────────
class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;

  const _NavItem(
      {required this.icon, required this.label, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: active ? Colors.blue.withOpacity(0.15) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            size: 22,
            color: active ? Colors.blue : const Color(0xFF94A3B8),
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            color: active ? Colors.blue : const Color(0xFF94A3B8),
          ),
        ),
      ],
    );
  }
}

// ─── Ambient Blob ────────────────────────────────────────────────────────────
class _AmbientBlob extends StatelessWidget {
  final Color color;
  final double size;
  const _AmbientBlob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

// ─── Animated Section ───────────────────────────────────────────────────────
class _AnimatedSection extends StatefulWidget {
  final Widget child;
  final int delay;

  const _AnimatedSection({required this.child, this.delay = 0});

  @override
  State<_AnimatedSection> createState() => _AnimatedSectionState();
}

class _AnimatedSectionState extends State<_AnimatedSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _opacity = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _slide = Tween(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}
