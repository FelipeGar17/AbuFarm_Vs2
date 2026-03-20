import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/enums.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/adaptive_text.dart';
import '../../../../shared/widgets/app_feedback_snackbar.dart';
import '../../data/flock_repository.dart';
import '../flock_providers.dart';

void showReclassificationDialog(BuildContext context, int flockId) {
  showDialog(
    context: context,
    builder: (context) => _ReclassificationDialog(flockId: flockId),
  );
}

class _ReclassificationDialog extends ConsumerStatefulWidget {
  final int flockId;

  const _ReclassificationDialog({required this.flockId});

  @override
  ConsumerState<_ReclassificationDialog> createState() =>
      _ReclassificationDialogState();
}

class _ReclassificationDialogState
    extends ConsumerState<_ReclassificationDialog> {
  final _quantityController = TextEditingController();
  final _notesController = TextEditingController();
  FlockCategory? _fromCategory;
  FlockCategory? _toCategory;

  @override
  void dispose() {
    _quantityController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final compositionsAsync =
        ref.watch(flockCompositionsProvider(widget.flockId));

    return AlertDialog(
      backgroundColor: AppColors.backgroundSoft,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: Row(
        children: const [
          Icon(Icons.swap_horiz_rounded, color: Color(0xFFF57C00), size: 22),
          SizedBox(width: 8),
          Flexible(
            child: Text(
              'Reclasificar Aves',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
            const AdaptiveText(
              'Seleccione la categoría origen y destino para reclasificar',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            compositionsAsync.when(
              data: (compositions) {
                if (compositions.isEmpty) {
                  return const AdaptiveText(
                    'Sin composición registrada',
                    style: TextStyle(color: Colors.orange),
                  );
                }
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue[200]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AdaptiveText(
                        'Composición actual:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...compositions.map((comp) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AdaptiveText(
                                  comp.category.label,
                                  style: const TextStyle(fontSize: 12),
                                ),
                                AdaptiveText(
                                  '${comp.quantity} aves',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          )),
                    ],
                  ),
                );
              },
              loading: () => const CircularProgressIndicator(),
              error: (_, __) => const AdaptiveText(
                'Error al cargar composición',
                style: TextStyle(color: Colors.red),
              ),
            ),
            const SizedBox(height: 16),
            compositionsAsync.when(
              data: (compositions) {
                // Agrupar por categoría para evitar duplicados
                final Map<FlockCategory, int> grouped = {};
                for (final comp in compositions) {
                  grouped[comp.category] = (grouped[comp.category] ?? 0) + comp.quantity;
                }
                
                // Resetear _fromCategory si ya no existe en la composición actual
                if (_fromCategory != null && !grouped.containsKey(_fromCategory)) {
                  _fromCategory = null;
                }
                
                return DropdownButtonFormField<FlockCategory>(
                  value: _fromCategory,
                  isExpanded: true,
                  style: const TextStyle(fontSize: 13, color: Colors.black87),
                  decoration: _inputDecoration(
                    labelText: 'Desde *',
                    prefixIcon: const Icon(Icons.call_received_rounded, size: 18),
                  ),
                  items: grouped.entries.map((entry) {
                    return DropdownMenuItem(
                      value: entry.key,
                      child: AdaptiveText(
                        '${entry.key.label} (${entry.value} aves)',
                        style: const TextStyle(fontSize: 13),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() => _fromCategory = value);
                  },
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<FlockCategory>(
              value: _toCategory,
              isExpanded: true,
              style: const TextStyle(fontSize: 13, color: Colors.black87),
              decoration: _inputDecoration(
                labelText: 'Hacia',
                prefixIcon: const Icon(Icons.call_made_rounded, size: 18),
              ),
              items: FlockCategory.values.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: AdaptiveText(
                    category.label,
                    style: const TextStyle(fontSize: 13),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() => _toCategory = value);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _quantityController,
              style: const TextStyle(fontSize: 13),
              keyboardType: TextInputType.number,
              decoration: _inputDecoration(
                labelText: 'Cantidad de aves *',
                prefixIcon: const Icon(Icons.numbers_rounded, size: 18),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notesController,
              style: const TextStyle(fontSize: 13),
              decoration: _inputDecoration(
                labelText: 'Notas (opcional)',
                prefixIcon: const Icon(Icons.sticky_note_2_outlined, size: 18),
              ),
              maxLines: 2,
            ),
          ],
        ),
      ),
    ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.textDark,
          ),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFFF57C00),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onPressed: () async {
            if (_fromCategory == null || _toCategory == null) {
              showAppFeedbackSnackBar(
                context,
                message: 'Seleccione ambas categorías',
                type: AppFeedbackType.warning,
                forceOverlay: true,
              );
              return;
            }
            if (_fromCategory == _toCategory) {
              showAppFeedbackSnackBar(
                context,
                message: 'Las categorías deben ser diferentes',
                type: AppFeedbackType.warning,
                forceOverlay: true,
              );
              return;
            }
            final quantity = int.tryParse(_quantityController.text);
            if (quantity == null || quantity <= 0) {
              showAppFeedbackSnackBar(
                context,
                message: 'Ingrese una cantidad válida',
                type: AppFeedbackType.warning,
                forceOverlay: true,
              );
              return;
            }
            try {
              await ref.read(flockRepositoryProvider).reclassifyBirds(
                    flockId: widget.flockId,
                    fromCategory: _fromCategory!,
                    toCategory: _toCategory!,
                    quantity: quantity,
                    date: DateTime.now(),
                    notes: _notesController.text.isEmpty
                        ? null
                        : _notesController.text,
                  );
              ref.invalidate(flockByIdProvider(widget.flockId));
              if (context.mounted) {
                Navigator.pop(context);
                showAppFeedbackSnackBar(
                  context,
                  message:
                      '$quantity aves: ${_fromCategory!.label} -> ${_toCategory!.label}',
                  type: AppFeedbackType.success,
                );
              }
            } catch (e) {
              if (context.mounted) {
                showAppFeedbackSnackBar(
                  context,
                  message: 'Error: $e',
                  type: AppFeedbackType.error,
                  forceOverlay: true,
                );
              }
            }
          },
          child: const Text('Reclasificar'),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration({
    required String labelText,
    required Widget prefixIcon,
  }) {
    return InputDecoration(
      labelText: labelText,
      prefixIcon: prefixIcon,
      isDense: true,
      filled: true,
      fillColor: Colors.white,
      labelStyle: const TextStyle(fontSize: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.textDark.withOpacity(0.15)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFF57C00), width: 1.4),
      ),
    );
  }
}
