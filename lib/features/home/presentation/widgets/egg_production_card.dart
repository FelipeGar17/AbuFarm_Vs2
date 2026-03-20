import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../shared/widgets/adaptive_text.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../egg_counting/presentation/egg_providers.dart';
import '../../../egg_counting/presentation/widgets/egg_rise_feedback.dart';
import '../../../egg_counting/data/egg_repository.dart';

class EggProductionCard extends ConsumerStatefulWidget {
  const EggProductionCard({super.key});

  @override
  ConsumerState<EggProductionCard> createState() => _EggProductionCardState();
}

class _EggProductionCardState extends ConsumerState<EggProductionCard> {
  bool _isAdding = false;

  Future<void> _quickAddEgg(int quantity) async {
    if (_isAdding) return;
    
    setState(() => _isAdding = true);
    
    try {
      final repo = ref.read(eggRepositoryProvider);
      await repo.addEggs(
        quantity: quantity,
      );
      
      if (mounted) {
        EggRiseFeedback.show(context, quantity: quantity);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isAdding = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final weekEggsAsync = ref.watch(weekEggsProvider);
    final monthEggsAsync = ref.watch(monthEggsProvider);
    final numberFormat = NumberFormat('#,##0', 'es');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Título
              const Align(
                alignment: Alignment.centerLeft,
                child: AdaptiveText(
                  'Producción de Huevos',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF222D1B),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Semana
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AdaptiveText(
                          'Esta Semana',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF222D1B),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        weekEggsAsync.when(
                          data: (count) => AdaptiveText(
                            numberFormat.format(count),
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          loading: () => const CircularProgressIndicator(),
                          error: (_, __) => const AdaptiveText('0'),
                        ),
                      ],
                    ),
                  ),
                  
                  // Separador vertical
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      height: 50,
                      width: 1.5,
                      color: Colors.grey[300],
                    ),
                  ),
                  
                  // Mes
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AdaptiveText(
                          'Este Mes',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF222D1B),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        monthEggsAsync.when(
                          data: (count) => AdaptiveText(
                            numberFormat.format(count),
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          loading: () => const CircularProgressIndicator(),
                          error: (_, __) => const AdaptiveText('0'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
              
              Padding(
                padding: const EdgeInsets.only(left: 12), // Ajusta este valor para alinear
                child: Row(
                  children: [
                    Icon(Icons.add_circle_outline, size: 18, color: Color(0xFF222D1B)),
                    SizedBox(width: 6),
                    AdaptiveText(
                      'Agg huevos',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF222D1B),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              
              // Botones de agregar rápido
              Row(
                children: [
                  Expanded(
                    child: _QuickAddButton(
                      quantity: 1,
                      onPressed: () => _quickAddEgg(1),
                      isDisabled: _isAdding,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _QuickAddButton(
                      quantity: 5,
                      onPressed: () => _quickAddEgg(5),
                      isDisabled: _isAdding,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _QuickAddButton(
                      quantity: 10,
                      onPressed: () => _quickAddEgg(10),
                      isDisabled: _isAdding,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _QuickAddButton(
                      quantity: 20,
                      onPressed: () => _quickAddEgg(20),
                      isDisabled: _isAdding,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickAddButton extends StatelessWidget {
  final int quantity;
  final VoidCallback onPressed;
  final bool isDisabled;

  const _QuickAddButton({
    required this.quantity,
    required this.onPressed,
    required this.isDisabled,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isDisabled ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.greenPrimary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        elevation: 2,
      ),
      child: Text(
        '+$quantity',
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
