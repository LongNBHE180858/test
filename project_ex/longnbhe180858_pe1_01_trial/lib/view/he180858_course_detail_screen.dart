import 'package:flutter/material.dart';
import '../entity/he180858_course.dart';

class HE180858CourseDetailScreen extends StatelessWidget {
  final HE180858Course course;

  HE180858CourseDetailScreen({required this.course});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Course Detail'),
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.arrow_back),
              Flexible(child: Text('Back to Course List', style: TextStyle(fontSize: 10), overflow: TextOverflow.visible)),
            ],
          ),
        ),
        leadingWidth: 150,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: Text('Course No', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold))),
                SizedBox(width: 16),
                Expanded(child: Text(course.courseNo)),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: Text('Name', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold))),
                SizedBox(width: 16),
                Expanded(child: Text(course.name)),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: Text('Type', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold))),
                SizedBox(width: 16),
                Expanded(child: Text(course.program)),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: Text('Price (\$)', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.bold))),
                SizedBox(width: 16),
                Expanded(child: Text(course.price.toString())),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
