import 'package:flutter/material.dart';
import 'pages/home_page.dart';

// Main function - entry point of the app
void main() {
  runApp(const CourseApp());
}

// Root widget of the application
class CourseApp extends StatelessWidget {
  const CourseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const HomePage(), // Set HomePage as the initial screen
    );
  }
}
