
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeinfotech_ams/feaure/auth/logics/auth_bloc.dart';
import 'package:lifeinfotech_ams/feaure/auth/logics/auth_state.dart';
import '../widget/home_widgets/tab_bar/lead_tab_widgets.dart';
import '../widget/home_widgets/project_tab_widgets.dart';

class LeadAndProjecTabarScreen extends StatelessWidget {
  const LeadAndProjecTabarScreen({super.key});

  bool _isTelecaller(String role) => role.toLowerCase().contains('telecaller');

  String _getRoleName(AuthState state) {
    if (state is AuthProfileSuccess) {
      final roles = state.profileResponse.data?.roles;
      if (roles != null && roles.isNotEmpty) {
        return roles.first.name ?? '';
      }
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        final roleName = _getRoleName(authState);
        final isTele = _isTelecaller(roleName);
        final tabCount = isTele ? 5 : 3;

        return DefaultTabController(
          length: tabCount,
          child: Scaffold(
            backgroundColor: const Color(0xFFF8F8FC),
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              surfaceTintColor: Colors.white,
              leading: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 20,
                  color: Color(0xFF374151),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              title: Text(
                isTele ? 'Leads Management' : 'Projects Management',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F2937),
                ),
              ),
            ),
            body: Column(
              children: [
                const SizedBox(height: 14),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 14),
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFF472B6).withOpacity(0.25),
                      width: 0.8,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF8B5CF6).withOpacity(0.08),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: TabBar(
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    dividerColor: Colors.transparent,
                    indicator: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF818CF8),
                          Color(0xFFA78BFA),
                          Color(0xFFF472B6),
                        ],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelColor: Colors.white,
                    unselectedLabelColor: const Color(0xFF6B7280),
                    labelStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                    unselectedLabelStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    labelPadding: const EdgeInsets.symmetric(horizontal: 14),
                    tabs: isTele
                        ? const [
                            Tab(
                              icon: Icon(Icons.people_alt_rounded, size: 16),
                              text: 'All Leads',
                            ),
                            Tab(
                              icon: Icon(Icons.today_rounded, size: 16),
                              text: 'Today Leads',
                            ),
                            Tab(
                              icon: Icon(Icons.check_circle_rounded, size: 16),
                              text: 'Converted',
                            ),
                            Tab(
                              icon: Icon(Icons.cancel_rounded, size: 16),
                              text: 'Closed',
                            ),
                            Tab(
                              icon: Icon(Icons.notifications_active_rounded, size: 16),
                              text: 'Follow Up',
                            ),
                          ]
                        : const [
                            Tab(
                              icon: Icon(Icons.assignment_rounded, size: 16),
                              text: 'All Projects',
                            ),
                            Tab(
                              icon: Icon(Icons.pending_actions_rounded, size: 16),
                              text: 'Pending',
                            ),
                            Tab(
                              icon: Icon(Icons.check_circle_rounded, size: 16),
                              text: 'Completed',
                            ),
                          ],
                  ),
                ),
                const SizedBox(height: 14),
                Expanded(
                  child: TabBarView(
                    children: isTele
                        ? const [
                            AllLeadsTabList(),
                            TodayLeadsTabList(),
                            ConvertedLeadsTabList(),
                            ClosedLeadsTabList(),
                            FollowUpLeadsTabList(),
                          ]
                        : const [
                            AllProjectsTabList(),
                            PendingProjectsTabList(),
                            CompletedProjectsTabList(),
                          ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

