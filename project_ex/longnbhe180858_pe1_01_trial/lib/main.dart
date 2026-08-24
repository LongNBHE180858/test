import 'package:flutter/material.dart';
import 'view/he180858_course_list_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course Management App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HE180858CourseListScreen(),
    );
  }
}
