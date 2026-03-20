import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/enums.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/adaptive_text.dart';
import 'accounting_providers.dart';
import 'screens/history_screen.dart';
import 'widgets/expandable_fab.dart';

class AccountingScreen extends ConsumerWidget {
  const AccountingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final incomeAsync = ref.watch(monthlyIncomeProvider);
    final expensesAsync = ref.watch(monthlyExpensesProvider);
    final balanceAsync = ref.watch(monthlyBalanceProvider);
    final transactionsAsync = ref.watch(recentTransactionsProvider);

    return Scaffold(
      backgroundColor: AppColors.backgroundSoft,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFEAF6EE), Color(0xFFE9F1FF)],
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 52, 16, 16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.35),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AdaptiveText(
                    'Resumen mensual',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Colors.black45,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _SummaryValueCard(
                    icon: Icons.account_balance_wallet_rounded,
                    label: 'Balance',
                    subtitle: 'Balance de este mes',
                    valueAsync: balanceAsync,
                    color: const Color(0xFF2D6AE3),
                  ),
                  const SizedBox(height: 10),
                  _SummaryDualCard(
                    incomeAsync: incomeAsync,
                    expensesAsync: expensesAsync,
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                child: Container(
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
                        child: Row(
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color: const Color(0xFFEAF6EE),
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: const Icon(
                                Icons.receipt_long_rounded,
                                size: 16,
                                color: AppColors.greenPrimary,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: AdaptiveText(
                                'Últimas transacciones',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textDark,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(height: 1, color: AppColors.textDark.withOpacity(0.08)),
                      Expanded(
                        child: transactionsAsync.when(
                          data: (transactions) {
                            final latestThree = transactions.take(3).toList();

                            if (transactions.isEmpty) {
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.receipt_long_outlined,
                                      size: 58,
                                      color: AppColors.textDark.withOpacity(0.18),
                                    ),
                                    const SizedBox(height: 12),
                                    AdaptiveText(
                                      'No hay transacciones registradas',
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: AppColors.textDark.withOpacity(0.55),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }

                            return ListView(
                              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                              children: [
                                ...latestThree.map(
                                  (transaction) => _TransactionCard(transaction: transaction),
                                ),
                                const SizedBox(height: 8),
                                FilledButton.tonalIcon(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const HistoryScreen(),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.history_rounded, size: 16),
                                  label: const Text('Ver todo'),
                                  style: FilledButton.styleFrom(
                                    foregroundColor: AppColors.greenPrimary,
                                    backgroundColor: const Color(0xFFEAF6EE),
                                    textStyle: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                          loading: () => const Center(child: CircularProgressIndicator()),
                          error: (error, stack) => Center(
                            child: AdaptiveText('Error: $error'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: const ExpandableFab(),
    );
  }
}

class _SummaryValueCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final AsyncValue<double> valueAsync;
  final Color color;

  const _SummaryValueCard({
    required this.icon,
    required this.label,
    this.subtitle,
    required this.valueAsync,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.compactCurrency(
      locale: 'es_CO',
      symbol: '\$',
      decimalDigits: 0,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.textDark.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon, size: 32, color: color),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AdaptiveText(
                      label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark.withOpacity(0.72),
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      AdaptiveText(
                        subtitle!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textDark.withOpacity(0.5),
                        ),
                      ),
                    ],
                    const SizedBox(height: 10),
                    valueAsync.when(
                      data: (value) => AdaptiveText(
                        formatter.format(value),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                          color: color,
                        ),
                      ),
                      loading: () => const AdaptiveText(
                        '...',
                        style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
                      ),
                      error: (_, __) => const AdaptiveText(
                        '\$0',
                        style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryDualCard extends StatelessWidget {
  final AsyncValue<double> incomeAsync;
  final AsyncValue<double> expensesAsync;

  const _SummaryDualCard({
    required this.incomeAsync,
    required this.expensesAsync,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.textDark.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          _SummaryInlineValue(
            icon: Icons.trending_up_rounded,
            label: 'Ingresos',
            subtitle: 'Ingresos de este mes',
            valueAsync: incomeAsync,
            color: AppColors.greenPrimary,
          ),
          Divider(
            height: 14,
            color: AppColors.textDark.withOpacity(0.1),
          ),
          _SummaryInlineValue(
            icon: Icons.trending_down_rounded,
            label: 'Gastos',
            subtitle: 'Gastos de este mes',
            valueAsync: expensesAsync,
            color: const Color(0xFFD32F2F),
          ),
        ],
      ),
    );
  }
}

class _SummaryInlineValue extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final AsyncValue<double> valueAsync;
  final Color color;

  const _SummaryInlineValue({
    required this.icon,
    required this.label,
    this.subtitle,
    required this.valueAsync,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.compactCurrency(
      locale: 'es_CO',
      symbol: '\$',
      decimalDigits: 0,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(icon, size: 28, color: color),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AdaptiveText(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textDark.withOpacity(0.76),
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                AdaptiveText(
                  subtitle!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textDark.withOpacity(0.5),
                  ),
                ),
              ],
              const SizedBox(height: 8),
              valueAsync.when(
                data: (value) => AdaptiveText(
                  formatter.format(value),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
                loading: () => const AdaptiveText(
                  '...',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                ),
                error: (_, __) => const AdaptiveText(
                  '\$0',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TransactionCard extends StatelessWidget {
  final Transaction transaction;

  const _TransactionCard({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.type == TransactionType.ingreso;
    final dateFormat = DateFormat('dd/MM/yyyy');
    final currencyFormat = NumberFormat.currency(
      locale: 'es_CO',
      symbol: '\$',
      decimalDigits: 0,
    );

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFCFA),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.textDark.withOpacity(0.06)),
        boxShadow: [
          BoxShadow(
            color: AppColors.textDark.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        leading: CircleAvatar(
          backgroundColor: isIncome ? const Color(0xFFEAF6EE) : const Color(0xFFFDECEC),
          child: Icon(
            isIncome ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
            color: isIncome ? AppColors.greenPrimary : const Color(0xFFD32F2F),
          ),
        ),
        title: AdaptiveText(
          transaction.concept,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 2),
            AdaptiveText(
              transaction.category,
              style: TextStyle(fontSize: 11.5, color: AppColors.textDark.withOpacity(0.64)),
            ),
            AdaptiveText(
              dateFormat.format(transaction.date),
              style: TextStyle(fontSize: 10.5, color: AppColors.textDark.withOpacity(0.44)),
            ),
          ],
        ),
        trailing: AdaptiveText(
          currencyFormat.format(transaction.amount),
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: isIncome ? AppColors.greenPrimary : const Color(0xFFD32F2F),
          ),
        ),
      ),
    );
  }
}
