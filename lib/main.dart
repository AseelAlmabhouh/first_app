import 'package:elancer_ui_app2/screens/drawer_screens/faqs/faqs_screen.dart';
import 'package:elancer_ui_app2/screens/drawer_screens/faqs/info/info_screen.dart';
import 'package:elancer_ui_app2/screens/launch_screen.dart';
import 'package:elancer_ui_app2/screens/login_screen.dart';
import 'package:elancer_ui_app2/screens/main_screen.dart';
import 'package:elancer_ui_app2/screens/out_boarding_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/launch_screen',
      routes: {
        '/launch_screen': (context) => LaunchScreen(),
        '/out_boarding_screen': (context) => OutBoardingScreen(),
        '/login_screen': (context) => LoginScreen(),
        '/main_screen': (context) => MainScreen(),
        '/faqs_screen': (context) => FaqsScreen(),
        '/info_screen': (context) => InfoScreen(),
      },
    );
  }
}

