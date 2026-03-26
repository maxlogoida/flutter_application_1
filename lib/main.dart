import 'package:flutter/material.dart';

import 'pages/sign_in_page.dart';
import 'pages/sign_up_page.dart';
import 'pages/home_page.dart';
import 'pages/detail_todo_page.dart';
import 'pages/add_todo_page.dart';
import 'pages/profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Lab 3',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        fontFamily: 'Montserrat', 
      ),
      
      home: const SignInPage(),
      // home: const SignUpPage(),
      // home: const HomePage(),
      // home: const DetailTodoPage(),
      // home: const AddTodoPage(),
      // home: const ProfilePage(),
    );
  }
}