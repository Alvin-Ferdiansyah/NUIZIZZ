import 'package:aplikasi_quiz/pages/auth.dart';
import 'package:aplikasi_quiz/pages/history.dart';
import 'package:aplikasi_quiz/pages/home.dart';
import 'package:aplikasi_quiz/pages/leaderboard.dart';
import 'package:aplikasi_quiz/pages/profile.dart';
import 'package:aplikasi_quiz/pages/quiz.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nuizizz',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: LoginScreen(),
    );
  }
}
