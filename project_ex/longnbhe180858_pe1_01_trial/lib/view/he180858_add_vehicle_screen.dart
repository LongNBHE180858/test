import 'package:flutter/material.dart';

import '../entity/he180858_vehicle.dart';

class HE180858AddVehicleScreen extends StatefulWidget {
  const HE180858AddVehicleScreen({super.key});

  @override
  State<HE180858AddVehicleScreen> createState() =>
      _HE180858AddVehicleScreenState();
}

class _HE180858AddVehicleScreenState extends State<HE180858AddVehicleScreen> {
  final _formKey = GlobalKey<FormState>();

  final _plateNoController = TextEditingController();
  final _ownerController = TextEditingController();
  final _priceController = TextEditingController();

  final List<String> vehicleTypes = ['Van', 'Truck', 'Car'];
  String? selectedType;

  @override
  void dispose() {
    _plateNoController.dispose();
    _ownerController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _saveVehicle() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final newVehicle = HE180858Vehicle(
      plateNo: _plateNoController.text.trim(),
      vehicleOwner: _ownerController.text.trim(),
      type: selectedType!,
      price: double.parse(_priceController.text.trim()),
    );

    Navigator.pop(context, newVehicle);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Vehicle')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _plateNoController,
              decoration: const InputDecoration(
                labelText: 'Plate No',
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.characters,
              validator: (value) {
                final plateNo = value?.trim() ?? '';
                final platePattern = RegExp(r'^\d{2}[A-Z]-\d{5}$');

                if (plateNo.isEmpty) {
                  return 'Plate No is required';
                }
                if (plateNo.length > 10 || !platePattern.hasMatch(plateNo)) {
                  return 'Format must be XXC-XXXXX. Example: 29A-29232';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _ownerController,
              decoration: const InputDecoration(
                labelText: 'Vehicle Owner Name',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final owner = value?.trim() ?? '';

                if (owner.isEmpty) {
                  return 'Vehicle Owner Name is required';
                }
                if (owner.length > 50) {
                  return 'Maximum length is 50 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedType,
              decoration: const InputDecoration(
                labelText: 'Type',
                border: OutlineInputBorder(),
              ),
              items: vehicleTypes.map((type) {
                return DropdownMenuItem(value: type, child: Text(type));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedType = value;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Please select a vehicle type';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _priceController,
              decoration: const InputDecoration(
                labelText: 'Price (\$)',
                border: OutlineInputBorder(),
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (value) {
                final price = double.tryParse(value?.trim() ?? '');

                if (price == null) {
                  return 'Price must be a number';
                }
                if (price <= 0 || price >= 1000) {
                  return 'Price must be greater than 0 and less than 1000';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _saveVehicle, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
