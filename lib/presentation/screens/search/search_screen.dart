// Search/Catalog screen with expandable tree and fuzzy search results.

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/providers/providers.dart';
import '../../../data/repositories/vehicle_repository.dart';
import '../../../data/models/vehicle_models.dart';
import '../../theme/app_theme.dart';
import '../../widgets/glass_card.dart';

class SearchScreen extends ConsumerStatefulWidget {
  final Function(EngineSearchResult) onResultTap;
  final Function(Brand) onBrandTap;

  const SearchScreen({
    super.key,
    required this.onResultTap,
    required this.onBrandTap,
  });

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = ref.watch(searchResultsProvider);
    final query = ref.watch(searchQueryProvider);
    final repo = ref.watch(vehicleRepositoryProvider);
    final brands = repo.getAllBrands();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.backgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              // Search header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.cardGlass,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: AppColors.cardGlassBorder,
                                width: 0.5,
                              ),
                            ),
                            child: TextField(
                              controller: _controller,
                              focusNode: _focusNode,
                              onChanged: (value) {
                                ref.read(searchQueryProvider.notifier).update(
                                    value);
                              },
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 15,
                              ),
                              decoration: InputDecoration(
                                hintText: 'Marke, Modell, Motor suchen...',
                                hintStyle: const TextStyle(
                                  color: AppColors.textMuted,
                                  fontSize: 15,
                                ),
                                prefixIcon: const Icon(
                                  Icons.search_rounded,
                                  color: AppColors.accent,
                                  size: 22,
                                ),
                                suffixIcon: query.isNotEmpty
                                    ? IconButton(
                                        icon: const Icon(Icons.clear_rounded,
                                            color: AppColors.textMuted,
                                            size: 20),
                                        onPressed: () {
                                          _controller.clear();
                                          ref
                                              .read(
                                                  searchQueryProvider.notifier)
                                              .update('');
                                        },
                                      )
                                    : null,
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 14),
                                filled: false,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Results or browse
              Expanded(
                child: query.trim().isEmpty
                    ? _buildBrowseView(brands)
                    : _buildSearchResults(results),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBrowseView(List<Brand> brands) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 100),
      itemCount: brands.length,
      itemBuilder: (context, index) {
        final brand = brands[index];
        return _BrandExpandableCard(
          brand: brand,
          onResultTap: widget.onResultTap,
        );
      },
    );
  }

  Widget _buildSearchResults(
      List<dynamic> results) {
    if (results.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off_rounded,
                size: 48, color: AppColors.textMuted.withValues(alpha: 0.5)),
            const SizedBox(height: 12),
            const Text(
              'Keine Ergebnisse gefunden',
              style: TextStyle(
                color: AppColors.textMuted,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Versuche eine andere Schreibweise',
              style: TextStyle(
                color: AppColors.textMuted,
                fontSize: 12,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 100),
      itemCount: results.length,
      itemBuilder: (context, index) {
        final result = results[index];
        final item = result.item as EngineSearchResult;
        return GlassCard(
          onTap: () => widget.onResultTap(item),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    item.brand.name.substring(0, 1),
                    style: const TextStyle(
                      color: AppColors.accent,
                      fontSize: 18,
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
                      item.displayTitle,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.subtitle,
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 12,
                      ),
                    ),
                    if (item.engine.wheelBoltTorqueNm != null) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.settings_rounded,
                              size: 12, color: AppColors.accent),
                          const SizedBox(width: 4),
                          Text(
                            'Radschrauben: ${item.engine.wheelBoltTorqueNm!.toInt()} Nm',
                            style: const TextStyle(
                              color: AppColors.accent,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              // Score indicator
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '${(result.score * 100).toInt()}%',
                  style: const TextStyle(
                    color: AppColors.success,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right_rounded,
                  color: AppColors.textMuted, size: 18),
            ],
          ),
        );
      },
    );
  }
}

class _BrandExpandableCard extends StatefulWidget {
  final Brand brand;
  final Function(EngineSearchResult) onResultTap;

  const _BrandExpandableCard({
    required this.brand,
    required this.onResultTap,
  });

  @override
  State<_BrandExpandableCard> createState() => _BrandExpandableCardState();
}

class _BrandExpandableCardState extends State<_BrandExpandableCard> {
  bool _expanded = false;
  final Map<String, bool> _chassisExpanded = {};

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GlassCard(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    widget.brand.name.substring(0, 1),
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
                child: Text(
                  widget.brand.name,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
              Icon(
                _expanded
                    ? Icons.expand_less_rounded
                    : Icons.expand_more_rounded,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ),
        if (_expanded)
          ...widget.brand.chassisList.map((chassis) => Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 24),
                    child: GlassCard(
                      onTap: () => setState(() {
                        _chassisExpanded[chassis.id] =
                            !(_chassisExpanded[chassis.id] ?? false);
                      }),
                      borderRadius: 12,
                      child: Row(
                        children: [
                          const Icon(Icons.directions_car_rounded,
                              color: AppColors.textSecondary, size: 18),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${chassis.chassisCode} – ${chassis.description ?? ''}',
                                  style: const TextStyle(
                                    color: AppColors.textPrimary,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  chassis.yearRange,
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            (_chassisExpanded[chassis.id] ?? false)
                                ? Icons.expand_less_rounded
                                : Icons.expand_more_rounded,
                            color: AppColors.textMuted,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_chassisExpanded[chassis.id] ?? false)
                    ...chassis.models.expand((model) => model.engines.map(
                          (engine) => Padding(
                            padding: const EdgeInsets.only(left: 48),
                            child: GlassCard(
                              onTap: () => widget.onResultTap(
                                EngineSearchResult(
                                  brand: widget.brand,
                                  chassis: chassis,
                                  model: model,
                                  engine: engine,
                                ),
                              ),
                              borderRadius: 10,
                              child: Row(
                                children: [
                                  const Icon(Icons.engineering_rounded,
                                      color: AppColors.accent, size: 16),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          model.modelName,
                                          style: const TextStyle(
                                            color: AppColors.textPrimary,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 13,
                                          ),
                                        ),
                                        Text(
                                          '${engine.engineCode} · ${engine.displacement}',
                                          style: const TextStyle(
                                            color: AppColors.textMuted,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (engine.wheelBoltTorqueNm != null)
                                    Text(
                                      '${engine.wheelBoltTorqueNm!.toInt()} Nm',
                                      style: const TextStyle(
                                        color: AppColors.accent,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  const SizedBox(width: 4),
                                  const Icon(Icons.chevron_right_rounded,
                                      color: AppColors.textMuted, size: 16),
                                ],
                              ),
                            ),
                          ),
                        )),
                ],
              )),
      ],
    );
  }
}
