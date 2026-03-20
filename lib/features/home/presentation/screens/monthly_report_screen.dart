import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../shared/widgets/adaptive_text.dart';
import '../../../accounting/presentation/accounting_providers.dart';
import '../../../egg_counting/presentation/egg_providers.dart';
import '../../../flock_registry/presentation/flock_providers.dart';
import '../../../../core/services/report_preferences.dart';

class MonthlyReportScreen extends ConsumerStatefulWidget {
  final DateTime reportMonth;

  const MonthlyReportScreen({
    super.key,
    required this.reportMonth,
  });

  @override
  ConsumerState<MonthlyReportScreen> createState() => _MonthlyReportScreenState();
}

class _MonthlyReportScreenState extends ConsumerState<MonthlyReportScreen> {
  @override
  void initState() {
    super.initState();
    // Marcar como visto al abrir la pantalla
    Future.microtask(() async {
      final prefs = ref.read(reportPreferencesProvider);
      await prefs.markReportAsViewed();
      // Invalidar el provider para que se actualice en el home
      ref.invalidate(shouldShowReportProvider);
    });
  }

  @override
  Widget build(BuildContext context) {
    final eggsAsync = ref.watch(monthEggsProvider);
    final incomeAsync = ref.watch(monthlyIncomeProvider);
    final expensesAsync = ref.watch(monthlyExpensesProvider);
    final balanceAsync = ref.watch(monthlyBalanceProvider);
    final deathsAsync = ref.watch(monthlyDeathsProvider);
    final layingHensAsync = ref.watch(totalLayingHensProvider);

    final monthName = DateFormat('MMMM yyyy').format(widget.reportMonth);
    final currencyFormat = NumberFormat.currency(
      locale: 'es_CO',
      symbol: '\$',
      decimalDigits: 0,
    );
    final numberFormat = NumberFormat('#,##0', 'es');

    return Scaffold(
      appBar: AppBar(
        title: Text('Reporte $monthName'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // TODO: Implementar compartir reporte
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Función de compartir próximamente')),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header
          Card(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Icon(Icons.assessment, size: 48, color: Colors.blue),
                  const SizedBox(height: 12),
                  AdaptiveText(
                    'Resumen Mensual',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  AdaptiveText(
                    monthName,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Balance (destacado)
          _ReportCard(
            icon: Icons.account_balance_wallet,
            iconColor: Colors.green,
            title: 'Balance del Mes',
            valueWidget: balanceAsync.when(
              data: (value) => AdaptiveText(
                currencyFormat.format(value),
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: value >= 0 ? Colors.green : Colors.red,
                ),
              ),
              loading: () => const CircularProgressIndicator(),
              error: (_, __) => const AdaptiveText('\$0'),
            ),
          ),

          const SizedBox(height: 16),

          // Ingresos
          _ReportCard(
            icon: Icons.trending_up,
            iconColor: Colors.green,
            title: 'Ingresos Totales',
            valueWidget: incomeAsync.when(
              data: (value) => AdaptiveText(
                currencyFormat.format(value),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              loading: () => const CircularProgressIndicator(),
              error: (_, __) => const AdaptiveText('\$0'),
            ),
          ),

          const SizedBox(height: 16),

          // Gastos
          _ReportCard(
            icon: Icons.trending_down,
            iconColor: Colors.red,
            title: 'Gastos Totales',
            valueWidget: expensesAsync.when(
              data: (value) => AdaptiveText(
                currencyFormat.format(value),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              loading: () => const CircularProgressIndicator(),
              error: (_, __) => const AdaptiveText('\$0'),
            ),
          ),

          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 16),

          // Producción de huevos
          _ReportCard(
            icon: Icons.egg,
            iconColor: Colors.orange,
            title: 'Huevos Recolectados',
            valueWidget: eggsAsync.when(
              data: (value) => AdaptiveText(
                '${numberFormat.format(value)} unidades',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
              loading: () => const CircularProgressIndicator(),
              error: (_, __) => const AdaptiveText('0 unidades'),
            ),
          ),

          const SizedBox(height: 16),

          // Gallinas en postura
          _ReportCard(
            icon: Icons.analytics,
            iconColor: Colors.blue,
            title: 'Gallinas en Postura',
            valueWidget: layingHensAsync.when(
              data: (value) => AdaptiveText(
                '${numberFormat.format(value)} aves',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              loading: () => const CircularProgressIndicator(),
              error: (_, __) => const AdaptiveText('0 aves'),
            ),
          ),

          const SizedBox(height: 16),

          // Muertes
          _ReportCard(
            icon: Icons.warning_amber,
            iconColor: Colors.red,
            title: 'Mortalidad Total',
            valueWidget: deathsAsync.when(
              data: (value) => AdaptiveText(
                '${numberFormat.format(value)} aves',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              loading: () => const CircularProgressIndicator(),
              error: (_, __) => const AdaptiveText('0 aves'),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final Widget valueWidget;

  const _ReportCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.valueWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(icon, size: 40, color: iconColor),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AdaptiveText(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  valueWidget,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
