import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../data/flock_repository.dart';

// ==================== Providers de consulta ====================

/// Lista de todos los lotes activos
final activeFlocsProvider = StreamProvider<List<Flock>>((ref) {
  final repository = ref.watch(flockRepositoryProvider);
  return repository.watchActiveFlocks();
});

/// Total de gallinas en postura (todos los lotes) con actualizaciones en tiempo real
final totalLayingHensProvider = StreamProvider<int>((ref) {
  final repository = ref.watch(flockRepositoryProvider);
  return repository.watchTotalLayingHens();
});

/// Lote específico por ID (con actualizaciones en tiempo real)
final flockByIdProvider = StreamProvider.family<Flock?, int>((ref, id) {
  final repository = ref.watch(flockRepositoryProvider);
  return repository.watchFlockById(id);
});

/// Composición actual de un lote
final flockCompositionsProvider =
    StreamProvider.family<List<FlockComposition>, int>((ref, flockId) {
  final repository = ref.watch(flockRepositoryProvider);
  return repository.watchFlockComposition(flockId);
});

/// Eventos de un lote
final flockEventsProvider =
    StreamProvider.family<List<FlockEvent>, int>((ref, flockId) {
  final repository = ref.watch(flockRepositoryProvider);
  return repository.watchFlockEvents(flockId);
});

/// Total de muertes del mes actual (con actualizaciones en tiempo real)
final monthlyDeathsProvider = StreamProvider<int>((ref) {
  final repository = ref.watch(flockRepositoryProvider);
  return repository.watchMonthlyDeaths();
});
