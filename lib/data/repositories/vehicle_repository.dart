// Repository for vehicle data access.

import '../models/vehicle_models.dart';
import '../seed/sample_data.dart';
import '../../utils/fuzzy_search.dart';

class VehicleRepository {
  List<Brand>? _cachedBrands;

  /// Get all brands from the database.
  List<Brand> getAllBrands() {
    _cachedBrands ??= SampleData.getAllBrands();
    return _cachedBrands!;
  }

  /// Get a brand by its ID.
  Brand? getBrandById(String id) {
    return getAllBrands().where((b) => b.id == id).firstOrNull;
  }

  /// Get a chassis by its ID.
  Chassis? getChassisById(String id) {
    for (final brand in getAllBrands()) {
      for (final chassis in brand.chassisList) {
        if (chassis.id == id) return chassis;
      }
    }
    return null;
  }

  /// Get an engine by its ID.
  EngineSpec? getEngineById(String id) {
    for (final brand in getAllBrands()) {
      for (final chassis in brand.chassisList) {
        for (final model in chassis.models) {
          for (final engine in model.engines) {
            if (engine.id == id) return engine;
          }
        }
      }
    }
    return null;
  }

  /// Fuzzy search across all vehicle data.
  /// Returns scored results sorted by relevance.
  List<SearchResult<EngineSearchResult>> search(String query) {
    if (query.trim().isEmpty) return [];

    final results = <SearchResult<EngineSearchResult>>[];

    for (final brand in getAllBrands()) {
      for (final chassis in brand.chassisList) {
        for (final model in chassis.models) {
          for (final engine in model.engines) {
            // Score against multiple fields
            double bestScore = 0.0;
            String bestField = '';

            final fields = {
              'brand': brand.name,
              'chassis': chassis.chassisCode,
              'chassisDesc': chassis.description ?? '',
              'model': model.modelName,
              'engine': engine.engineCode,
              'displacement': engine.displacement,
              'fuelType': engine.fuelType,
            };

            for (final entry in fields.entries) {
              if (entry.value.isEmpty) continue;
              final s = FuzzySearch.score(entry.value, query);
              if (s > bestScore) {
                bestScore = s;
                bestField = entry.key;
              }
            }

            // Also try combined string
            final combined =
                '${brand.name} ${chassis.chassisCode} ${model.modelName} ${engine.engineCode}';
            final combinedScore = FuzzySearch.score(combined, query);
            if (combinedScore > bestScore) {
              bestScore = combinedScore;
              bestField = 'combined';
            }

            if (bestScore > 0.3) {
              results.add(SearchResult(
                item: EngineSearchResult(
                  brand: brand,
                  chassis: chassis,
                  model: model,
                  engine: engine,
                ),
                score: bestScore,
                matchedField: bestField,
              ));
            }
          }
        }
      }
    }

    results.sort((a, b) => b.score.compareTo(a.score));
    return results;
  }
}

/// A flat search result containing the full hierarchy path.
class EngineSearchResult {
  final Brand brand;
  final Chassis chassis;
  final VehicleModel model;
  final EngineSpec engine;

  const EngineSearchResult({
    required this.brand,
    required this.chassis,
    required this.model,
    required this.engine,
  });

  String get displayTitle =>
      '${brand.name} ${model.modelName} (${chassis.chassisCode})';

  String get subtitle =>
      '${engine.engineCode} · ${engine.displacement} · ${engine.fuelType}';
}
