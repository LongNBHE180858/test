class HE180858Course {
  int? courseID;
  String courseNo;
  String name;
  String program;
  double price;

  HE180858Course({
    this.courseID,
    required this.courseNo,
    required this.name,
    required this.program,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'Course_ID': courseID,
      'Course_No': courseNo,
      'Name': name,
      'Program': program,
      'Price': price,
    };
  }

  factory HE180858Course.fromMap(Map<String, dynamic> map) {
    return HE180858Course(
      courseID: map['Course_ID'],
      courseNo: map['Course_No'],
      name: map['Name'],
      program: map['Program'],
      price: (map['Price'] as num).toDouble(),
    );
  }
}
