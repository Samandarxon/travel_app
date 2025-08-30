import 'package:flutter/material.dart';
import 'package:trevel_app/screens/login_screen.dart';

void main(List<String> args) {
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: "Inter"
      ),
      debugShowCheckedModeBanner: false,
      title: "Travel App",
      home:  LoginScreen(),
    );
  }
}