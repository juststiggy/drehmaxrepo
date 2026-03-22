// Garage screen: user's saved vehicles, maintenance tracker, service book.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/garage_models.dart';
import '../../../data/providers/providers.dart';
import '../../theme/app_theme.dart';
import '../../widgets/glass_card.dart';

class GarageScreen extends ConsumerWidget {
  const GarageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vehiclesAsync = ref.watch(garageVehiclesProvider);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 4),
                child: Text(
                  'Meine Garage',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 20, 16),
                child: Text(
                  'Fahrzeuge & Wartungshistorie',
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 13,
                  ),
                ),
              ),

              Expanded(
                child: vehiclesAsync.when(
                  data: (vehicles) {
                    if (vehicles.isEmpty) {
                      return _buildEmptyState(context);
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.only(bottom: 100),
                      itemCount: vehicles.length,
                      itemBuilder: (context, index) {
                        final vehicle = vehicles[index];
                        return _VehicleCard(vehicle: vehicle);
                      },
                    );
                  },
                  loading: () => const Center(
                    child: CircularProgressIndicator(color: AppColors.accent),
                  ),
                  error: (e, _) => Center(
                    child: Text(
                      'Fehler: $e',
                      style: const TextStyle(color: AppColors.error),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.garage_rounded,
              size: 64, color: AppColors.textMuted.withValues(alpha: 0.3)),
          const SizedBox(height: 16),
          const Text(
            'Noch keine Fahrzeuge',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Füge ein Fahrzeug über die Suche\noder den Katalog hinzu.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textMuted,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _VehicleCard extends ConsumerStatefulWidget {
  final GarageVehicle vehicle;

  const _VehicleCard({required this.vehicle});

  @override
  ConsumerState<_VehicleCard> createState() => _VehicleCardState();
}

class _VehicleCardState extends ConsumerState<_VehicleCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final v = widget.vehicle;

    return Column(
      children: [
        GlassCard(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.accent.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        v.brandName.substring(0, 1),
                        style: const TextStyle(
                          color: AppColors.accent,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          v.displayName,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          '${v.engineCode} · ${v.year}',
                          style: const TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Favorite toggle
                  IconButton(
                    icon: Icon(
                      v.isFavorite
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                      color:
                          v.isFavorite ? AppColors.warning : AppColors.textMuted,
                      size: 22,
                    ),
                    onPressed: () {
                      ref
                          .read(garageVehiclesProvider.notifier)
                          .toggleFavorite(v.id);
                    },
                  ),
                  Icon(
                    _expanded
                        ? Icons.expand_less_rounded
                        : Icons.expand_more_rounded,
                    color: AppColors.textMuted,
                    size: 20,
                  ),
                ],
              ),
              if (v.licensePlate != null || v.mileageKm != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    if (v.licensePlate != null)
                      _infoPill(Icons.confirmation_number_outlined,
                          v.licensePlate!),
                    if (v.mileageKm != null)
                      _infoPill(
                          Icons.speed_rounded, '${v.mileageKm} km'),
                  ],
                ),
              ],
            ],
          ),
        ),

        // Expanded: maintenance records
        if (_expanded) ...[
          // Add maintenance button
          Padding(
            padding: const EdgeInsets.only(left: 24),
            child: GlassCard(
              onTap: () => _showAddMaintenanceDialog(context),
              borderRadius: 12,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_circle_outline_rounded,
                      color: AppColors.accent, size: 18),
                  SizedBox(width: 8),
                  Text(
                    'Wartung hinzufügen',
                    style: TextStyle(
                      color: AppColors.accent,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Existing records
          ...v.maintenanceRecords.reversed.map((record) => Padding(
                padding: const EdgeInsets.only(left: 24),
                child: GlassCard(
                  borderRadius: 12,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Row(
                    children: [
                      Text(
                        record.type.icon,
                        style: const TextStyle(fontSize: 20),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              record.type.displayName,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              _formatDate(record.date),
                              style: const TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 11,
                              ),
                            ),
                            if (record.description != null)
                              Text(
                                record.description!,
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 11,
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (record.costEur != null)
                        Text(
                          '${record.costEur!.toStringAsFixed(0)} €',
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                    ],
                  ),
                ),
              )),

          // Delete button
          Padding(
            padding: const EdgeInsets.only(left: 24),
            child: GlassCard(
              onTap: () => _confirmDelete(context),
              borderRadius: 12,
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.delete_outline_rounded,
                      color: AppColors.error, size: 18),
                  SizedBox(width: 8),
                  Text(
                    'Fahrzeug entfernen',
                    style: TextStyle(
                      color: AppColors.error,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _infoPill(IconData icon, String text) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: AppColors.textMuted),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
  }

  void _showAddMaintenanceDialog(BuildContext context) {
    MaintenanceType selectedType = MaintenanceType.oilChange;
    final descController = TextEditingController();
    final costController = TextEditingController();
    final mileageController = TextEditingController();

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
              20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Wartung hinzufügen',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 16),
              // Type selector
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: MaintenanceType.values.map((type) {
                  return GlassChip(
                    label: '${type.icon} ${type.displayName}',
                    selected: selectedType == type,
                    onTap: () =>
                        setModalState(() => selectedType = type),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: descController,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: const InputDecoration(
                  hintText: 'Beschreibung (optional)',
                  hintStyle: TextStyle(color: AppColors.textMuted),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: costController,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: AppColors.textPrimary),
                      decoration: const InputDecoration(
                        hintText: 'Kosten (€)',
                        hintStyle: TextStyle(color: AppColors.textMuted),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: mileageController,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: AppColors.textPrimary),
                      decoration: const InputDecoration(
                        hintText: 'km-Stand',
                        hintStyle: TextStyle(color: AppColors.textMuted),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    final record = MaintenanceRecord(
                      id: const Uuid().v4(),
                      type: selectedType,
                      date: DateTime.now(),
                      description: descController.text.isNotEmpty
                          ? descController.text
                          : null,
                      costEur: double.tryParse(costController.text),
                      mileageKm: int.tryParse(mileageController.text),
                    );
                    ref
                        .read(garageVehiclesProvider.notifier)
                        .addMaintenance(widget.vehicle.id, record);
                    Navigator.of(context).pop();
                  },
                  child: const Text('Speichern'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text(
          'Fahrzeug entfernen?',
          style: TextStyle(color: AppColors.textPrimary),
        ),
        content: Text(
          '${widget.vehicle.displayName} wird aus der Garage entfernt.',
          style: const TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Abbrechen',
                style: TextStyle(color: AppColors.textMuted)),
          ),
          TextButton(
            onPressed: () {
              ref
                  .read(garageVehiclesProvider.notifier)
                  .removeVehicle(widget.vehicle.id);
              Navigator.of(context).pop();
            },
            child: const Text('Entfernen',
                style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}
