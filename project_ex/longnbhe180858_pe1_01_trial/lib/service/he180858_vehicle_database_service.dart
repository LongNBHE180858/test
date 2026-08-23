import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../entity/he180858_vehicle.dart';

class HE180858VehicleDatabaseService {
  HE180858VehicleDatabaseService._();

  static final HE180858VehicleDatabaseService instance =
      HE180858VehicleDatabaseService._();

  static const _databaseName = 'VehicleDatabase.db';
  static const _tableName = 'VehicleData';

  Database? _database;

  Future<Database> get _db async {
    _database ??= await _openDatabase();
    return _database!;
  }

  Future<Database> _openDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, _databaseName);

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
            Plate_No TEXT PRIMARY KEY,
            Vehicle_Owner TEXT NOT NULL,
            Type TEXT NOT NULL,
            Price REAL NOT NULL
          )
        ''');

        final batch = db.batch();
        for (final vehicle in _defaultVehicles) {
          batch.insert(_tableName, vehicle.toMap());
        }
        await batch.commit(noResult: true);
      },
    );
  }

  Future<List<HE180858Vehicle>> getVehicles() async {
    final db = await _db;
    final maps = await db.query(_tableName, orderBy: 'Price ASC');
    return maps.map(HE180858Vehicle.fromMap).toList();
  }

  Future<void> insertVehicle(HE180858Vehicle vehicle) async {
    final db = await _db;
    await db.insert(_tableName, vehicle.toMap());
  }

  Future<void> updateVehicle({
    required String originalPlateNo,
    required HE180858Vehicle vehicle,
  }) async {
    final db = await _db;
    await db.update(
      _tableName,
      vehicle.toMap(),
      where: 'Plate_No = ?',
      whereArgs: [originalPlateNo],
    );
  }

  Future<void> deleteVehicle(String plateNo) async {
    final db = await _db;
    await db.delete(
      _tableName,
      where: 'Plate_No = ?',
      whereArgs: [plateNo],
    );
  }

  static const List<HE180858Vehicle> _defaultVehicles = [
    HE180858Vehicle(
      plateNo: '29A-29232',
      vehicleOwner: 'Nguyen Van Hoang',
      type: 'Truck',
      price: 123,
    ),
    HE180858Vehicle(
      plateNo: '29A-29233',
      vehicleOwner: 'Nguyen Van Hai',
      type: 'Van',
      price: 300,
    ),
    HE180858Vehicle(
      plateNo: '29A-29231',
      vehicleOwner: 'Hoang Thi Anh',
      type: 'Car',
      price: 400,
    ),
    HE180858Vehicle(
      plateNo: '30A-10001',
      vehicleOwner: 'Tran Minh Duc',
      type: 'Car',
      price: 450,
    ),
    HE180858Vehicle(
      plateNo: '30A-10002',
      vehicleOwner: 'Le Thi Mai',
      type: 'Van',
      price: 520,
    ),
    HE180858Vehicle(
      plateNo: '30A-10003',
      vehicleOwner: 'Pham Quang Huy',
      type: 'Truck',
      price: 610,
    ),
    HE180858Vehicle(
      plateNo: '30A-10004',
      vehicleOwner: 'Do Ngoc Lan',
      type: 'Car',
      price: 680,
    ),
    HE180858Vehicle(
      plateNo: '30A-10005',
      vehicleOwner: 'Bui Van Nam',
      type: 'Van',
      price: 730,
    ),
    HE180858Vehicle(
      plateNo: '30A-10006',
      vehicleOwner: 'Vu Thu Ha',
      type: 'Truck',
      price: 810,
    ),
    HE180858Vehicle(
      plateNo: '30A-10007',
      vehicleOwner: 'Dang Gia Bao',
      type: 'Car',
      price: 920,
    ),
  ];
}
