import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lifeinfotech_ams/feaure/bottom_navigation_bar/logics/navigation/navigation_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeinfotech_ams/feaure/bottom_navigation_bar/presentation/widgets/custom_nav_widget.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NavigationBloc>(
          create: (_) => NavigationBloc(),
        ),
      ],
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
          useMaterial3: false,
        ),
        home: const BottomNavScreen(),
      ),
    );
  }
}