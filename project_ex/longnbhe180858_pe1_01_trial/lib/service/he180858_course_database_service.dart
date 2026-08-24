import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../entity/he180858_course.dart';

class HE180858CourseDatabaseService {
  static final HE180858CourseDatabaseService instance = HE180858CourseDatabaseService._init();
  static Database? _database;

  HE180858CourseDatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('CourseDatabase.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
CREATE TABLE CourseData (
  Course_ID INTEGER PRIMARY KEY AUTOINCREMENT,
  Name TEXT NOT NULL,
  Course_No TEXT UNIQUE NOT NULL,
  Program TEXT NOT NULL,
  Price REAL NOT NULL
)
''');
    

    for (int i = 1; i <= 10; i++) {
      await db.insert('CourseData', {
        'Name': 'Default Course $i',
        'Course_No': 'C${100 + i}',
        'Program': 'Software Engineering',
        'Price': 100.0 + i,
      });
    }
  }

  Future<List<HE180858Course>> readAllCourses() async {
    final db = await instance.database;
    final orderBy = 'Price ASC';
    final result = await db.query('CourseData', orderBy: orderBy);
    return result.map((json) => HE180858Course.fromMap(json)).toList();
  }
  
  Future<int> create(HE180858Course course) async {
    final db = await instance.database;
    return await db.insert('CourseData', course.toMap());
  }

  Future<int> update(HE180858Course course) async {
    final db = await instance.database;
    return db.update(
      'CourseData',
      course.toMap(),
      where: 'Course_ID = ?',
      whereArgs: [course.courseID],
    );
  }

  Future<int> delete(int id) async {
    final db = await instance.database;
    return await db.delete(
      'CourseData',
      where: 'Course_ID = ?',
      whereArgs: [id],
    );
  }
}
