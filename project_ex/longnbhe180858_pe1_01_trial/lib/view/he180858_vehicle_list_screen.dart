import 'package:flutter/material.dart';

import '../entity/he180858_vehicle.dart';
import '../service/he180858_vehicle_database_service.dart';
import 'he180858_add_vehicle_screen.dart';
import 'he180858_edit_vehicle_screen.dart';
import 'he180858_vehicle_detail_screen.dart';

class HE180858VehicleListScreen extends StatefulWidget {
  const HE180858VehicleListScreen({super.key});

  @override
  State<HE180858VehicleListScreen> createState() =>
      _HE180858VehicleListScreenState();
}

class _HE180858VehicleListScreenState extends State<HE180858VehicleListScreen> {
  final _databaseService = HE180858VehicleDatabaseService.instance;
  List<HE180858Vehicle> vehicles = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadVehicles();
  }

  Future<void> _loadVehicles() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final loadedVehicles = await _databaseService.getVehicles();
      if (!mounted) {
        return;
      }
      setState(() {
        vehicles = loadedVehicles;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      _showMessage('Could not load vehicles: $error');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _confirmDelete(HE180858Vehicle vehicle) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmation'),
        content: Text('Are you sure you want to delete ${vehicle.plateNo}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('No'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Yes'),
          ),
        ],
      ),
    );

    if (shouldDelete != true) {
      return;
    }

    try {
      await _databaseService.deleteVehicle(vehicle.plateNo);
      await _loadVehicles();
      if (mounted) {
        _showMessage('Vehicle deleted successfully');
      }
    } catch (error) {
      if (mounted) {
        _showMessage('Could not delete vehicle: $error');
      }
    }
  }

  Future<void> _addVehicle() async {
    final newVehicle = await Navigator.push<HE180858Vehicle>(
      context,
      MaterialPageRoute(
        builder: (context) => const HE180858AddVehicleScreen(),
      ),
    );

    if (newVehicle == null) {
      return;
    }

    try {
      await _databaseService.insertVehicle(newVehicle);
      await _loadVehicles();
      if (mounted) {
        _showMessage('Vehicle added successfully');
      }
    } catch (error) {
      if (mounted) {
        _showMessage('Plate No already exists or data could not be saved');
      }
    }
  }

  Future<void> _editVehicle(HE180858Vehicle vehicle) async {
    final updatedVehicle = await Navigator.push<HE180858Vehicle>(
      context,
      MaterialPageRoute(
        builder: (context) => HE180858EditVehicleScreen(vehicle: vehicle),
      ),
    );

    if (updatedVehicle == null) {
      return;
    }

    try {
      await _databaseService.updateVehicle(
        originalPlateNo: vehicle.plateNo,
        vehicle: updatedVehicle,
      );
      await _loadVehicles();
      if (mounted) {
        _showMessage('Vehicle updated successfully');
      }
    } catch (error) {
      if (mounted) {
        _showMessage('Plate No already exists or data could not be updated');
      }
    }
  }

  void _showDetail(HE180858Vehicle vehicle) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HE180858VehicleDetailScreen(vehicle: vehicle),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vehicle List'),
        actions: [
          IconButton(
            onPressed: _loadVehicles,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('#')),
                    DataColumn(label: Text('Plate No')),
                    DataColumn(label: Text('Vehicle Owner')),
                    DataColumn(label: Text('Type')),
                    DataColumn(label: Text('Price (\$)'), numeric: true),
                    DataColumn(label: Text('Action')),
                  ],
                  rows: List.generate(vehicles.length, (index) {
                    final vehicle = vehicles[index];
                    return DataRow(
                      cells: [
                        DataCell(Text('${index + 1}')),
                        DataCell(
                          InkWell(
                            onTap: () => _showDetail(vehicle),
                            child: Text(
                              vehicle.plateNo,
                              style: const TextStyle(
                                color: Colors.blue,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ),
                        DataCell(Text(vehicle.vehicleOwner)),
                        DataCell(Text(vehicle.type)),
                        DataCell(Text(vehicle.price.toStringAsFixed(0))),
                        DataCell(
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextButton(
                                onPressed: () => _confirmDelete(vehicle),
                                child: const Text('Delete'),
                              ),
                              const Text('|'),
                              TextButton(
                                onPressed: () => _editVehicle(vehicle),
                                child: const Text('Edit'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isLoading ? null : _addVehicle,
        icon: const Icon(Icons.add),
        label: const Text('Add New'),
      ),
    );
  }
}
