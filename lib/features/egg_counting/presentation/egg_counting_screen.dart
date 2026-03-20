import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/widgets/adaptive_text.dart';
import '../../../core/theme/app_colors.dart';
import '../data/egg_repository.dart';
import 'widgets/egg_rise_feedback.dart';
import 'egg_providers.dart';

class EggCountingScreen extends ConsumerStatefulWidget {
  const EggCountingScreen({super.key});

  @override
  ConsumerState<EggCountingScreen> createState() => _EggCountingScreenState();
}

class _EggCountingScreenState extends ConsumerState<EggCountingScreen> {
  final _quantityController = TextEditingController();
  bool _isAdding = false;

  @override
  void dispose() {
    _quantityController.dispose();
    super.dispose();
  }

  Future<void> _addEggs(int quantity) async {
    if (quantity <= 0) return;

    setState(() => _isAdding = true);

    try {
      final repository = ref.read(eggRepositoryProvider);
      await repository.addEggs(quantity: quantity);

      if (mounted) {
        HapticFeedback.lightImpact();
        EggRiseFeedback.show(context, quantity: quantity);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('❌ Error: $e')),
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
    final todayAsync = ref.watch(todayEggsProvider);
    final weekAsync = ref.watch(weekEggsProvider);
    final monthAsync = ref.watch(monthEggsProvider);
    final yesterdayAsync = ref.watch(yesterdayEggsProvider);

    return Scaffold(
      backgroundColor: AppColors.backgroundSoft,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AdaptiveText(
              'Huevos',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black38,
              ),
            ),
            const SizedBox(height: 8),
            _HeroEggCard(
              todayValue: todayAsync.when(
                data: (count) => count.toString(),
                loading: () => '...',
                error: (_, __) => '0',
              ),
              isAdding: _isAdding,
              onAddOne: _isAdding
                  ? null
                  : () {
                      HapticFeedback.lightImpact();
                      _addEggs(1);
                    },
            ),
            const SizedBox(height: 18),
            const _SectionTitle('Resumen rápido'),
            const SizedBox(height: 10),
            Column(
              children: [
                _SummaryQuickRowCard(
                  icon: Icons.history_rounded,
                  title: 'Huevos de ayer',
                  value: yesterdayAsync.when(
                    data: (count) => count.toString(),
                    loading: () => '...',
                    error: (_, __) => '0',
                  ),
                  accent: const Color(0xFF1976D2),
                ),
                const SizedBox(height: 10),
                _SummaryQuickRowCard(
                  icon: Icons.date_range_rounded,
                  title: 'Huevos de esta semana',
                  value: weekAsync.when(
                    data: (count) => count.toString(),
                    loading: () => '...',
                    error: (_, __) => '0',
                  ),
                  accent: const Color(0xFFF57C00),
                ),
                const SizedBox(height: 10),
                _SummaryQuickRowCard(
                  icon: Icons.calendar_month_rounded,
                  title: 'Huevos de este mes',
                  value: monthAsync.when(
                    data: (count) => count.toString(),
                    loading: () => '...',
                    error: (_, __) => '0',
                  ),
                  accent: const Color.fromARGB(255, 48, 106, 27),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const _SectionTitle('Acceso rápido'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _QuickAddButton(
                  quantity: 5,
                  onPressed: _isAdding ? null : () => _addEggs(5),
                ),
                _QuickAddButton(
                  quantity: 10,
                  onPressed: _isAdding ? null : () => _addEggs(10),
                ),
                _QuickAddButton(
                  quantity: 20,
                  onPressed: _isAdding ? null : () => _addEggs(20),
                ),
                _QuickAddButton(
                  quantity: 30,
                  onPressed: _isAdding ? null : () => _addEggs(30),
                ),
                _QuickAddButton(
                  quantity: 50,
                  onPressed: _isAdding ? null : () => _addEggs(50),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const _SectionTitle('Cantidad personalizada'),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.textDark.withOpacity(0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _quantityController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Cantidad',
                        hintText: 'Ej: 12, 25, 40...',
                        filled: true,
                        fillColor: const Color(0xFFF7FAF5),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 14,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    height: 52,
                    child: FilledButton.icon(
                      onPressed: _isAdding
                          ? null
                          : () {
                              final qty = int.tryParse(_quantityController.text);
                              if (qty != null && qty > 0) {
                                HapticFeedback.selectionClick();
                                _addEggs(qty);
                                _quantityController.clear();
                              }
                            },
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.greenPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                      icon: _isAdding
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Icon(Icons.add_rounded),
                      label: const Text('Agregar'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroEggCard extends StatelessWidget {
  final String todayValue;
  final bool isAdding;
  final VoidCallback? onAddOne;

  const _HeroEggCard({
    required this.todayValue,
    required this.isAdding,
    required this.onAddOne,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFE7C4),
            Color(0xFFFFF5E7),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF5B565).withOpacity(0.28),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -14,
            right: -12,
            child: Icon(
              Icons.egg_rounded,
              size: 86,
              color: Colors.white.withOpacity(0.55),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AdaptiveText(
                  'Producción de hoy',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark.withOpacity(0.7),
                  ),
                ),
                const SizedBox(height: 6),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 260),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: child,
                  ),
                  child: AdaptiveText(
                    todayValue,
                    key: ValueKey(todayValue),
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFFE65100),
                      height: 0.95,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 46,
                  child: FilledButton.icon(
                    onPressed: onAddOne,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFE65100),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: isAdding
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.add_rounded),
                    label: const Text('Agregar 1 huevo'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryQuickRowCard extends StatelessWidget {
  final String title;
  final String value;
  final Color accent;
  final IconData icon;

  const _SummaryQuickRowCard({
    required this.title,
    required this.value,
    required this.accent,
    required this.icon,
  });

  double _valueFontSize(String text) {
    if (text.length <= 3) return 22;
    if (text.length <= 5) return 20;
    if (text.length <= 7) return 18;
    return 16;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: accent.withOpacity(0.18)),
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 185),
                  child: Row(
                    children: [
                      Icon(icon, size: 20, color: accent),
                      const SizedBox(width: 10),
                      Expanded(
                        child: AdaptiveText(
                          title,
                          maxLines: 2,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark.withOpacity(0.78),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              width: 88,
              decoration: BoxDecoration(
                color: accent.withOpacity(0.14),
                border: Border(
                  left: BorderSide(color: accent.withOpacity(0.22)),
                ),
              ),
              alignment: Alignment.center,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: child,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: AdaptiveText(
                    value,
                    key: ValueKey(value),
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: _valueFontSize(value),
                      fontWeight: FontWeight.w700,
                      color: accent,
                      height: 1,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;

  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return AdaptiveText(
      text,
      style: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
        color: AppColors.textDark.withOpacity(0.55),
      ),
    );
  }
}

class _QuickAddButton extends StatelessWidget {
  final int quantity;
  final VoidCallback? onPressed;

  const _QuickAddButton({
    required this.quantity,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.greenPrimary.withOpacity(0.15)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: AppColors.greenPrimary,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: const Icon(
                  Icons.add,
                  size: 14,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '$quantity',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
