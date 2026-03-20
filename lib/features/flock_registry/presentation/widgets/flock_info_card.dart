import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/enums.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/adaptive_text.dart';
import '../flock_providers.dart';

class FlockInfoCard extends ConsumerWidget {
  final int flockId;

  const FlockInfoCard({
    super.key,
    required this.flockId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flockAsync = ref.watch(flockByIdProvider(flockId));
    final compositionsAsync = ref.watch(flockCompositionsProvider(flockId));

    return flockAsync.when(
      data: (flock) {
        if (flock == null) {
          return const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: AdaptiveText('Lote no encontrado'),
            ),
          );
        }

        final age = DateTime.now().difference(flock.acquisitionDate).inDays +
            flock.initialAgeInDays;

        final purposeLabel = flock.purpose == FlockPurpose.postura
            ? 'Postura'
            : flock.purpose == FlockPurpose.engorde
                ? 'Engorde'
                : 'Mixto';

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.textDark.withOpacity(0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Status y nombre
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: flock.status == FlockStatus.activo
                                ? Colors.green
                                : Colors.grey,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: AdaptiveText(
                            flock.breed,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: AppColors.greenPrimary.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: AdaptiveText(
                            purposeLabel,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.greenPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Información básica
                    _InfoRow(
                      label: 'Propósito',
                      value: purposeLabel,
                    ),
                    _InfoRow(
                      label: 'Edad',
                      value: '$age días',
                    ),
                    _InfoRow(
                      label: 'Fecha de adquisición',
                      value:
                          '${flock.acquisitionDate.day}/${flock.acquisitionDate.month}/${flock.acquisitionDate.year}',
                    ),
                    _InfoRow(
                      label: 'Cantidad inicial',
                      value: '${flock.initialQuantity} aves',
                    ),
                    _InfoRow(
                      label: 'Cantidad actual',
                      value: '${flock.currentQuantity} aves',
                    ),
                    _InfoRow(
                      label: 'Mortalidad',
                      value: '${flock.mortalityCount} aves',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.textDark.withOpacity(0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AdaptiveText(
                      'Composición actual',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark.withOpacity(0.65),
                      ),
                    ),
                    const SizedBox(height: 8),
                    compositionsAsync.when(
                      data: (compositions) {
                        if (compositions.isEmpty) {
                          return const AdaptiveText(
                            'Sin composición registrada',
                            style: TextStyle(color: Colors.grey),
                          );
                        }

                        final total =
                            compositions.fold(0, (sum, comp) => sum + comp.quantity);

                        return Column(
                          children: compositions.map((comp) {
                            final percentage =
                                (comp.quantity / total * 100).toStringAsFixed(1);
                            return Container(
                              margin: const EdgeInsets.only(bottom: 6),
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF7FAF5),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: AdaptiveText(
                                      comp.category.label,
                                      style: const TextStyle(fontSize: 13),
                                    ),
                                  ),
                                  AdaptiveText(
                                    '${comp.quantity} ($percentage%)',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        );
                      },
                      loading: () => const Center(
                        child: Padding(
                          padding: EdgeInsets.all(8.0),
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      error: (error, stack) => AdaptiveText(
                        'Error al cargar composición',
                        style: TextStyle(color: Colors.red[700]),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (flock.notes != null && flock.notes!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.textDark.withOpacity(0.06),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AdaptiveText(
                        'Notas',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDark.withOpacity(0.65),
                        ),
                      ),
                      const SizedBox(height: 8),
                      _InfoRow(
                        label: 'Detalle',
                        value: flock.notes!,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        );
      },
      loading: () => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: AdaptiveText('Error: $error'),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: const Color(0xFFF7FAF5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 132,
            child: AdaptiveText(
              '$label:',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark.withOpacity(0.56),
              ),
            ),
          ),
          Expanded(
            child: AdaptiveText(
              value,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
