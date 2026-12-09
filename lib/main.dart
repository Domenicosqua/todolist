import 'package:flutter/material.dart';
import 'package:todo_app/app_design.dart';
import 'package:todo_app/views/home_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: AppDesign.seedColor)),
      home: const HomeView(),
    );
  }
}
