import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lifeinfotech_ams/feaure/auth/presentation/screens/login_screen.dart';
import 'package:lifeinfotech_ams/feaure/auth/presentation/screens/splash_screen.dart';

import 'package:lifeinfotech_ams/feaure/bottom_navigation_bar/logics/navigation/navigation_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeinfotech_ams/feaure/auth/logics/auth_bloc.dart';
import 'package:lifeinfotech_ams/feaure/auth/data/repositories/auth_repository.dart';
import 'package:lifeinfotech_ams/feaure/auth/data/services/auth_service.dart';
import 'package:lifeinfotech_ams/feaure/home/logics/attendance_bloc.dart';
import 'package:lifeinfotech_ams/feaure/home/data/repositories/attendance_repository.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/logics/lead_bloc.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/logics/lead_status_bloc.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/data/repositories/lead_repository.dart';
import 'package:lifeinfotech_ams/feaure/salary/logics/salary_bloc.dart';
import 'package:lifeinfotech_ams/feaure/salary/data/repositories/salary_repository.dart';
import 'package:lifeinfotech_ams/feaure/leave/logics/leave_bloc.dart';
import 'package:lifeinfotech_ams/feaure/leave/data/repositories/leave_repository.dart';
import 'package:lifeinfotech_ams/feaure/tasks/data/repositories/task_repository.dart';
import 'package:lifeinfotech_ams/feaure/tasks/logics/task_bloc.dart';
import 'package:lifeinfotech_ams/feaure/assigned_project/data/reposetries/assigned_project_repository.dart';
import 'package:lifeinfotech_ams/feaure/assigned_project/logics/assigned_project_bloc.dart';
import 'package:lifeinfotech_ams/feaure/birthday/logics/birthday_bloc.dart';
import 'package:lifeinfotech_ams/feaure/birthday/data/repositories/birthday_repository.dart';
import 'package:lifeinfotech_ams/feaure/birthday/data/services/birthday_service.dart';
import 'package:lifeinfotech_ams/feaure/home/data/repositories/announcement_repository.dart';
import 'package:lifeinfotech_ams/feaure/home/data/services/announcement_service.dart';
import 'package:lifeinfotech_ams/feaure/home/logics/announcement_bloc.dart';
import 'package:lifeinfotech_ams/feaure/home/data/repositories/banner_repository.dart';
import 'package:lifeinfotech_ams/feaure/home/data/services/banner_service.dart';
import 'package:lifeinfotech_ams/feaure/home/logics/banner_bloc.dart';
import 'package:lifeinfotech_ams/feaure/home/data/repositories/awards_repository.dart';
import 'package:lifeinfotech_ams/feaure/home/data/services/awards_service.dart';
import 'package:lifeinfotech_ams/feaure/home/logics/awards_bloc.dart';
import 'package:lifeinfotech_ams/feaure/home/data/repositories/social_medio_repositeries.dart';
import 'package:lifeinfotech_ams/feaure/home/logics/social_media_bloc.dart';

import 'feaure/Customer_Module_Section/customer_home_page.dart';
import 'feaure/student_section/screen/student_dashbord_screen.dart';
import 'feaure/student_section/student_bottom_bar/student_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    return MultiBlocProvider(
      providers: [
        BlocProvider<NavigationBloc>(
          create: (_) => NavigationBloc(),
        ),
        BlocProvider<AuthBloc>(
          create: (_) => AuthBloc(AuthRepository(authService)),
        ),
        BlocProvider<AttendanceBloc>(
          create: (_) => AttendanceBloc(AttendanceRepository(authService)),
        ),
        BlocProvider<LeadBloc>(
          create: (_) => LeadBloc(LeadRepository(authService)),
        ),
        BlocProvider<LeadStatusBloc>(
          create: (_) => LeadStatusBloc(repository: LeadRepository(authService)),
        ),
        BlocProvider<SalaryBloc>(
          create: (_) => SalaryBloc(SalaryRepository(authService)),
        ),
        BlocProvider<LeaveBloc>(
          create: (_) => LeaveBloc(LeaveRepository(authService)),
        ),
        BlocProvider<TaskBloc>(
          create: (_) => TaskBloc(TaskRepository(authService)),
        ),
        BlocProvider<AssignedProjectBloc>(
          create: (_) => AssignedProjectBloc(AssignedProjectRepository(authService)),
        ),
        BlocProvider<BirthdayBloc>(
          create: (_) => BirthdayBloc(BirthdayRepository(BirthdayService())),
        ),
        BlocProvider<AnnouncementBloc>(
          create: (_) => AnnouncementBloc(
            AnnouncementRepository(AnnouncementService(authService)),
          ),
        ),
        BlocProvider<BannerBloc>(
          create: (_) => BannerBloc(
            BannerRepository(BannerService(authService)),
          ),
        ),
        BlocProvider<AwardsBloc>(
          create: (_) => AwardsBloc(
            AwardsRepository(AwardsService(authService)),
          ),
        ),
        BlocProvider<SocialMediaBloc>(
          create: (_) => SocialMediaBloc(
            SocialMediaRepository(authService),
          ),
        ),
      ],
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
          useMaterial3: false,
        ),
         home: const CustomerHomePage(),
       // home: const StudentBottomBar(),
      ),
    );
  }
}