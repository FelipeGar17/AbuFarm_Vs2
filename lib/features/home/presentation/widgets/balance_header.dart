import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../shared/widgets/adaptive_text.dart';
import '../../../accounting/presentation/accounting_providers.dart';
import '../../../../core/theme/app_colors.dart';

class BalanceHeader extends ConsumerStatefulWidget {
  const BalanceHeader({super.key});

  @override
  ConsumerState<BalanceHeader> createState() => _BalanceHeaderState();
}

class _BalanceHeaderState extends ConsumerState<BalanceHeader>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final balanceAsync = ref.watch(monthlyBalanceProvider);
    final currencyFormat = NumberFormat.currency(
      locale: 'es_CO',
      symbol: '\$',
      decimalDigits: 0,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        24,
      ), // Ajusta este valor para padding interno de la tarjeta
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.greenPrimary,
        boxShadow: [
          BoxShadow(
            color: AppColors.greenPrimary.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center, // Centrado
        children: [
          const AdaptiveText(
            'Balance del Mes',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4), // Reducido para pegar más
          balanceAsync.when(
            data: (balance) => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AdaptiveText(
                  currencyFormat.format(balance),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -1,
                  ),
                ),
                if (balance < 0) ...[
                  const SizedBox(width: 8),
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: const Icon(
                      Icons.warning_rounded,
                      color: Color.fromARGB(255, 255, 104, 93),
                      size: 55,
                    ),
                  ),
                ],
              ],
            ),
            loading: () => const SizedBox(
              height: 40,
              child: Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                ),
            error:
                (_, __) => const AdaptiveText(
                  '\$0',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
          ),
          const SizedBox(height: 2), // Reducido para pegar fecha al balance
          AdaptiveText(
            DateFormat('MMMM yyyy').format(DateTime.now()),
            style: const TextStyle(color: Colors.white60, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
