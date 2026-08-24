import 'package:flutter/material.dart';
import '../entity/he180858_course.dart';
import '../service/he180858_course_database_service.dart';

class HE180858EditCourseScreen extends StatefulWidget {
  final HE180858Course course;

  HE180858EditCourseScreen({required this.course});

  @override
  _HE180858EditCourseScreenState createState() => _HE180858EditCourseScreenState();
}

class _HE180858EditCourseScreenState extends State<HE180858EditCourseScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _courseNoController;
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  String _selectedProgram = 'Software Engineering';

  final List<String> _programs = [
    'Software Engineering',
    'Business Administration',
    'Marketing'
  ];

  @override
  void initState() {
    super.initState();
    _courseNoController = TextEditingController(text: widget.course.courseNo);
    _nameController = TextEditingController(text: widget.course.name);
    _priceController = TextEditingController(text: widget.course.price.toString());
    _selectedProgram = widget.course.program;
    if (!_programs.contains(_selectedProgram)) {
        _selectedProgram = _programs[0];
    }
  }

  void _saveCourse() async {
    if (_formKey.currentState!.validate()) {
      widget.course.courseNo = _courseNoController.text;
      widget.course.name = _nameController.text;
      widget.course.program = _selectedProgram;
      widget.course.price = double.parse(_priceController.text);
      
      try {
        await HE180858CourseDatabaseService.instance.update(widget.course);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Course updated successfully!')),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update course: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Course'),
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
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _courseNoController,
                  decoration: InputDecoration(labelText: 'Course No'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Course No is mandatory';
                    }
                    if (value.length > 10) {
                      return 'Length must be <= 10';
                    }
                    if (!RegExp(r'^C[A-Z0-9]*$').hasMatch(value)) {
                      return 'Must start with C and contain only uppercase letters/digits';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(labelText: 'Name'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Name is mandatory';
                    }
                    if (value.length > 100) {
                      return 'Length must be <= 100';
                    }
                    return null;
                  },
                ),
                DropdownButtonFormField<String>(
                  value: _selectedProgram,
                  decoration: InputDecoration(labelText: 'Program'),
                  items: _programs.map((String program) {
                    return DropdownMenuItem<String>(
                      value: program,
                      child: Text(program),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedProgram = newValue!;
                    });
                  },
                ),
                TextFormField(
                  controller: _priceController,
                  decoration: InputDecoration(labelText: 'Price (\$)'),
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Price is mandatory';
                    }
                    if (value.length > 5) {
                      return 'Length must be <= 5';
                    }
                    final price = double.tryParse(value);
                    if (price == null) {
                      return 'Must be a valid decimal number';
                    }
                    if (price <= 0 || price >= 1000) {
                      return 'Price must be > 0 and < 1000';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _saveCourse,
                  child: Text('Save'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
