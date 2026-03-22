// Repository for garage (user's saved vehicles) data using Hive.

import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/garage_models.dart';

class GarageRepository {
  static const String _boxName = 'garage_vehicles';
  Box<String>? _box;

  Future<Box<String>> _getBox() async {
    _box ??= await Hive.openBox<String>(_boxName);
    return _box!;
  }

  Future<List<GarageVehicle>> getAllVehicles() async {
    final box = await _getBox();
    return box.values
        .map((json) =>
            GarageVehicle.fromJson(jsonDecode(json) as Map<String, dynamic>))
        .toList()
      ..sort((a, b) => b.addedAt.compareTo(a.addedAt));
  }

  Future<void> addVehicle(GarageVehicle vehicle) async {
    final box = await _getBox();
    await box.put(vehicle.id, jsonEncode(vehicle.toJson()));
  }

  Future<void> updateVehicle(GarageVehicle vehicle) async {
    final box = await _getBox();
    await box.put(vehicle.id, jsonEncode(vehicle.toJson()));
  }

  Future<void> deleteVehicle(String id) async {
    final box = await _getBox();
    await box.delete(id);
  }

  Future<GarageVehicle?> getVehicleById(String id) async {
    final box = await _getBox();
    final json = box.get(id);
    if (json == null) return null;
    return GarageVehicle.fromJson(jsonDecode(json) as Map<String, dynamic>);
  }

  Future<void> addMaintenanceRecord(
      String vehicleId, MaintenanceRecord record) async {
    final vehicle = await getVehicleById(vehicleId);
    if (vehicle == null) return;
    final updated = vehicle.copyWith(
      maintenanceRecords: [...vehicle.maintenanceRecords, record],
    );
    await updateVehicle(updated);
  }

  Future<void> toggleFavorite(String vehicleId) async {
    final vehicle = await getVehicleById(vehicleId);
    if (vehicle == null) return;
    final updated = vehicle.copyWith(isFavorite: !vehicle.isFavorite);
    await updateVehicle(updated);
  }

  Future<String> exportData() async {
    final vehicles = await getAllVehicles();
    return jsonEncode(vehicles.map((v) => v.toJson()).toList());
  }
}
