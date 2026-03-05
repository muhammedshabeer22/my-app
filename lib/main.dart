import 'package:flutter/material.dart';
import 'package:my_app/screens/splash_screen.dart';

void main() {
  runApp(MyApp());
}       
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "app",
       debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
