import 'package:flutter/material.dart';
import 'package:movies_app/core/colors.dart';

import 'package:movies_app/main_scree.dart';
import 'package:movies_app/video_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutflix',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colours.scaffoldBgColor,
        useMaterial3: true,
      ),
      home: MainScreen(),
    );
  }
}
