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
import '../widget/home_widgets/banner_widget.dart';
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
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(GetProfileEvent());
    context.read<LeadBloc>().add(GetMonthlyLeadsEvent());
    context.read<LeadBloc>().add(GetYearlyLeadsEvent());
    context.read<SocialMediaBloc>().add(GetSocialMediaEvent());
  }

  String _getRoleName(AuthState state) {
    if (state is AuthProfileSuccess) {
      final roles = state.profileResponse.data?.roles;
      if (roles != null && roles.isNotEmpty) {
        return roles.first.name ?? '';
      }
    }
    return '';
  }

  bool _isTelecaller(String role) => role.toLowerCase().contains('telecaller');
  bool _isDeveloper(String role) => role.toLowerCase().contains('developer');

  List<Tab> _getTabs(String role) {
    if (_isTelecaller(role)) {
      return const [
        Tab(text: 'All Leads'),
        Tab(text: 'Today Leads'),
        // Tab(text: 'Converted'),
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

  List<Widget> _getTabViews(String role) {
    if (_isTelecaller(role)) {
      return const [
        AllLeadsTabList(limit: 5),
        TodayLeadsTabList(limit: 5),
        // ConvertedLeadsTabList(limit: 5),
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

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        final roleName = _getRoleName(authState);
        final tabCount = _getTabs(roleName).length;

        return DefaultTabController(
          length: tabCount,
          child: Scaffold(
            drawer: const CustomDrawer(),
            backgroundColor: const Color(0xFFF2F4F8),
            body: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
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
                        Transform.translate(
                          offset: const Offset(0, 10),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: const Color(0xFF0052CC), // Blue border
                                  width: 0.5, // Thin blue line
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

                                  return _isTelecaller(roleName)
                                      ? StatCard(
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
                                      )
                                      : const StatCard(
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
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SectionHeader(
                                title: 'TODAY ATTENDANCE',
                                icon: Icons.timer_outlined,
                                // color: Color(0xFF1A237E),
                              ),
                              InkWell(
                                onTap: () {
                                  Get.to(() => CheckinCheckoutScreen());
                                },
                                child: const MyPunchInWidget(),
                              ),
                              BannerWidget(),

                              const SectionHeader(
                                title: "Monthly Leads",
                                icon: Icons.calendar_month,

                                // color: Color(0xFF1A237E),
                              ),
                              BlocBuilder<LeadBloc, LeadState>(
                                buildWhen:
                                    (previous, current) =>
                                        current is MonthlyLeadsLoading ||
                                        current is MonthlyLeadsSuccess ||
                                        (current is LeadFailure &&
                                            previous is MonthlyLeadsLoading),
                                builder: (context, state) {
                                  if (state is MonthlyLeadsLoading) {
                                    return const SizedBox(
                                      height: 120,
                                      child: Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    );
                                  }

                                  if (state is MonthlyLeadsSuccess) {
                                    final monthList = List.of(
                                      state.response.months ?? [],
                                    );

                                    if (monthList.isEmpty) {
                                      return const SizedBox(
                                        height: 120,
                                        child: Center(
                                          child: Text(
                                            "No monthly leads found",
                                            style: TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ),
                                      );
                                    }

                                    // =====================================================
                                    // CURRENT MONTH FIRST
                                    // =====================================================

                                    final currentMonth = DateTime.now().month;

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

                                    monthList.sort((a, b) {
                                      final aName =
                                          (a.monthName ?? '')
                                              .trim()
                                              .toLowerCase();
                                      final bName =
                                          (b.monthName ?? '')
                                              .trim()
                                              .toLowerCase();

                                      int getMonthNumber(String name) {
                                        for (
                                          int i = 0;
                                          i < monthNames.length;
                                          i++
                                        ) {
                                          if (monthNames[i].toLowerCase() ==
                                              name) {
                                            return i + 1;
                                          }
                                        }

                                        // Short month names support
                                        const shortNames = [
                                          'jan',
                                          'feb',
                                          'mar',
                                          'apr',
                                          'may',
                                          'jun',
                                          'jul',
                                          'aug',
                                          'sep',
                                          'oct',
                                          'nov',
                                          'dec',
                                        ];

                                        for (
                                          int i = 0;
                                          i < shortNames.length;
                                          i++
                                        ) {
                                          if (shortNames[i] == name) {
                                            return i + 1;
                                          }
                                        }

                                        return 0;
                                      }

                                      final aMonth = getMonthNumber(aName);
                                      final bMonth = getMonthNumber(bName);

                                      // Current month ko sabse pehle
                                      final aOrder =
                                          (aMonth - currentMonth + 12) % 12;
                                      final bOrder =
                                          (bMonth - currentMonth + 12) % 12;

                                      return aOrder.compareTo(bOrder);
                                    });

                                    // =====================================================
                                    // MONTHLY LEADS LIST
                                    // =====================================================

                                    return SizedBox(
                                      height: 120,
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                        ),
                                        itemCount: monthList.length,
                                        itemBuilder: (context, index) {
                                          final month = monthList[index];

                                          return Padding(
                                            padding: const EdgeInsets.only(
                                              right: 8,
                                            ),
                                            child: MontlyYearlyLeadsWidgets(
                                              title:
                                                  month.monthName ?? "Unknown",
                                              totalLeads: month.totalLeads ?? 0,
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

                                  return const SizedBox(height: 120);
                                },
                              ),
                              const SectionHeader(
                                title: "Yearly Leads",
                                icon: Icons.calendar_month,

                                // color: Color(0xFF1A237E),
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
                                    final yearList = state.response.years ?? [];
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
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                        ),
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
                                              totalLeads: year.totalLeads ?? 0,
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

                              if (_isTelecaller(roleName)) ...[
                                const SectionHeader(
                                  title: 'CURRENT LEADS',
                                  icon: Icons.phone_callback_rounded,
                                  // color: Colors.green,
                                ),
                                MyCurrentProjectWidget(
                                  role: roleName,
                                  onpress: () {},
                                ),
                              ] else ...[
                                const SectionHeader(
                                  title: 'CURRENT PROJECTS',
                                  icon: Icons.assignment_outlined,
                                  // color: Color(0xFF3949AB),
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
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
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
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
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
                        BirthdayListWidget(isHorizontal: true,),

                        // ===============================
// SOCIAL MEDIA
// ===============================

                        const SizedBox(height: 16),

                        const SectionHeader(
                          title: 'SOCIAL MEDIA',
                          icon: Icons.share_rounded,
                        ),

                        const SizedBox(height: 8),

                        const SocialMediaWigets(),

                        const SizedBox(height: 16),

                      ],
                    ),
                  ),

                  SliverPersistentHeader(
                    pinned: true,
                    delegate: DynamicTabBarDelegate(tabs: _getTabs(roleName)),
                  ),
                ];
              },
              body: TabBarView(children: _getTabViews(roleName)),
            ),
          ),
        );
      },
    );
  }
}
