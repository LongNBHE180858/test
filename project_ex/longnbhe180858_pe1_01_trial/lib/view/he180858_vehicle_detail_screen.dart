import 'package:flutter/material.dart';

import '../entity/he180858_vehicle.dart';

class HE180858VehicleDetailScreen extends StatelessWidget {
  final HE180858Vehicle vehicle;

  const HE180858VehicleDetailScreen({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vehicle Detail')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _informationRow('Plate No', vehicle.plateNo),
            _informationRow('Vehicle Owner Name', vehicle.vehicleOwner),
            _informationRow('Type', vehicle.type),
            _informationRow('Price (\$)', vehicle.price.toString()),
          ],
        ),
      ),
    );
  }

  Widget _informationRow(String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Row(
      children: [
        Expanded(
          flex: 36,
          child: Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Text(label, textAlign: TextAlign.right),
          ),
        ),
        Expanded(
          flex: 64,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ],
    ),
  );
}
