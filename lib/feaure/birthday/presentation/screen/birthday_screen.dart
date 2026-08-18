import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lifeinfotech_ams/feaure/birthday/presentation/widget/birthday_list_widget.dart';

class BirthdayScreen extends StatelessWidget {
  const BirthdayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text("Employee Birthdays"),
        backgroundColor: const Color(0xFF6366F1),
      ),
      body:  BirthdayListWidget(),
    );
  }
}