import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lifeinfotech_ams/feaure/auth/logics/auth_bloc.dart';
import 'package:lifeinfotech_ams/feaure/auth/logics/auth_event.dart';
import 'package:lifeinfotech_ams/feaure/auth/logics/auth_state.dart';
import 'package:lifeinfotech_ams/feaure/birthday/presentation/screen/birthday_screen.dart';
import 'package:lifeinfotech_ams/feaure/birthday/presentation/widget/birthday_list_widget.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/screens/all_task_screen.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/screens/checkin_checkout_screen.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/home_screen_header.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/my_current_project_widget.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/my_punch_in_widget.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/stats_card_widget.dart';
import 'package:lifeinfotech_ams/resources/ImageAssets/ImageAssets.dart';
import 'package:lifeinfotech_ams/widgets/custom_drawer.dart';

// Refactored widgets
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/common_home_widgets.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/dynamic_tab_bar_delegate.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/tab_bar/lead_tab_widgets.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/project_tab_widgets.dart';
import '../../../telecaller/logics/lead_bloc.dart';
import '../../../telecaller/logics/lead_event.dart';
import '../../../telecaller/logics/lead_state.dart';
import '../../../telecaller/presentation/screens/add_new_leads_screen.dart';
import '../../../telecaller/presentation/screens/telecaller_leads_screen.dart';
import '../../logics/announcement_bloc.dart';
import '../../logics/announcement_event.dart';
import '../../logics/awards_bloc.dart';
import '../../logics/awards_event.dart';
import '../widget/home_widgets/awards_widget.dart';
import '../widget/home_widgets/banner_widget.dart';
import '../widget/home_widgets/latest_announcement_widget.dart';
import '../widget/home_widgets/montly_yearly_leads_widgets.dart';
import '../widget/home_widgets/social_media_wigets.dart';
import '../../logics/social_media_bloc.dart';
import '../../logics/social_media_event.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ==========================================================
  // AWARDS SCROLL CONTROLLER
  // ==========================================================

  final ScrollController _awardsScrollController = ScrollController();

  // ==========================================================
  // INIT STATE
  // ==========================================================

  @override
  void initState() {
    super.initState();

    context.read<AuthBloc>().add(GetProfileEvent());

    context.read<LeadBloc>().add(GetMonthlyLeadsEvent());

    context.read<LeadBloc>().add(GetYearlyLeadsEvent());

    context.read<SocialMediaBloc>().add(GetSocialMediaEvent());

    context.read<AnnouncementBloc>().add(FetchAnnouncementsEvent());

    // ========================================================
    // FETCH AWARDS
    // ========================================================

    context.read<AwardsBloc>().add(FetchAwardsEvent(page: 1));
  }

  // ==========================================================
  // DISPOSE
  // ==========================================================

  @override
  void dispose() {
    _awardsScrollController.dispose();
    super.dispose();
  }

  // ==========================================================
  // ROLE NAME
  // ==========================================================

  String _getRoleName(AuthState state) {
    if (state is AuthProfileSuccess) {
      final roles = state.profileResponse.data?.roles;

      if (roles != null && roles.isNotEmpty) {
        return roles.first.name ?? '';
      }
    }

    return '';
  }

  // ==========================================================
  // ROLE CHECK
  // ==========================================================

  bool _isTelecaller(String role) {
    return role.toLowerCase().contains('telecaller');
  }

  bool _isDeveloper(String role) {
    return role.toLowerCase().contains('developer');
  }

  // ==========================================================
  // TABS
  // ==========================================================

  List<Tab> _getTabs(String role) {
    if (_isTelecaller(role)) {
      return const [
        Tab(text: 'All Leads'),
        Tab(text: 'Today Leads'),
        Tab(text: 'Closed'),
        Tab(text: 'Follow Up'),
      ];
    }

    return const [
      Tab(text: 'All Projects'),
      Tab(text: 'Pending'),
      Tab(text: 'Completed'),
    ];
  }

  // ==========================================================
  // TAB VIEWS
  // ==========================================================

  List<Widget> _getTabViews(String role) {
    if (_isTelecaller(role)) {
      return const [
        AllLeadsTabList(limit: 5),
        TodayLeadsTabList(limit: 5),
        ClosedLeadsTabList(limit: 5),
        FollowUpLeadsTabList(limit: 5),
      ];
    }

    return const [
      AllProjectsTabList(limit: 5),
      PendingProjectsTabList(limit: 5),
      CompletedProjectsTabList(limit: 5),
    ];
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        final roleName = _getRoleName(authState);

        final tabs = _getTabs(roleName);

        String profileImageUrl = 'https://i.pravatar.cc/150?img=12';
        if (authState is AuthProfileSuccess) {
          profileImageUrl = authState.profileResponse.data?.profilePicture ??
              'https://i.pravatar.cc/150?img=12';
        }
        final isTele = _isTelecaller(roleName);

        return DefaultTabController(
          length: tabs.length,
          child: Scaffold(
            drawer: const CustomDrawer(),

            backgroundColor: const Color(0xFFF2F4F8),

            body: NestedScrollView(
              headerSliverBuilder: (
                BuildContext context,
                bool innerBoxIsScrolled,
              ) {
                return [
                  // ==================================================
                  // MAIN HOME CONTENT
                  // ==================================================
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        // =================================================
                        // HOME HEADER
                        // =================================================
                        Builder(
                          builder: (context) {
                            String userName = 'Loading...';

                            String designation = 'Please wait';

                            String empId = 'wait';

                            String profileImageUrl =
                                'https://i.pravatar.cc/150?img=12';

                            if (authState is AuthProfileSuccess) {
                              final user = authState.profileResponse.data;

                              userName = user?.name ?? 'Guest User';

                              designation =
                                  user?.designation?.name ?? 'Employee';

                              empId = user?.userEid?.toString() ?? 'Employee';

                              profileImageUrl =
                                  user?.profilePicture ??
                                  'https://i.pravatar.cc/150?img=12';
                            } else if (authState is AuthFailure) {
                              userName = 'Error';

                              designation = 'Failed to load data';
                            }

                            return HomeScreenHeader(
                              userName: userName,
                              designation: designation,
                              profileImageUrl: profileImageUrl,
                              empId: empId,
                            );
                          },
                        ),

                        // =================================================
                        // CONTENT
                        // =================================================
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // ===========================================
                              // TODAY ATTENDANCE
                              // ===========================================
                              const SectionHeader(
                                title: 'TODAY ATTENDANCE',
                                icon: Icons.timer_outlined,
                              ),

                              InkWell(
                                onTap: () {
                                  Get.to(() => CheckinCheckoutScreen());
                                },
                                child: const MyPunchInWidget(),
                              ),

                              // =================================================
                              // STAT CARD (Total Leads)
                              // =================================================
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: const Color(0xFF0052CC),
                                    width: 0.5,
                                  ),
                                ),
                                child: BlocBuilder<LeadBloc, LeadState>(
                                  buildWhen:
                                      (previous, current) =>
                                          current is MonthlyLeadsSuccess ||
                                          current is MonthlyLeadsLoading,
                                  builder: (context, state) {
                                    String totalLeads = '0';

                                    String convertedLeads = '0';

                                    String followUpLeads = '0';

                                    if (state is MonthlyLeadsSuccess) {
                                      totalLeads =
                                          state.response.totals?.totalLeads
                                              ?.toString() ??
                                          '0';

                                      convertedLeads =
                                          state
                                              .response
                                              .totals
                                              ?.totalFinalProjects
                                              ?.toString() ??
                                          '0';

                                      followUpLeads =
                                          state.response.totals?.totalFollowUps
                                              ?.toString() ??
                                          '0';
                                    }

                                    if (_isTelecaller(roleName)) {
                                      return StatCard(
                                        totalProjects: totalLeads,
                                        projects: 'Total Leads',
                                        projectsIcons: ImageAssets.totalwork,
                                        totalCompletedProjects: convertedLeads,
                                        completedProjects: 'Converted',
                                        completedProjectsIcons:
                                            ImageAssets.workdone,
                                        totalProgressProjects: followUpLeads,
                                        progressProjects: 'Follow Up',
                                        totalprogressProjectsIcons:
                                            ImageAssets.workiprogress,
                                      );
                                    }

                                    return const StatCard(
                                      totalProjects: '0',
                                      projects: 'Total',
                                      projectsIcons: ImageAssets.totalwork,
                                      totalCompletedProjects: '0',
                                      completedProjects: 'Completed',
                                      completedProjectsIcons:
                                          ImageAssets.workdone,
                                      totalProgressProjects: '0',
                                      progressProjects: 'In Progress',
                                      totalprogressProjectsIcons:
                                          ImageAssets.workiprogress,
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 16),

                              // ===========================================
                              // BANNER
                              // ===========================================
                              BannerWidget(),
                              if (isTele) ...[
                                const SectionHeader(
                                  title: 'TELECALLER',
                                  icon: Icons.support_agent,
                                  // color: Color(0xFF48197A),
                                ),
                                _actionRow(
                                  InkWell(
                                    onTap: () => Get.to(() => const AddNewLeadsScreen()),
                                    child: const ActionPill(
                                        icon: Icons.add,
                                        title: 'Add New Leads',
                                        color: Color(0xFF48197A)),
                                  ),
                                  InkWell(
                                    onTap: () => Get.to(() => const TelecallerLeadsScreen()),
                                    child: const ActionPill(
                                        icon: Icons.list,
                                        title: 'All Leads',
                                        color: Color(0xFF6DA609)),
                                  ),
                                ),
                              ],
                              // ===========================================
                              // CURRENT LEADS / PROJECTS
                              // ===========================================
                              if (_isTelecaller(roleName)) ...[
                                const SectionHeader(
                                  title: 'CURRENT LEADS',
                                  icon: Icons.phone_callback_rounded,
                                ),

                                MyCurrentProjectWidget(
                                  role: roleName,
                                  onpress: () {},
                                ),
                              ] else ...[
                                const SectionHeader(
                                  title: 'CURRENT PROJECTS',
                                  icon: Icons.assignment_outlined,
                                ),

                                MyCurrentProjectWidget(
                                  role: roleName,
                                  onpress: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const AllTaskScreen(),
                                      ),
                                    );
                                  },
                                ),
                              ],

                              // ===========================================
                              // MONTHLY LEADS
                              // ===========================================
                              if (_isTelecaller(roleName)) ...[
                                const SectionHeader(
                                  title: 'Monthly Leads',
                                  icon: Icons.calendar_month,
                                ),

                                // =========================================================
                                // MONTHLY LEADS
                                // =========================================================

                                BlocBuilder<LeadBloc, LeadState>(
                                  buildWhen: (previous, current) =>
                                  current is MonthlyLeadsLoading ||
                                      current is MonthlyLeadsSuccess ||
                                      (current is LeadFailure &&
                                          previous is MonthlyLeadsLoading),

                                  builder: (context, state) {
                                    // =====================================================
                                    // LOADING
                                    // =====================================================

                                    if (state is MonthlyLeadsLoading) {
                                      return const SizedBox(
                                        height: 120,
                                        child: Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                      );
                                    }

                                    // =====================================================
                                    // SUCCESS
                                    // =====================================================

                                    if (state is MonthlyLeadsSuccess) {
                                      final monthList = List.of(
                                        state.response.months ?? [],
                                      );

                                      // ===================================================
                                      // EMPTY DATA
                                      // ===================================================

                                      if (monthList.isEmpty) {
                                        return const SizedBox(
                                          height: 120,
                                          child: Center(
                                            child: Text(
                                              "No monthly leads found",
                                              style: TextStyle(
                                                color: Colors.grey,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                        );
                                      }

                                      // ===================================================
                                      // MONTH NAMES
                                      // ===================================================

                                      const monthNames = [
                                        'January',
                                        'February',
                                        'March',
                                        'April',
                                        'May',
                                        'June',
                                        'July',
                                        'August',
                                        'September',
                                        'October',
                                        'November',
                                        'December',
                                      ];

                                      // ===================================================
                                      // GET MONTH NUMBER
                                      // ===================================================

                                      int getMonthNumber(String name) {
                                        final index = monthNames.indexWhere(
                                              (month) =>
                                          month.toLowerCase() ==
                                              name.trim().toLowerCase(),
                                        );

                                        return index == -1 ? 0 : index + 1;
                                      }

                                      // ===================================================
                                      // REVERSE MONTH ORDER
                                      //
                                      // December
                                      // November
                                      // October
                                      // September
                                      // August
                                      // July
                                      // June
                                      // May
                                      // April
                                      // March
                                      // February
                                      // January
                                      // ===================================================

                                      monthList.sort((a, b) {
                                        final aMonth = getMonthNumber(
                                          a.monthName ?? '',
                                        );

                                        final bMonth = getMonthNumber(
                                          b.monthName ?? '',
                                        );

                                        return bMonth.compareTo(aMonth);
                                      });

                                      // ===================================================
                                      // MONTHLY LEADS LIST
                                      // ===================================================

                                      return SizedBox(
                                        height: 120,
                                        child: ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemCount: monthList.length,
                                          itemBuilder: (context, index) {
                                            final month = monthList[index];

                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                right: 8,
                                              ),
                                              child: MontlyYearlyLeadsWidgets(
                                                title: month.monthName ?? "Unknown",

                                                totalLeads:
                                                month.totalLeads ?? 0,

                                                followUpLeads:
                                                month.followUpLeads ?? 0,

                                                closedleads:
                                                month.closedLeads ?? 0,

                                                finalprojectleads:
                                                month.finalProjectLeads ?? 0,
                                              ),
                                            );
                                          },
                                        ),
                                      );
                                    }

                                    // =====================================================
                                    // DEFAULT
                                    // =====================================================

                                    return const SizedBox(
                                      height: 120,
                                    );
                                  },
                                ),

                                // =========================================
                                // YEARLY LEADS
                                // =========================================
                                const SectionHeader(
                                  title: "Yearly Leads",
                                  icon: Icons.calendar_month,
                                ),

                                BlocBuilder<LeadBloc, LeadState>(
                                  buildWhen:
                                      (previous, current) =>
                                          current is YearlyLeadsLoading ||
                                          current is YearlyLeadsSuccess ||
                                          (current is LeadFailure &&
                                              previous is YearlyLeadsLoading),
                                  builder: (context, state) {
                                    if (state is YearlyLeadsLoading) {
                                      return const SizedBox(
                                        height: 120,
                                        child: Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                      );
                                    }

                                    if (state is YearlyLeadsSuccess) {
                                      final yearList =
                                          state.response.years ?? [];

                                      if (yearList.isEmpty) {
                                        return const SizedBox(
                                          height: 120,
                                          child: Center(
                                            child: Text(
                                              "No yearly leads found",
                                              style: TextStyle(
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ),
                                        );
                                      }

                                      return SizedBox(
                                        height: 120,
                                        child: ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemCount: yearList.length,
                                          itemBuilder: (context, index) {
                                            final year = yearList[index];

                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                right: 8,
                                              ),
                                              child: MontlyYearlyLeadsWidgets(
                                                title:
                                                    year.year?.toString() ??
                                                    "Unknown",
                                                totalLeads:
                                                    year.totalLeads ?? 0,
                                                followUpLeads:
                                                    year.followUpLeads ?? 0,
                                                closedleads:
                                                    year.closedLeads ?? 0,
                                                finalprojectleads:
                                                    year.finalProjectLeads ?? 0,
                                              ),
                                            );
                                          },
                                        ),
                                      );
                                    }

                                    return const SizedBox(height: 120);
                                  },
                                ),
                              ],

                              // ===========================================
                              // ANNOUNCEMENTS
                              // ===========================================
                              const SizedBox(height: 14),

                              const SectionHeader(
                                title: "Announcements",
                                icon: Icons.campaign_rounded,
                              ),

                              LatestAnnouncementWidget(),

                              // ===========================================
                              // UPCOMING BIRTHDAYS
                              // ===========================================
                              SectionHeader(
                                title: 'UPCOMING BIRTHDAYS',
                                icon: Icons.cake_rounded,
                                trailing: TextButton(
                                  onPressed: () {
                                    Get.to(BirthdayScreen());
                                  },
                                  style: TextButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: const Text(
                                    'View All',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF6366F1),
                                    ),
                                  ),
                                ),
                              ),

                              BirthdayListWidget(isHorizontal: true),

                              // ===========================================
                              // AWARDS & RECOGNITION
                              // ===========================================
                              const SectionHeader(
                                title: 'AWARDS & RECOGNITION',
                                icon: Icons.emoji_events_outlined,
                              ),

                              const SizedBox(height: 10),

                              AwardsWidget(isHorizontal: true),

                              // ===========================================
                              // SOCIAL MEDIA
                              // ===========================================
                              const SizedBox(height: 16),

                              const SectionHeader(
                                title: 'SOCIAL MEDIA',
                                icon: Icons.share_rounded,
                              ),

                              const SizedBox(height: 8),

                              SocialMediaWigets(profileImageUrl: profileImageUrl),

                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ==================================================
                  // STICKY TAB BAR
                  // ==================================================
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: DynamicTabBarDelegate(tabs: tabs),
                  ),
                ];
              },

              // ==================================================
              // TAB CONTENT
              // ==================================================
              body: TabBarView(children: _getTabViews(roleName)),
            ),
          ),
        );
      },
    );
  }
  Widget _actionRow(Widget left, Widget right) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          Expanded(child: left),
          const SizedBox(width: 16),
          Expanded(child: right),
        ],
      ),
    );
  }
}
