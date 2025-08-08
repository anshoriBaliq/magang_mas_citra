import 'package:flutter/material.dart';
import 'package:login_goggle/Screen/main_screen.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'Screen/dashboard_screen.dart';
import 'Screen/login_screen.dart';
import 'View/wisata_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(builder: (context, orientation, screenType){
      return MaterialApp(
      title: 'Lumajang Tourism',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: LoginScreen(),
    );
    });
  }
}
