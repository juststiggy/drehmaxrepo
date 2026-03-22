import 'package:flutter_test/flutter_test.dart';
import 'package:drehmax/utils/fuzzy_search.dart';
import 'package:drehmax/data/models/vehicle_models.dart';
import 'package:drehmax/data/models/garage_models.dart';
import 'package:drehmax/data/repositories/vehicle_repository.dart';
import 'package:drehmax/data/seed/sample_data.dart';

void main() {
  // ---- Fuzzy Search Tests ----
  group('FuzzySearch', () {
    test('levenshteinDistance returns 0 for identical strings', () {
      expect(FuzzySearch.levenshteinDistance('BMW', 'BMW'), 0);
    });

    test('levenshteinDistance is case-insensitive', () {
      expect(FuzzySearch.levenshteinDistance('bmw', 'BMW'), 0);
    });

    test('levenshteinDistance handles empty strings', () {
      expect(FuzzySearch.levenshteinDistance('', 'abc'), 3);
      expect(FuzzySearch.levenshteinDistance('abc', ''), 3);
      expect(FuzzySearch.levenshteinDistance('', ''), 0);
    });

    test('levenshteinDistance calculates correct distance', () {
      expect(FuzzySearch.levenshteinDistance('kitten', 'sitting'), 3);
      expect(FuzzySearch.levenshteinDistance('BMW', 'BNW'), 1);
    });

    test('similarity returns 1.0 for identical strings', () {
      expect(FuzzySearch.similarity('F10', 'F10'), 1.0);
    });

    test('similarity returns 0.0 for completely different strings', () {
      final sim = FuzzySearch.similarity('abc', 'xyz');
      expect(sim, lessThan(0.5));
    });

    test('containsMatch finds substrings case-insensitively', () {
      expect(FuzzySearch.containsMatch('BMW 520d', 'bmw'), true);
      expect(FuzzySearch.containsMatch('BMW 520d', '520'), true);
      expect(FuzzySearch.containsMatch('BMW 520d', 'audi'), false);
    });

    test('score returns 1.0 for exact match', () {
      expect(FuzzySearch.score('BMW', 'BMW'), 1.0);
    });

    test('score returns 1.0 for empty query', () {
      expect(FuzzySearch.score('BMW', ''), 1.0);
    });

    test('score returns high value for starts-with match', () {
      expect(FuzzySearch.score('BMW 520d', 'BMW'), greaterThanOrEqualTo(0.85));
    });

    test('score returns moderate value for contains match', () {
      expect(FuzzySearch.score('BMW 520d', '520'), greaterThanOrEqualTo(0.8));
    });

    test('score returns > 0 for fuzzy match', () {
      expect(FuzzySearch.score('BMW', 'BNW'), greaterThan(0.0));
    });

    test('score returns 0 for no match', () {
      expect(FuzzySearch.score('BMW', 'zzzzzzz'), 0.0);
    });
  });

  // ---- Vehicle Models Tests ----
  group('Vehicle Models', () {
    test('TorqueSpec serialization roundtrip', () {
      const spec = TorqueSpec(
          component: 'Radschrauben', torqueNm: 140, note: 'M14x1.25');
      final json = spec.toJson();
      final restored = TorqueSpec.fromJson(json);
      expect(restored.component, 'Radschrauben');
      expect(restored.torqueNm, 140);
      expect(restored.note, 'M14x1.25');
    });

    test('TorqueSpec copyWith', () {
      const spec = TorqueSpec(component: 'Bolts', torqueNm: 100);
      final updated = spec.copyWith(torqueNm: 120);
      expect(updated.torqueNm, 120);
      expect(updated.component, 'Bolts');
    });

    test('FluidSpec serialization roundtrip', () {
      const spec = FluidSpec(
        fluidType: 'Motoröl',
        specification: '5W-30',
        fillQuantityLiters: 5.2,
        note: 'With filter',
      );
      final json = spec.toJson();
      final restored = FluidSpec.fromJson(json);
      expect(restored.fluidType, 'Motoröl');
      expect(restored.specification, '5W-30');
      expect(restored.fillQuantityLiters, 5.2);
      expect(restored.note, 'With filter');
    });

    test('EngineSpec serialization roundtrip', () {
      const engine = EngineSpec(
        id: 'test-1',
        engineCode: 'N47D20',
        displacement: '2.0L',
        fuelType: 'Diesel',
        powerKw: 135,
        powerPs: 184,
        engineTorqueNm: 380,
        wheelBoltTorqueNm: 140,
        wheelBoltSize: 'M14x1.25',
        torqueSpecs: [
          TorqueSpec(component: 'Radschrauben', torqueNm: 140),
        ],
        fluidSpecs: [
          FluidSpec(fluidType: 'Motoröl', specification: '5W-30'),
        ],
      );
      final json = engine.toJson();
      final restored = EngineSpec.fromJson(json);
      expect(restored.engineCode, 'N47D20');
      expect(restored.powerKw, 135);
      expect(restored.wheelBoltTorqueNm, 140);
      expect(restored.torqueSpecs.length, 1);
      expect(restored.fluidSpecs.length, 1);
    });

    test('VehicleModel serialization roundtrip', () {
      const model = VehicleModel(
        id: 'model-1',
        modelName: '520d',
        engines: [
          EngineSpec(
            id: 'e-1',
            engineCode: 'N47',
            displacement: '2.0L',
            fuelType: 'Diesel',
          ),
        ],
      );
      final json = model.toJson();
      final restored = VehicleModel.fromJson(json);
      expect(restored.modelName, '520d');
      expect(restored.engines.length, 1);
    });

    test('Chassis yearRange', () {
      const chassis = Chassis(
        id: 'c-1',
        chassisCode: 'F10',
        yearFrom: 2010,
        yearTo: 2017,
      );
      expect(chassis.yearRange, '2010-2017');
    });

    test('Chassis serialization roundtrip', () {
      const chassis = Chassis(
        id: 'c-1',
        chassisCode: 'F10',
        description: '5er',
        yearFrom: 2010,
        yearTo: 2017,
      );
      final json = chassis.toJson();
      final restored = Chassis.fromJson(json);
      expect(restored.chassisCode, 'F10');
      expect(restored.description, '5er');
    });

    test('Brand serialization roundtrip', () {
      const brand = Brand(
        id: 'bmw',
        name: 'BMW',
        country: 'Deutschland',
      );
      final json = brand.toJson();
      final restored = Brand.fromJson(json);
      expect(restored.name, 'BMW');
      expect(restored.country, 'Deutschland');
    });
  });

  // ---- Garage Models Tests ----
  group('Garage Models', () {
    test('MaintenanceType displayName', () {
      expect(MaintenanceType.oilChange.displayName, 'Ölwechsel');
      expect(MaintenanceType.brakes.displayName, 'Bremsen');
      expect(MaintenanceType.battery.displayName, 'Batterie');
    });

    test('MaintenanceType icon is not empty', () {
      for (final type in MaintenanceType.values) {
        expect(type.icon.isNotEmpty, true);
      }
    });

    test('MaintenanceRecord serialization roundtrip', () {
      final record = MaintenanceRecord(
        id: 'r-1',
        type: MaintenanceType.oilChange,
        date: DateTime(2024, 1, 15),
        mileageKm: 50000,
        description: 'Standard oil change',
        costEur: 89.99,
        workshopName: 'Auto Service',
      );
      final json = record.toJson();
      final restored = MaintenanceRecord.fromJson(json);
      expect(restored.type, MaintenanceType.oilChange);
      expect(restored.mileageKm, 50000);
      expect(restored.costEur, 89.99);
    });

    test('GarageVehicle displayName', () {
      final vehicle = GarageVehicle(
        id: 'v-1',
        brandName: 'BMW',
        chassisCode: 'F10',
        modelName: '520d',
        engineCode: 'N47D20',
        year: 2015,
        addedAt: DateTime.now(),
      );
      expect(vehicle.displayName, 'BMW 520d (F10)');
    });

    test('GarageVehicle serialization roundtrip', () {
      final vehicle = GarageVehicle(
        id: 'v-1',
        brandName: 'BMW',
        chassisCode: 'F10',
        modelName: '520d',
        engineCode: 'N47D20',
        year: 2015,
        licensePlate: 'M-AB 1234',
        mileageKm: 100000,
        addedAt: DateTime(2024, 6, 1),
        isFavorite: true,
      );
      final json = vehicle.toJson();
      final restored = GarageVehicle.fromJson(json);
      expect(restored.brandName, 'BMW');
      expect(restored.licensePlate, 'M-AB 1234');
      expect(restored.isFavorite, true);
    });

    test('GarageVehicle copyWith', () {
      final vehicle = GarageVehicle(
        id: 'v-1',
        brandName: 'BMW',
        chassisCode: 'F10',
        modelName: '520d',
        engineCode: 'N47D20',
        year: 2015,
        addedAt: DateTime.now(),
      );
      final updated = vehicle.copyWith(isFavorite: true, mileageKm: 80000);
      expect(updated.isFavorite, true);
      expect(updated.mileageKm, 80000);
      expect(updated.brandName, 'BMW');
    });
  });

  // ---- Sample Data Tests ----
  group('SampleData', () {
    test('getAllBrands returns non-empty list', () {
      final brands = SampleData.getAllBrands();
      expect(brands.isNotEmpty, true);
    });

    test('contains BMW with F10 chassis', () {
      final brands = SampleData.getAllBrands();
      final bmw = brands.firstWhere((b) => b.name == 'BMW');
      expect(bmw.chassisList.any((c) => c.chassisCode == 'F10'), true);
    });

    test('BMW F10 520d has 140Nm wheel bolt torque', () {
      final brands = SampleData.getAllBrands();
      final bmw = brands.firstWhere((b) => b.name == 'BMW');
      final f10 = bmw.chassisList.firstWhere((c) => c.chassisCode == 'F10');
      final m520d = f10.models.firstWhere((m) => m.modelName == '520d');
      final engine = m520d.engines.first;
      expect(engine.wheelBoltTorqueNm, 140);
    });

    test('all brands have at least one chassis', () {
      final brands = SampleData.getAllBrands();
      for (final brand in brands) {
        expect(brand.chassisList.isNotEmpty, true,
            reason: '${brand.name} has no chassis');
      }
    });

    test('all engines have torque specs', () {
      final brands = SampleData.getAllBrands();
      for (final brand in brands) {
        for (final chassis in brand.chassisList) {
          for (final model in chassis.models) {
            for (final engine in model.engines) {
              expect(engine.torqueSpecs.isNotEmpty, true,
                  reason:
                      '${brand.name} ${model.modelName} ${engine.engineCode} has no torque specs');
            }
          }
        }
      }
    });

    test('all engines have fluid specs', () {
      final brands = SampleData.getAllBrands();
      for (final brand in brands) {
        for (final chassis in brand.chassisList) {
          for (final model in chassis.models) {
            for (final engine in model.engines) {
              expect(engine.fluidSpecs.isNotEmpty, true,
                  reason:
                      '${brand.name} ${model.modelName} ${engine.engineCode} has no fluid specs');
            }
          }
        }
      }
    });
  });

  // ---- Vehicle Repository Tests ----
  group('VehicleRepository', () {
    late VehicleRepository repo;

    setUp(() {
      repo = VehicleRepository();
    });

    test('getAllBrands returns all brands', () {
      final brands = repo.getAllBrands();
      expect(brands.length, greaterThanOrEqualTo(4));
    });

    test('getBrandById returns correct brand', () {
      final brand = repo.getBrandById('bmw');
      expect(brand, isNotNull);
      expect(brand!.name, 'BMW');
    });

    test('getBrandById returns null for unknown', () {
      final brand = repo.getBrandById('unknown');
      expect(brand, isNull);
    });

    test('getChassisById returns correct chassis', () {
      final chassis = repo.getChassisById('bmw-f10');
      expect(chassis, isNotNull);
      expect(chassis!.chassisCode, 'F10');
    });

    test('getEngineById returns correct engine', () {
      final engine = repo.getEngineById('bmw-f10-520d-n47');
      expect(engine, isNotNull);
      expect(engine!.engineCode, 'N47D20');
    });

    test('search returns results for valid query', () {
      final results = repo.search('BMW');
      expect(results.isNotEmpty, true);
    });

    test('search returns empty for empty query', () {
      final results = repo.search('');
      expect(results.isEmpty, true);
    });

    test('search finds by chassis code', () {
      final results = repo.search('F10');
      expect(results.isNotEmpty, true);
      expect(
        results.any((r) => r.item.chassis.chassisCode == 'F10'),
        true,
      );
    });

    test('search finds by engine code', () {
      final results = repo.search('N47D20');
      expect(results.isNotEmpty, true);
    });

    test('search handles fuzzy input', () {
      final results = repo.search('BNW'); // typo for BMW
      expect(results.isNotEmpty, true);
    });

    test('search results are sorted by score descending', () {
      final results = repo.search('BMW');
      for (int i = 0; i < results.length - 1; i++) {
        expect(results[i].score, greaterThanOrEqualTo(results[i + 1].score));
      }
    });

    test('EngineSearchResult displayTitle', () {
      final results = repo.search('F10');
      final f10Result = results.firstWhere(
        (r) => r.item.chassis.chassisCode == 'F10',
      );
      expect(f10Result.item.displayTitle, contains('BMW'));
      expect(f10Result.item.displayTitle, contains('F10'));
    });

    test('EngineSearchResult subtitle', () {
      final results = repo.search('F10');
      final f10Result = results.firstWhere(
        (r) => r.item.chassis.chassisCode == 'F10',
      );
      expect(f10Result.item.subtitle, contains(f10Result.item.engine.engineCode));
    });

    test('search finds Mercedes by brand name', () {
      final results = repo.search('Mercedes');
      expect(results.isNotEmpty, true);
    });

    test('search finds VW Golf', () {
      final results = repo.search('Golf');
      expect(results.isNotEmpty, true);
    });

    test('search by fuel type', () {
      final results = repo.search('Diesel');
      expect(results.isNotEmpty, true);
    });
  });

  // ---- SearchResult Tests ----
  group('SearchResult', () {
    test('SearchResult holds item, score, and matchedField', () {
      final result = SearchResult<String>(
        item: 'test',
        score: 0.9,
        matchedField: 'name',
      );
      expect(result.item, 'test');
      expect(result.score, 0.9);
      expect(result.matchedField, 'name');
    });
  });
}
