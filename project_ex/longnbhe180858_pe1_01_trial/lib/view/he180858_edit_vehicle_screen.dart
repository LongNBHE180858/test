import 'package:flutter/material.dart';

import '../entity/he180858_vehicle.dart';

class HE180858EditVehicleScreen extends StatefulWidget {
  final HE180858Vehicle vehicle;

  const HE180858EditVehicleScreen({
    super.key,
    required this.vehicle,
  });

  @override
  State<HE180858EditVehicleScreen> createState() =>
      _HE180858EditVehicleScreenState();
}

class _HE180858EditVehicleScreenState
    extends State<HE180858EditVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  final List<String> vehicleTypes = ['Van', 'Truck', 'Car'];

  late final TextEditingController _plateNoController;
  late final TextEditingController _ownerController;
  late final TextEditingController _priceController;
  late String selectedType;

  @override
  void initState() {
    super.initState();
    _plateNoController = TextEditingController(text: widget.vehicle.plateNo);
    _ownerController = TextEditingController(text: widget.vehicle.vehicleOwner);
    _priceController = TextEditingController(
      text: widget.vehicle.price.toString(),
    );
    selectedType = widget.vehicle.type;
  }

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

    Navigator.pop(
      context,
      HE180858Vehicle(
        plateNo: _plateNoController.text.trim(),
        vehicleOwner: _ownerController.text.trim(),
        type: selectedType,
        price: double.parse(_priceController.text.trim()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Vehicle')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _formRow(
              'Plate No',
              TextFormField(
                controller: _plateNoController,
                decoration: _fieldDecoration(),
                textCapitalization: TextCapitalization.characters,
                validator: (value) {
                  final plateNo = value?.trim() ?? '';
                  final platePattern = RegExp(r'^\d{2}[A-Z]-\d{5}$');
                  if (plateNo.isEmpty) return 'Plate No is required';
                  if (plateNo.length > 10 || !platePattern.hasMatch(plateNo)) {
                    return 'Format must be XXC-XXXXX. Example: 29A-29232';
                  }
                  return null;
                },
              ),
            ),
            _formRow(
              'Vehicle Owner Name',
              TextFormField(
                controller: _ownerController,
                decoration: _fieldDecoration(),
                validator: (value) {
                  final owner = value?.trim() ?? '';
                  if (owner.isEmpty) return 'Vehicle Owner Name is required';
                  if (owner.length > 50) return 'Maximum length is 50 characters';
                  return null;
                },
              ),
            ),
            _formRow(
              'Type',
              _typeSelector(),
            ),
            _formRow(
              'Price (\$)',
              TextFormField(
                controller: _priceController,
                decoration: _fieldDecoration(),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  final price = double.tryParse(value?.trim() ?? '');
                  if (price == null) return 'Price must be a number';
                  if (price <= 0 || price >= 1000) {
                    return 'Price must be greater than 0 and less than 1000';
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _saveVehicle, child: const Text('Save')),
          ],
        ),
      ),
    );
  }

  Widget _formRow(String label, Widget field) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 36,
          child: Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Text(label, textAlign: TextAlign.right),
          ),
        ),
        Expanded(flex: 64, child: field),
      ],
    ),
  );

  InputDecoration _fieldDecoration() => const InputDecoration(
    border: UnderlineInputBorder(),
    isDense: true,
    contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 4),
  );

  Widget _typeSelector() => PopupMenuButton<String>(
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints.tightFor(width: 150),
    menuPadding: EdgeInsets.zero,
    offset: const Offset(0, 40),
    onSelected: (value) => setState(() => selectedType = value),
    itemBuilder: (context) => vehicleTypes
        .map(
          (type) => PopupMenuItem<String>(
            value: type,
            height: 36,
            child: Text(type),
          ),
        )
        .toList(),
    child: Container(
      height: 40,
      padding: const EdgeInsets.only(left: 4),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey)),
      ),
      child: Row(
        children: [
          Expanded(child: Text(selectedType)),
          const Icon(Icons.arrow_drop_down),
        ],
      ),
    ),
  );
}
