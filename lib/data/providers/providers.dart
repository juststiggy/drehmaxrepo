// Riverpod providers for DrehMax state management.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/vehicle_repository.dart';
import '../repositories/garage_repository.dart';
import '../models/garage_models.dart';
import '../../utils/fuzzy_search.dart';

// -- Repositories --

final vehicleRepositoryProvider = Provider<VehicleRepository>((ref) {
  return VehicleRepository();
});

final garageRepositoryProvider = Provider<GarageRepository>((ref) {
  return GarageRepository();
});

// -- Search --

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(
  SearchQueryNotifier.new,
);

class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void update(String query) => state = query;
}

final searchResultsProvider =
    Provider<List<SearchResult<EngineSearchResult>>>((ref) {
  final query = ref.watch(searchQueryProvider);
  final repo = ref.watch(vehicleRepositoryProvider);
  if (query.trim().isEmpty) return [];
  return repo.search(query);
});

// -- Garage --

final garageVehiclesProvider =
    AsyncNotifierProvider<GarageNotifier, List<GarageVehicle>>(
  GarageNotifier.new,
);

class GarageNotifier extends AsyncNotifier<List<GarageVehicle>> {
  @override
  Future<List<GarageVehicle>> build() async {
    final repo = ref.read(garageRepositoryProvider);
    return repo.getAllVehicles();
  }

  Future<void> addVehicle(GarageVehicle vehicle) async {
    final repo = ref.read(garageRepositoryProvider);
    await repo.addVehicle(vehicle);
    state = AsyncData(await repo.getAllVehicles());
  }

  Future<void> removeVehicle(String id) async {
    final repo = ref.read(garageRepositoryProvider);
    await repo.deleteVehicle(id);
    state = AsyncData(await repo.getAllVehicles());
  }

  Future<void> toggleFavorite(String id) async {
    final repo = ref.read(garageRepositoryProvider);
    await repo.toggleFavorite(id);
    state = AsyncData(await repo.getAllVehicles());
  }

  Future<void> addMaintenance(
      String vehicleId, MaintenanceRecord record) async {
    final repo = ref.read(garageRepositoryProvider);
    await repo.addMaintenanceRecord(vehicleId, record);
    state = AsyncData(await repo.getAllVehicles());
  }
}

// -- Theme --

final isDarkModeProvider = NotifierProvider<DarkModeNotifier, bool>(
  DarkModeNotifier.new,
);

class DarkModeNotifier extends Notifier<bool> {
  @override
  bool build() => true;

  void toggle(bool value) => state = value;
}

// -- Navigation --

final selectedTabProvider = NotifierProvider<SelectedTabNotifier, int>(
  SelectedTabNotifier.new,
);

class SelectedTabNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void select(int index) => state = index;
}
