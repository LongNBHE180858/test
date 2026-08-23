import 'package:flutter/material.dart';
import 'view/he180858_vehicle_list_screen.dart';
void main() {
  runApp(const HE180858VehicleApp());
}

class HE180858VehicleApp extends StatelessWidget {
  const HE180858VehicleApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vehicle Management',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const HE180858VehicleListScreen(),
    );
  }
}
