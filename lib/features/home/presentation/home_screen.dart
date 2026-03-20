import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/widgets/adaptive_text.dart';
import 'widgets/balance_header.dart';
import 'widgets/summary_cards.dart';
import 'widgets/egg_production_card.dart';
import 'widgets/monthly_report_banner.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16), // Ajusta este valor para cambiar separación con navbar
          
          // Texto "Balance" opaco
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: AdaptiveText(
              'Balance',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black38,
              ),
            ),
          ),
          const SizedBox(height: 8),
          
          // Balance del mes (con padding horizontal)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16), // Ajusta este valor para ancho de tarjeta
            child: BalanceHeader(),
          ),

          const SizedBox(height: 24),

          // Texto "Huevos" opaco
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: AdaptiveText(
              'Huevos',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black38,
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Producción de huevos (Mes y Semana + botón +)
          const EggProductionCard(),

          const SizedBox(height: 24),

          // Resumen general (Huevos hoy, Gallinas en postura,muertes,lotes)
          const Center(
            child: AdaptiveText(
              'Resumen General',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF222D1B),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const SummaryCards(),

          const SizedBox(height: 32),

          // Banner de reporte mensual (condicional)
          const MonthlyReportBanner(),

          // Texto decorativo para dar espacio
          const SizedBox(height: 20),
          Center(
            child: Text(
              'version 1.0.3',
              style: TextStyle(
                fontSize: 11,
                color: Colors.black.withOpacity(0.3),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(height: 0.5),
        ],
      ),
    );
  }
}
