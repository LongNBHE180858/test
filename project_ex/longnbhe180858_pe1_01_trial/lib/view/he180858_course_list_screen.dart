import 'package:flutter/material.dart';
import '../entity/he180858_course.dart';
import '../service/he180858_course_database_service.dart';
import 'he180858_add_course_screen.dart';
import 'he180858_edit_course_screen.dart';
import 'he180858_course_detail_screen.dart';

class HE180858CourseListScreen extends StatefulWidget {
  @override
  _HE180858CourseListScreenState createState() => _HE180858CourseListScreenState();
}

class _HE180858CourseListScreenState extends State<HE180858CourseListScreen> {
  late Future<List<HE180858Course>> coursesFuture;

  @override
  void initState() {
    super.initState();
    refreshCourses();
  }

  void refreshCourses() {
    setState(() {
      coursesFuture = HE180858CourseDatabaseService.instance.readAllCourses();
    });
  }

  void _deleteCourse(HE180858Course course) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Confirmation'),
        content: Text('Are you sure you want to delete?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [Icon(Icons.warning, color: Colors.orange, size: 16), SizedBox(width: 4), Text('No')],
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              if (course.courseID != null) {
                await HE180858CourseDatabaseService.instance.delete(course.courseID!);
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Delete successful!')),
                );
                refreshCourses();
              }
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [Icon(Icons.warning, color: Colors.orange, size: 16), SizedBox(width: 4), Text('Yes')],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Course List')),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<List<HE180858Course>>(
              future: coursesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(child: Text('No courses found.'));
                }
                
                final courses = snapshot.data!;
                return SingleChildScrollView(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: DataTable(
                      columnSpacing: 16,
                      horizontalMargin: 12,
                      columns: const [
                        DataColumn(label: Text('#')),
                        DataColumn(label: Text('Course No')),
                        DataColumn(label: Text('Name')),
                        DataColumn(label: Text('Program')),
                        DataColumn(label: Text('Price (\$)')),
                        DataColumn(label: Text('Action')),
                      ],
                      rows: courses.asMap().entries.map((entry) {
                        int index = entry.key + 1;
                        HE180858Course course = entry.value;
                        return DataRow(cells: [
                          DataCell(Text(index.toString())),
                          DataCell(
                            InkWell(
                              child: Text(
                                course.courseNo, 
                                style: TextStyle(
                                  decoration: TextDecoration.underline,
                                  color: Colors.blue
                                ),
                              ),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => HE180858CourseDetailScreen(course: course),
                                  ),
                                );
                              },
                            ),
                          ),
                          DataCell(Text(course.name)),
                          DataCell(Text(course.program)),
                          DataCell(Text(course.price.toString())),
                          DataCell(Row(
                            children: [
                              InkWell(
                                onTap: () => _deleteCourse(course),
                                child: Text('Delete', style: TextStyle(color: Colors.blue)),
                              ),
                              Text(' | '),
                              InkWell(
                                onTap: () async {
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => HE180858EditCourseScreen(course: course),
                                    ),
                                  );
                                  refreshCourses();
                                },
                                child: Text('Edit', style: TextStyle(color: Colors.blue)),
                              ),
                            ],
                          )),
                        ]);
                      }).toList(),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HE180858AddCourseScreen(),
                    ),
                  );
                  refreshCourses();
                },
                child: Text('Add New'),
              ),
            ),
          )
        ],
      ),
    );
  }
}
