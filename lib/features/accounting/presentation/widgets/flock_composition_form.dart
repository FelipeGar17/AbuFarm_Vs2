import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/enums.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../flock_registry/presentation/flock_providers.dart';
import '../utils/income_helpers.dart';

class FlockCompositionForm extends ConsumerWidget {
  final int? selectedFlockId;
  final ValueChanged<int?> onFlockChanged;
  final Map<FlockCategory, int> saleQuantities;
  final ValueChanged<Map<FlockCategory, int>> onQuantitiesChanged;

  const FlockCompositionForm({
    super.key,
    required this.selectedFlockId,
    required this.onFlockChanged,
    required this.saleQuantities,
    required this.onQuantitiesChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFlocksAsync = ref.watch(activeFlocsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Lote',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark.withOpacity(0.65),
          ),
        ),
        const SizedBox(height: 8),
        activeFlocksAsync.when(
          data: (flocks) {
            if (flocks.isEmpty) {
              return Text(
                'No hay lotes activos',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textDark.withOpacity(0.55),
                ),
              );
            }
            return DropdownButtonFormField<int>(
              value: selectedFlockId,
              isExpanded: true,
              style: const TextStyle(fontSize: 13, color: AppColors.textDark),
              dropdownColor: Colors.white,
              decoration: _fieldDecoration('Selecciona un lote'),
              selectedItemBuilder: (context) {
                return flocks.map((flock) {
                  return Text(
                    '${flock.breed} (${flock.currentQuantity} aves)',
                    style: const TextStyle(fontSize: 13, color: AppColors.textDark),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  );
                }).toList();
              },
              items: flocks.map((flock) {
                return DropdownMenuItem(
                  value: flock.id,
                  child: Text(
                    '${flock.breed} - ${flock.species} (${flock.currentQuantity} aves)',
                    style: const TextStyle(fontSize: 13, color: AppColors.textDark),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
              onChanged: onFlockChanged,
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          ),
          error: (e, _) => Text(
            'Error: $e',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textDark.withOpacity(0.6),
            ),
          ),
        ),
        const SizedBox(height: 16),
        if (selectedFlockId != null)
          _FlockCompositionDetails(
            flockId: selectedFlockId!,
            saleQuantities: saleQuantities,
            onQuantitiesChanged: onQuantitiesChanged,
          ),
      ],
    );
  }
}

class _FlockCompositionDetails extends ConsumerWidget {
  final int flockId;
  final Map<FlockCategory, int> saleQuantities;
  final ValueChanged<Map<FlockCategory, int>> onQuantitiesChanged;

  const _FlockCompositionDetails({
    required this.flockId,
    required this.saleQuantities,
    required this.onQuantitiesChanged,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final compositionAsync = ref.watch(flockCompositionsProvider(flockId));

    return compositionAsync.when(
      data: (compositions) {
        if (compositions.isEmpty) {
          return Text(
            'No hay datos de composición',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textDark.withOpacity(0.55),
            ),
          );
        }

        // Filtrar solo las categorías que tienen aves disponibles
        final availableCategories = FlockCategory.values.where((category) {
          final available = _getCategoryQuantity(compositions, category);
          return available > 0;
        }).toList();

        if (availableCategories.isEmpty) {
          return Text(
            'No hay aves disponibles en este lote',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textDark.withOpacity(0.55),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Cantidad a vender por categoría',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark.withOpacity(0.65),
              ),
            ),
            const SizedBox(height: 8),
            ...availableCategories.map((category) {
              final available = _getCategoryQuantity(compositions, category);

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7FAF5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.textDark.withOpacity(0.08)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.label_important_outline_rounded, size: 16),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              IncomeHelpers.getFlockCategoryLabel(category),
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textDark,
                              ),
                            ),
                          ),
                          Text(
                            'Disponibles: $available',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.textDark.withOpacity(0.58),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        initialValue: (saleQuantities[category] ?? 0) > 0
                            ? (saleQuantities[category] ?? 0).toString()
                            : '',
                        style: const TextStyle(fontSize: 13),
                        decoration: _fieldDecoration('Cantidad a vender').copyWith(
                          suffixText: '/$available',
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        onChanged: (value) {
                          final qty = int.tryParse(value) ?? 0;
                          final newQuantities =
                              Map<FlockCategory, int>.from(saleQuantities);
                          newQuantities[category] = qty;
                          onQuantitiesChanged(newQuantities);
                        },
                        validator: (value) {
                          final qty = int.tryParse(value ?? '0') ?? 0;
                          if (qty > available) {
                            return 'Máximo: $available';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        );
      },
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      ),
      error: (e, _) => Text(
        'Error: $e',
        style: TextStyle(
          fontSize: 12,
          color: AppColors.textDark.withOpacity(0.6),
        ),
      ),
    );
  }

  int _getCategoryQuantity(
      List<FlockComposition> compositions, FlockCategory category) {
    final comp =
        compositions.where((c) => c.category == category).firstOrNull;
    return comp?.quantity ?? 0;
  }
}

InputDecoration _fieldDecoration(String hint) {
  return InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(
      fontSize: 12,
      color: AppColors.textDark.withOpacity(0.42),
    ),
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: AppColors.textDark.withOpacity(0.12)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.greenPrimary, width: 1.3),
    ),
  );
}
