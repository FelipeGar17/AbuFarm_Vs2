import 'package:flutter/material.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/enums.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/adaptive_text.dart';
import '../dialogs/mortality_dialog.dart';
import '../dialogs/reclassification_dialog.dart';

class FlockQuickActions extends StatelessWidget {
  final int flockId;
  final Flock flock;

  const FlockQuickActions({
    super.key,
    required this.flockId,
    required this.flock,
  });

  @override
  Widget build(BuildContext context) {
    if (flock.status != FlockStatus.activo) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.textDark.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: AdaptiveText(
            'Este lote está cerrado',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey[600]),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.textDark.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          FilledButton.icon(
            onPressed: () {
              showMortalityDialog(context, flockId);
            },
            icon: const Icon(Icons.warning_amber_rounded),
            label: const Text('Registrar Mortalidad'),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFD32F2F),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 10),
          FilledButton.icon(
            onPressed: () {
              showReclassificationDialog(context, flockId);
            },
            icon: const Icon(Icons.swap_horiz_rounded),
            label: const Text('Reclasificar Aves'),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFF57C00),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
