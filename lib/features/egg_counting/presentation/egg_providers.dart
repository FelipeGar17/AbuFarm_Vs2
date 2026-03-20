import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/egg_repository.dart';

// ==================== Providers de consulta ====================

/// Total de huevos de hoy (stream en tiempo real)
final todayEggsProvider = StreamProvider<int>((ref) {
  final repository = ref.watch(eggRepositoryProvider);
  return repository.watchTodayEggs();
});

/// Total de huevos de la semana (stream en tiempo real)
final weekEggsProvider = StreamProvider<int>((ref) {
  final repository = ref.watch(eggRepositoryProvider);
  return repository.watchWeekEggs();
});

/// Total de huevos del mes (stream en tiempo real)
final monthEggsProvider = StreamProvider<int>((ref) {
  final repository = ref.watch(eggRepositoryProvider);
  return repository.watchMonthEggs();
});

/// Total de huevos de ayer (stream en tiempo real)
final yesterdayEggsProvider = StreamProvider<int>((ref) {
  final repository = ref.watch(eggRepositoryProvider);
  return repository.watchYesterdayEggs();
});
