import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeinfotech_ams/widgets/custom_text_field.dart';

import '../../logics/lead_bloc.dart';
import '../../logics/lead_event.dart';
import '../../logics/lead_state.dart';

class AddNewLeadsScreen extends StatefulWidget {
  const AddNewLeadsScreen({super.key});

  @override
  State<AddNewLeadsScreen> createState() => _AddNewLeadsScreenState();
}

class _AddNewLeadsScreenState extends State<AddNewLeadsScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController companyController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController websiteController = TextEditingController();
  final TextEditingController leadValueController =
      TextEditingController(text: '0.00');
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  // Dropdown values
  String? selectedCategory;
  String? selectedType;
  String? selectedStatus;
  String? selectedSource;
  String? selectedAssignUser;

  // Dropdown options backed by expected IDs (from API example)
  final Map<String, String> categoriesMap = {
    'Website Development': '1',
    'Application Development': '2'
  };
  final Map<String, String> leadTypesMap = {
    'NGO': '1',
    'Standard Service': '3',
    'Customized Website': '18'
  };
  final Map<String, String> statusesMap = {
    'New': '1',
    'Contacted': '2',
    'Proposal Sent': '4'
  };
  final Map<String, String> sourcesMap = {
    'Just dial': '1',
    'Website': '2',
    'Ads': '5'
  };
  final List<String> users = ['User A', 'User B', 'User C']; 

  @override
  void dispose() {
    nameController.dispose();
    companyController.dispose();
    emailController.dispose();
    phoneController.dispose();
    websiteController.dispose();
    leadValueController.dispose();
    dateController.dispose();
    timeController.dispose();
    messageController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      initialDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF1A237E),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    if (date != null) {
      dateController.text =
          '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    }
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF1A237E),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    if (time != null) {
      timeController.text = "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}:00";
    }
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF1A237E), size: 20),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A237E),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
        ],
      ),
    );
  }

  Widget _buildField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool readOnly = false,
    VoidCallback? onTap,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        readOnly: readOnly,
        onTap: onTap,
        maxLines: maxLines,
        validator: validator,
        style: const TextStyle(fontSize: 15),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
          prefixIcon: Icon(icon, color: const Color(0xFF3949AB), size: 20),
          filled: true,
          fillColor: Colors.grey.shade50,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF1A237E), width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.red, width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required IconData icon,
    required void Function(String?) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String>(
        value: value,
        style: const TextStyle(fontSize: 15, color: Colors.black),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.grey.shade600, fontSize: 14),
          prefixIcon: Icon(icon, color: const Color(0xFF3949AB), size: 20),
          filled: true,
          fillColor: Colors.grey.shade50,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF1A237E), width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        items: items
            .map(
              (e) => DropdownMenuItem(
                value: e,
                child: Text(e),
              ),
            )
            .toList(),
        onChanged: onChanged,
        validator: (v) => v == null ? 'Required' : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Add New Lead',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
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
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Card(
                      elevation: 2,
                      shadowColor: Colors.black12,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            _buildSectionHeader('Service Details', Icons.category),
                            _buildDropdown(
                              label: 'Service Category *',
                              value: selectedCategory,
                              icon: Icons.business_center,
                              items: categoriesMap.keys.toList(),
                              onChanged: (v) => setState(() => selectedCategory = v),
                            ),
                            _buildDropdown(
                              label: 'Service Sub Category *',
                              value: selectedType,
                              icon: Icons.subdirectory_arrow_right,
                              items: leadTypesMap.keys.toList(),
                              onChanged: (v) => setState(() => selectedType = v),
                            ),
                            _buildDropdown(
                              label: 'Status *',
                              value: selectedStatus,
                              icon: Icons.info_outline,
                              items: statusesMap.keys.toList(),
                              onChanged: (v) => setState(() => selectedStatus = v),
                            ),
                            _buildDropdown(
                              label: 'Source *',
                              value: selectedSource,
                              icon: Icons.source,
                              items: sourcesMap.keys.toList(),
                              onChanged: (v) => setState(() => selectedSource = v),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Card(
                      elevation: 2,
                      shadowColor: Colors.black12,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            _buildSectionHeader('Customer Information', Icons.person),
                            _buildField(
                              label: 'Name *',
                              controller: nameController,
                              icon: Icons.person_outline,
                              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                            ),
                            _buildField(
                              label: 'Phone *',
                              controller: phoneController,
                              icon: Icons.phone_android,
                              keyboardType: TextInputType.phone,
                              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                            ),
                            _buildField(
                              label: 'Email',
                              controller: emailController,
                              icon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                            ),
                            _buildField(
                              label: 'Company',
                              controller: companyController,
                              icon: Icons.business,
                            ),
                            _buildField(
                              label: 'Website',
                              controller: websiteController,
                              icon: Icons.language,
                              keyboardType: TextInputType.url,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Card(
                      elevation: 2,
                      shadowColor: Colors.black12,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            _buildSectionHeader('Lead Details', Icons.description),
                            _buildField(
                              label: 'Lead Value',
                              controller: leadValueController,
                              icon: Icons.attach_money,
                              keyboardType: TextInputType.number,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildField(
                                    label: 'Latest Date *',
                                    controller: dateController,
                                    icon: Icons.calendar_today,
                                    readOnly: true,
                                    onTap: _pickDate,
                                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _buildField(
                                    label: 'Latest Time *',
                                    controller: timeController,
                                    icon: Icons.access_time,
                                    readOnly: true,
                                    onTap: _pickTime,
                                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                                  ),
                                ),
                              ],
                            ),
                            _buildDropdown(
                              label: 'Assign to',
                              value: selectedAssignUser,
                              icon: Icons.assignment_ind,
                              items: users,
                              onChanged: (v) => setState(() => selectedAssignUser = v),
                            ),
                            _buildField(
                              label: 'Message',
                              controller: messageController,
                              icon: Icons.message,
                              maxLines: 3,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    BlocConsumer<LeadBloc, LeadState>(
                      listener: (context, state) {
                        if (state is CreateLeadSuccess) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Lead Saved Successfully'),
                              backgroundColor: Colors.green,
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                          Navigator.pop(context);
                          context.read<LeadBloc>().add(GetLeadsEvent());
                        } else if (state is LeadFailure) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Failed: ${state.error}'),
                              backgroundColor: Colors.red,
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        }
                      },
                      builder: (context, state) {
                        if (state is LeadLoading) {
                          return const Center(child: CircularProgressIndicator(color: Color(0xFF1A237E)));
                        }
                        return Container(
                          width: double.infinity,
                          height: 55,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            gradient: const LinearGradient(
                              colors: [Color(0xFF1A237E), Color(0xFF3949AB)],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF1A237E).withOpacity(0.3),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                final Map<String, String> body = {
                                  "name": nameController.text,
                                  "phone": phoneController.text,
                                  "status_id": statusesMap[selectedStatus]!,
                                  "source_id": sourcesMap[selectedSource]!,
                                  "service_category_id": categoriesMap[selectedCategory]!,
                                  "service_sub_category_id": leadTypesMap[selectedType]!,
                                };

                                if (companyController.text.isNotEmpty) body["company"] = companyController.text;
                                if (emailController.text.isNotEmpty) body["email"] = emailController.text;
                                if (websiteController.text.isNotEmpty) body["website"] = websiteController.text;
                                if (leadValueController.text.isNotEmpty) body["lead_value"] = leadValueController.text;
                                if (messageController.text.isNotEmpty) body["message"] = messageController.text;

                                context.read<LeadBloc>().add(CreateLeadEvent(body: body));
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            child: const Text(
                              'SAVE LEAD',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

