// Vehicle detail screen showing full spec sheet with torque values, fluids, etc.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/repositories/vehicle_repository.dart';
import '../../../data/models/garage_models.dart';
import '../../../data/providers/providers.dart';
import '../../theme/app_theme.dart';
import '../../widgets/glass_card.dart';
import 'package:uuid/uuid.dart';

class VehicleDetailScreen extends ConsumerWidget {
  final EngineSearchResult result;

  const VehicleDetailScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final engine = result.engine;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // App Bar
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios_rounded,
                            color: AppColors.textPrimary, size: 20),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              result.displayTitle,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w700,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              result.subtitle,
                              style: const TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline_rounded,
                            color: AppColors.accent, size: 24),
                        onPressed: () => _addToGarage(context, ref),
                        tooltip: 'Zur Garage hinzufügen',
                      ),
                    ],
                  ),
                ),
              ),

              // Power specs card
              SliverToBoxAdapter(
                child: GlassCard(
                  margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.speed_rounded,
                              color: AppColors.accent, size: 18),
                          SizedBox(width: 8),
                          Text(
                            'Motorleistung',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _specBadge(
                              '${engine.powerKw ?? "–"} kW', 'Leistung'),
                          const SizedBox(width: 8),
                          _specBadge(
                              '${engine.powerPs ?? "–"} PS', 'Leistung'),
                          const SizedBox(width: 8),
                          _specBadge('${engine.engineTorqueNm ?? "–"} Nm',
                              'Drehmoment'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _specBadge(engine.displacement, 'Hubraum'),
                          const SizedBox(width: 8),
                          _specBadge(engine.fuelType, 'Kraftstoff'),
                          const SizedBox(width: 8),
                          _specBadge(engine.engineCode, 'Motorcode'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Wheel bolt torque (highlighted)
              if (engine.wheelBoltTorqueNm != null)
                SliverToBoxAdapter(
                  child: GlassCard(
                    margin: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                    borderColor: AppColors.accent.withValues(alpha: 0.5),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            gradient: AppColors.accentGradient,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.settings_rounded,
                              color: Colors.white, size: 22),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Radschrauben',
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                              if (engine.wheelBoltSize != null)
                                Text(
                                  engine.wheelBoltSize!,
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 12,
                                  ),
                                ),
                              if (engine.wheelBoltNote != null)
                                Text(
                                  engine.wheelBoltNote!,
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 11,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Text(
                          '${engine.wheelBoltTorqueNm!.toInt()} Nm',
                          style: const TextStyle(
                            color: AppColors.accent,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Torque specs
              if (engine.torqueSpecs.isNotEmpty) ...[
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: Row(
                      children: [
                        Icon(Icons.build_rounded,
                            color: AppColors.accent, size: 16),
                        SizedBox(width: 8),
                        Text(
                          'Anzugsmomente',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final spec = engine.torqueSpecs[index];
                      return GlassCard(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 3),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    spec.component,
                                    style: const TextStyle(
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                  if (spec.note != null)
                                    Text(
                                      spec.note!,
                                      style: const TextStyle(
                                        color: AppColors.textMuted,
                                        fontSize: 11,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Text(
                              spec.torqueNm > 0
                                  ? '${spec.torqueNm.toInt()} Nm'
                                  : 'N/A',
                              style: TextStyle(
                                color: spec.torqueNm > 0
                                    ? AppColors.accent
                                    : AppColors.textMuted,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    childCount: engine.torqueSpecs.length,
                  ),
                ),
              ],

              // Fluids
              if (engine.fluidSpecs.isNotEmpty) ...[
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
                    child: Row(
                      children: [
                        Icon(Icons.water_drop_rounded,
                            color: AppColors.accent, size: 16),
                        SizedBox(width: 8),
                        Text(
                          'Betriebsstoffe & Füllmengen',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final fluid = engine.fluidSpecs[index];
                      return GlassCard(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 3),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    fluid.fluidType,
                                    style: const TextStyle(
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    fluid.specification,
                                    style: const TextStyle(
                                      color: AppColors.accent,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  if (fluid.note != null)
                                    Text(
                                      fluid.note!,
                                      style: const TextStyle(
                                        color: AppColors.textMuted,
                                        fontSize: 11,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            if (fluid.fillQuantityLiters != null)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    '${fluid.fillQuantityLiters} L',
                                    style: const TextStyle(
                                      color: AppColors.textPrimary,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const Text(
                                    'Füllmenge',
                                    style: TextStyle(
                                      color: AppColors.textMuted,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      );
                    },
                    childCount: engine.fluidSpecs.length,
                  ),
                ),
              ],

              // Additional specs
              if (engine.additionalSpecs.isNotEmpty) ...[
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline_rounded,
                            color: AppColors.accent, size: 16),
                        SizedBox(width: 8),
                        Text(
                          'Weitere Daten',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final entry =
                          engine.additionalSpecs.entries.elementAt(index);
                      return GlassCard(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 3),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              entry.key,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              entry.value,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    childCount: engine.additionalSpecs.length,
                  ),
                ),
              ],

              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _specBadge(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 10,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _addToGarage(BuildContext context, WidgetRef ref) {
    final vehicle = GarageVehicle(
      id: const Uuid().v4(),
      brandName: result.brand.name,
      chassisCode: result.chassis.chassisCode,
      modelName: result.model.modelName,
      engineCode: result.engine.engineCode,
      year: result.chassis.yearFrom,
      addedAt: DateTime.now(),
    );

    ref.read(garageVehiclesProvider.notifier).addVehicle(vehicle);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${vehicle.displayName} zur Garage hinzugefügt',
          style: const TextStyle(color: AppColors.textPrimary),
        ),
        backgroundColor: AppColors.surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
