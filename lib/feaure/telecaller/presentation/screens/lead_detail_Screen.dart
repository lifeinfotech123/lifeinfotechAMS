import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/presentation/screens/remark_Screen.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/model/lead_models.dart';
import '../../logics/lead_bloc.dart';
import '../../logics/lead_event.dart';
import '../../logics/lead_state.dart';

import 'lead_activities_screen.dart';
import 'lead_documents_screen.dart';
import 'lead_invoices_screen.dart';

class LeadDetailScreen extends StatefulWidget {
  final int leadId;

  const LeadDetailScreen({super.key, required this.leadId});

  @override
  State<LeadDetailScreen> createState() => _LeadDetailScreenState();
}

class _LeadDetailScreenState extends State<LeadDetailScreen> {

  @override
  void initState() {
    super.initState();
    context.read<LeadBloc>().add(GetLeadDetailEvent(leadId: widget.leadId));
  }

  Color _getStatusColor(String? colorName) {
    switch (colorName) {
      case 'info':
        return const Color(0xFF2196F3);
      case 'warning':
        return const Color(0xFFFFA726);
      case 'success':
        return const Color(0xFF4CAF50);
      case 'danger':
        return const Color(0xFFF44336);
      case 'primary':
        return const Color(0xFF4A6CF7);
      default:
        return const Color(0xFF9E9E9E);
    }
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return 'N/A';
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('dd MMM yyyy, hh:mm a').format(date);
    } catch (_) {
      return dateStr;
    }
  }

  Future<void> _makePhoneCall(String? phone) async {
    if (phone == null || phone.isEmpty) return;
    final Uri callUri = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    }
  }

  Future<void> _sendEmail(String? email) async {
    if (email == null || email.isEmpty) return;
    final Uri emailUri = Uri(scheme: 'mailto', path: email.trim());
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    }
  }

  Future<void> _openWebsite(String? url) async {
    if (url == null || url.isEmpty) return;
    String finalUrl = url;
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      finalUrl = 'https://$url';
    }
    final Uri websiteUri = Uri.parse(finalUrl);
    if (await canLaunchUrl(websiteUri)) {
      await launchUrl(websiteUri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F8),
      body: BlocBuilder<LeadBloc, LeadState>(
        builder: (context, state) {
          if (state is LeadLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF4A6CF7),
              ),
            );
          }

          if (state is LeadFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline,
                      size: 60, color: Colors.red.shade300),
                  const SizedBox(height: 16),
                  Text(
                    'Failed to load lead',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      state.error,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade500),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      context
                          .read<LeadBloc>()
                          .add(GetLeadDetailEvent(leadId: widget.leadId));
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4A6CF7),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is LeadDetailSuccess && state.response.lead != null) {
            final lead = state.response.lead!;
            return _buildBody(lead);
          }

          return const Center(child: Text('No data'));
        },
      ),
    );
  }

  Widget _buildBody(Lead lead) {
    final statusColor = _getStatusColor(lead.status?.color);
    final tagColor = _getStatusColor(lead.tag?.color);

    return CustomScrollView(
      slivers: [
        /// ─── Gradient App Bar ───
        SliverAppBar(
          expandedHeight: 200,
          pinned: true,
          backgroundColor: const Color(0xFF4A6CF7),
          leading: IconButton(
            icon:
                const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF4A6CF7), Color(0xFF6C63FF)],
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor: Colors.white.withOpacity(0.25),
                            child: Text(
                              lead.name.isNotEmpty
                                  ? lead.name[0].toUpperCase()
                                  : '?',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  lead.name,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                if (lead.company != null &&
                                    lead.company!.isNotEmpty)
                                  Text(
                                    lead.company!,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.white.withOpacity(0.85),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _headerChip(
                              lead.status?.name ?? 'Unknown', statusColor),
                          const SizedBox(width: 8),
                          if (lead.tag != null)
                            _headerChip(lead.tag!.name, tagColor),
                          const Spacer(),
                          if (lead.leadValue != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '₹${lead.leadValue}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),

        /// ─── Body Content ───
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                /// Quick action buttons
                _quickActions(lead),
                const SizedBox(height: 16),

                /// Contact Info Card
                _sectionCard(
                  title: 'Contact Information',
                  icon: Icons.person_outline,
                  children: [
                    _detailRow(Icons.email_outlined, 'Email',
                        lead.email ?? 'N/A'),
                    _detailRow(
                        Icons.phone_outlined, 'Phone', lead.phone ?? 'N/A'),
                    _detailRow(Icons.language, 'Website',
                        lead.website ?? 'N/A'),
                    _detailRow(Icons.business, 'Company',
                        lead.company ?? 'N/A'),
                  ],
                ),
                const SizedBox(height: 12),

                /// Service Info Card
                _sectionCard(
                  title: 'Service Details',
                  icon: Icons.category_outlined,
                  children: [
                    _detailRow(Icons.folder_outlined, 'Category',
                        lead.serviceCategory?.name ?? 'N/A'),
                    _detailRow(Icons.subdirectory_arrow_right, 'Sub Category',
                        lead.serviceSubCategory?.name ?? 'N/A'),
                    _detailRow(Icons.source_outlined, 'Source',
                        lead.source?.name ?? 'N/A'),
                  ],
                ),
                const SizedBox(height: 12),

                /// Message Card
                if (lead.message != null && lead.message!.isNotEmpty)
                  _sectionCard(
                    title: 'Message / Notes',
                    icon: Icons.message_outlined,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        child: Text(
                          lead.message!,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade700,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 12),

                /// Latest Remark Card
                if (lead.latestRemark != null)
                  _sectionCard(
                    title: 'Latest Remark',
                    icon: Icons.comment_outlined,
                    children: [
                      _detailRow(Icons.calendar_today, 'Date',
                          lead.latestRemark!.date),
                      _detailRow(Icons.access_time, 'Time',
                          lead.latestRemark!.time),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F6FA),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            lead.latestRemark!.remark,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade700,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 12),

                /// Timestamps Card
                _sectionCard(
                  title: 'Timeline',
                  icon: Icons.timeline,
                  children: [
                    _detailRow(Icons.add_circle_outline, 'Created',
                        _formatDate(lead.createdAt)),
                    _detailRow(Icons.update, 'Updated',
                        _formatDate(lead.updatedAt)),
                  ],
                ),
                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 16),
                
                // Extra Navigations
                _buildActionButtons(lead),
                
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _headerChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.4)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _quickActions(Lead lead) {
    return Row(
      children: [
        _actionButton(
          icon: Icons.phone,
          label: 'Call',
          color: const Color(0xFF4CAF50),
          onTap: () => _makePhoneCall(lead.phone),
        ),
        const SizedBox(width: 10),
        _actionButton(
          icon: Icons.email,
          label: 'Email',
          color: const Color(0xFF2196F3),
          onTap: () => _sendEmail(lead.email),
        ),
        const SizedBox(width: 10),
        _actionButton(
          icon: Icons.language,
          label: 'Website',
          color: const Color(0xFF9C27B0),
          onTap: () => _openWebsite(lead.website),
        ),
      ],
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            color: Colors.black.withOpacity(0.04),
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Section header
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF4A6CF7).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child:
                      Icon(icon, color: const Color(0xFF4A6CF7), size: 20),
                ),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2D3142),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, indent: 16, endIndent: 16),
          ...children,
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.grey.shade500),
          const SizedBox(width: 12),
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade500,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2D3142),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(Lead lead) {
    return Wrap(
      spacing: 8,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: [
        _navButton('Remarks', Icons.comment_outlined, () {
          Get.to(() => RemarkScreen(leadId: lead.id));
        }),
        _navButton('Activities', Icons.show_chart, () {
          Get.to(() => LeadActivitiesScreen(leadId: lead.id));
        }),
        _navButton('Documents', Icons.description_outlined, () {
          Get.to(() => const LeadDocumentsScreen());
        }),
        _navButton('Invoices', Icons.receipt_long_outlined, () {
          Get.to(() => const LeadInvoicesScreen());
        }),
      ],
    );
  }

  Widget _navButton(String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF4A6CF7),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
