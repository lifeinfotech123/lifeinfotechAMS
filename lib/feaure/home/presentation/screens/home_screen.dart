import 'package:flutter/material.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/screens/project_screen.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/attendance_card.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/home_screen_header.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/leave_card_widget.dart';
import 'package:get/get.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/presentation/screens/add_new_leads_screen.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/presentation/screens/telecaller_leads_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: Column(
          children: [
            /// Header
            const HomeScreenHeader(
              userName: 'John Doe',
              designation: 'Flutter Developer',
              profileImageUrl: 'https://i.pravatar.cc/150?img=12',
            ),
            SizedBox(height: 10,),
            AttendanceCard(),
            SizedBox(height: 10,),
            LeaveCardWidgetCard(),
       SizedBox(height: 10,),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Employees',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),


            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Expanded(
                    child: ActionPill(
                      icon: Icons.receipt_long,
                      title: 'Salary Slip',
                      color: Color(0xFF4CAF50),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: ActionPill(
                      icon: Icons.account_balance_wallet,
                      title: 'Payslip History',
                      color: Color(0xFF2196F3),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10,),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:  [
                  Expanded(
                    child: InkWell(
                      onTap: (){
                        Get.to(ProjectScreen());
                      },
                      child: ActionPill(
                        icon: Icons.receipt_long,
                        title: 'My Projects',
                        color: Color(0xFF114798),
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: ActionPill(
                      icon: Icons.account_balance_wallet,
                      title: 'System Details',
                      color: Color(0xFFF34870),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10,),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Telecaller',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),


            SizedBox(height: 10,),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:  [
                  Expanded(
                    child: InkWell(
                      onTap: (){
                        Get.to(AddNewLeadsScreen());
                      },
                      child: ActionPill(
                        icon: Icons.receipt_long,
                        title: 'Add NewLeads',
                        color: Color(0xFF48197A),
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: InkWell(
                      onTap: (){
                        Get.to(TelecallerLeadsScreen());
                      },
                      child: ActionPill(
                        icon: Icons.account_balance_wallet,
                        title: 'All Leads',
                        color: Color(0xFF6DA609),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class ActionPill extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const ActionPill({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          /// Icon Circle
          Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 20,
            ),
          ),

          const SizedBox(width: 12),

          /// Title
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),

          /// Arrow
          Icon(
            Icons.arrow_forward_ios,
            size: 14,
            color: color,
          ),
        ],
      ),
    );
  }
}
