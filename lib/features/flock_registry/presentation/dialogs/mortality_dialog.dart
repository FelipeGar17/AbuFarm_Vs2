import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/enums.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/adaptive_text.dart';
import '../../../../shared/widgets/app_feedback_snackbar.dart';
import '../../data/flock_repository.dart';
import '../flock_providers.dart';

void showMortalityDialog(BuildContext context, int flockId) {
  showDialog(
    context: context,
    builder: (context) => _MortalityDialog(flockId: flockId),
  );
}

class _MortalityDialog extends ConsumerStatefulWidget {
  final int flockId;

  const _MortalityDialog({required this.flockId});

  @override
  ConsumerState<_MortalityDialog> createState() => _MortalityDialogState();
}

class _MortalityDialogState extends ConsumerState<_MortalityDialog> {
  final _quantityController = TextEditingController();
  final _notesController = TextEditingController();
  FlockCategory? _category;

  @override
  void dispose() {
    _quantityController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final compositionsAsync = ref.watch(flockCompositionsProvider(widget.flockId));

    return AlertDialog(
      backgroundColor: AppColors.backgroundSoft,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: Row(
        children: const [
          Icon(Icons.warning_amber_rounded, color: Color(0xFFD32F2F), size: 22),
          SizedBox(width: 8),
          Flexible(
            child: Text(
              'Registrar Mortalidad',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            compositionsAsync.when(
              data: (compositions) {
                // Agrupar por categoría
                final Map<FlockCategory, int> grouped = {};
                for (final comp in compositions) {
                  grouped[comp.category] = (grouped[comp.category] ?? 0) + comp.quantity;
                }
                
                // Resetear si no existe
                if (_category != null && !grouped.containsKey(_category)) {
                  _category = null;
                }
                
                return DropdownButtonFormField<FlockCategory>(
                  value: _category,
                  isExpanded: true,
                  style: const TextStyle(fontSize: 13, color: Colors.black87),
                  decoration: _inputDecoration(
                    labelText: 'Categoría',
                    prefixIcon: const Icon(Icons.category_rounded, size: 18),
                    helperText: 'Opcional: deja vacío para descontar proporcionalmente',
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
                    setState(() => _category = value);
                  },
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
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
            backgroundColor: const Color(0xFFD32F2F),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onPressed: () async {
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
              await ref.read(flockRepositoryProvider).registerMortality(
                    flockId: widget.flockId,
                    quantity: quantity,
                    category: _category,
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
                  message: 'Mortalidad registrada',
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
          child: const Text('Registrar'),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration({
    required String labelText,
    required Widget prefixIcon,
    String? helperText,
  }) {
    return InputDecoration(
      labelText: labelText,
      helperText: helperText,
      helperMaxLines: 3,
      prefixIcon: prefixIcon,
      isDense: true,
      filled: true,
      fillColor: Colors.white,
      labelStyle: const TextStyle(fontSize: 12),
      helperStyle: const TextStyle(fontSize: 11),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.textDark.withOpacity(0.15)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFD32F2F), width: 1.4),
      ),
    );
  }
}
