import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../../../feaure/auth/data/model/auth_models.dart';
import '../../../../feaure/auth/logics/auth_bloc.dart';
import '../../../../feaure/auth/logics/auth_event.dart';
import '../../../../feaure/auth/logics/auth_state.dart';
import '../../../../feaure/auth/presentation/screens/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch profile data when this screen initializes
    context.read<AuthBloc>().add(GetProfileEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLogoutSuccess) {
          Get.offAll(() => const LoginScreen());
          Get.snackbar(
            'Success',
            'Successfully logged out',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
            margin: const EdgeInsets.all(16),
            borderRadius: 12,
            // behavior: SnackBarBehavior.floating,
          );
        } else if (state is AuthFailure) {
          Get.snackbar(
            'Error',
            state.error,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
            margin: const EdgeInsets.all(16),
            borderRadius: 12,
            // behavior: SnackBarBehavior.floating,
          );
        }
      },
      builder: (context, state) {
        if (state is AuthLoading) {
          return const Scaffold(
            backgroundColor: Color(0xFFF6F7FB),
            body: Center(child: CircularProgressIndicator(color: Color(0xFF1A237E))),
          );
        }

        Data? user;
        if (state is AuthProfileSuccess) {
          user = state.profileResponse.data;
        }

        final name = user?.name ?? "N/A";
        final designation = user?.designation?.name ?? "Employee";
        final profileImageUrl = user?.profilePicture ?? '';
        final bool hasValidUrl = profileImageUrl.isNotEmpty &&
            (profileImageUrl.startsWith('http') || profileImageUrl.startsWith('https'));

        return Scaffold(
          backgroundColor: const Color(0xFFF6F7FB),
          body: CustomScrollView(
            slivers: [
              // Dynamic Header
              SliverAppBar(
                expandedHeight: 240,
                pinned: true,
                stretch: true,
                backgroundColor: const Color(0xFF1A237E),
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF1A237E),
                          Color(0xFF3949AB),
                          Color(0xFF5C6BC0),
                        ],
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
                          ),
                          child: CircleAvatar(
                            radius: 50,
                            backgroundColor: Colors.white.withOpacity(0.2),
                            backgroundImage: hasValidUrl
                                ? NetworkImage(profileImageUrl)
                                : const NetworkImage('https://i.pravatar.cc/150?img=12'),
                            child: !hasValidUrl
                                ? const Icon(Icons.person, size: 50, color: Colors.white70)
                                : null,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            designation,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Content Area
              SliverPadding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Contact Info Section
                    _buildSectionHeader("Contact Information", Icons.contact_mail),
                    _buildDetailCard([
                      _InfoTile(
                        icon: Icons.email_rounded,
                        label: "Work Email",
                        value: user?.email ?? "N/A",
                        color: Colors.indigo,
                      ),
                      _InfoTile(
                        icon: Icons.alternate_email_rounded,
                        label: "Personal Email",
                        value: user?.personalEmail ?? "N/A",
                        color: Colors.indigo,
                      ),
                      _InfoTile(
                        icon: Icons.phone_android_rounded,
                        label: "Phone",
                        value: user?.phone ?? "N/A",
                        color: Colors.green,
                      ),
                    ]),

                    const SizedBox(height: 24),

                    // Personal Details Section
                    _buildSectionHeader("Personal Details", Icons.person_outline_rounded),
                    _buildDetailCard([
                      _InfoTile(
                        icon: Icons.cake_rounded,
                        label: "D.O.B",
                        value: user?.dob ?? "N/A",
                        color: Colors.orange,
                      ),
                      _InfoTile(
                        icon: Icons.credit_card_rounded,
                        label: "Aadhar Number",
                        value: user?.aadharNumber ?? "N/A",
                        color: Colors.teal,
                      ),
                      _InfoTile(
                        icon: Icons.account_balance_wallet_rounded,
                        label: "PAN Number",
                        value: user?.panNumber ?? "N/A",
                        color: Colors.deepOrange,
                      ),
                      _InfoTile(
                        icon: Icons.location_on_rounded,
                        label: "Address",
                        value: user?.address ?? "N/A",
                        color: Colors.redAccent,
                      ),
                      _InfoTile(
                        icon: Icons.business_rounded,
                        label: "Company Address",
                        value: user?.companyAddress ?? "N/A",
                        color: Colors.blueGrey,
                      ),
                    ]),

                    const SizedBox(height: 24),

                    // Employment Details Section
                    _buildSectionHeader("Employment Details", Icons.work_outline_rounded),
                    _buildDetailCard([
                      _InfoTile(
                        icon: Icons.badge_rounded,
                        label: "Employee ID",
                        value: user?.userEid ?? "N/A",
                        color: Colors.purple,
                      ),
                      _InfoTile(
                        icon: Icons.person_pin_rounded,
                        label: "Username",
                        value: user?.username ?? "N/A",
                        color: Colors.cyan,
                      ),
                      _InfoTile(
                        icon: Icons.group_work_rounded,
                        label: "Roles",
                        value: user?.roles?.map((r) => r.name).join(', ') ?? "N/A",
                        color: Colors.amber,
                      ),
                      _InfoTile(
                        icon: Icons.payments_rounded,
                        label: "Salary (Active)",
                        value: user?.activeSalary != null ? "₹${user!.activeSalary!.salaryAmount}" : "N/A",
                        color: Colors.lightGreen,
                      ),
                    ]),

                    const SizedBox(height: 30),

                    // Documents Section
                    _buildSectionHeader("My Documents", Icons.folder_open_rounded),
                    _buildDocumentsGrid(),

                    const SizedBox(height: 40),

                    // Logout Button
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        height: 55,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: const LinearGradient(
                            colors: [Color(0xFFE53935), Color(0xFFB71C1C)],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.red.withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton.icon(
                          onPressed: () {
                            context.read<AuthBloc>().add(LogoutEvent());
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          icon: const Icon(Icons.logout_rounded, color: Colors.white),
                          label: const Text(
                            "LOGOUT ACCOUNT",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1.1,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 50),
                  ]),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: const Color(0xFF1A237E)),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A237E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard(List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        elevation: 2,
        shadowColor: Colors.black12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: Column(
          children: children,
        ),
      ),
    );
  }

  Widget _buildDocumentsGrid() {
    final documents = [
      {"title": "ID Card", "icon": Icons.badge_rounded, "color": Colors.indigo},
      {"title": "Offer Letter", "icon": Icons.assignment_rounded, "color": Colors.indigo},
      {"title": "Joining Letter", "icon": Icons.how_to_reg_rounded, "color": Colors.teal},
      {"title": "Experience", "icon": Icons.workspace_premium_rounded, "color": Colors.amber},
      {"title": "Increment", "icon": Icons.trending_up_rounded, "color": Colors.green},
      {"title": "Probation", "icon": Icons.timelapse_rounded, "color": Colors.orange},
      {"title": "Notice", "icon": Icons.notifications_active_rounded, "color": Colors.purple},
      {"title": "Termination", "icon": Icons.block_flipped, "color": Colors.red},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: documents.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 2.2,
        ),
        itemBuilder: (context, index) {
          return _DocumentCard(
            title: documents[index]["title"] as String,
            icon: documents[index]["icon"] as IconData,
            color: documents[index]["color"] as Color,
          );
        },
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          value.isEmpty || value == "null" ? "N/A" : value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}

class _DocumentCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const _DocumentCard({
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        // PDF generation logic here
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),

              ),
            ),
          ],
        ),
      ),
    );
  }
}


