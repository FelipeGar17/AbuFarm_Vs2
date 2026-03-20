import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/adaptive_text.dart';
import 'flock_providers.dart';
import 'edit_flock_screen.dart';
import 'widgets/flock_info_card.dart';
import 'widgets/flock_quick_actions.dart';

class FlockDetailScreen extends ConsumerWidget {
  final int flockId;

  const FlockDetailScreen({super.key, required this.flockId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flockAsync = ref.watch(flockByIdProvider(flockId));

    return Scaffold(
      backgroundColor: AppColors.backgroundSoft,
      appBar: AppBar(
        title: const Text('Detalle del Lote'),
        backgroundColor: AppColors.backgroundSoft,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditFlockScreen(flockId: flockId),
                ),
              );
            },
          ),
        ],
      ),
      body: flockAsync.when(
        data: (flock) {
          if (flock == null) {
            return const Center(
              child: AdaptiveText('Lote no encontrado'),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AdaptiveText(
                  'Información del lote',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Colors.black45,
                  ),
                ),
                const SizedBox(height: 8),
                FlockInfoCard(flockId: flockId),

                const SizedBox(height: 24),

                const AdaptiveText(
                  'Acciones',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Colors.black45,
                  ),
                ),
                const SizedBox(height: 8),
                FlockQuickActions(flockId: flockId, flock: flock),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: AdaptiveText('Error: $error'),
        ),
      ),
    );
  }
}
