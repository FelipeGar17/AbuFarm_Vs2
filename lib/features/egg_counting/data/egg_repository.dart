import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';

class EggRepository {
  final AppDatabase _db;

  EggRepository(this._db);

  // ==================== CRUD Básico ====================

  /// Registrar huevos (1 o más)
  Future<int> addEggs({
    required int quantity,
    String? notes,
  }) async {
    return await _db.into(_db.eggRecords).insert(
          EggRecordsCompanion.insert(
            datetime: DateTime.now(),
            quantity: quantity,
            notes: Value(notes),
          ),
        );
  }

  /// Obtener todos los registros de huevos (stream)
  Stream<List<EggRecord>> watchAllEggs() {
    return (_db.select(_db.eggRecords)
          ..orderBy([(e) => OrderingTerm.desc(e.datetime)]))
        .watch();
  }

  // ==================== Queries por período ====================

  /// Total de huevos de hoy
  Future<int> getTodayEggs() async {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final result = await (_db.selectOnly(_db.eggRecords)
          ..addColumns([_db.eggRecords.quantity.sum()])
          ..where(_db.eggRecords.datetime.isBiggerOrEqualValue(startOfDay))
          ..where(_db.eggRecords.datetime.isSmallerThanValue(endOfDay)))
        .getSingle();

    return result.read(_db.eggRecords.quantity.sum()) ?? 0;
  }

  /// Total de huevos de la semana actual
  Future<int> getWeekEggs() async {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final startDate = DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);

    final result = await (_db.selectOnly(_db.eggRecords)
          ..addColumns([_db.eggRecords.quantity.sum()])
          ..where(_db.eggRecords.datetime.isBiggerOrEqualValue(startDate)))
        .getSingle();

    return result.read(_db.eggRecords.quantity.sum()) ?? 0;
  }

  /// Total de huevos del mes actual
  Future<int> getMonthEggs() async {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);

    final result = await (_db.selectOnly(_db.eggRecords)
          ..addColumns([_db.eggRecords.quantity.sum()])
          ..where(_db.eggRecords.datetime.isBiggerOrEqualValue(startOfMonth)))
        .getSingle();

    return result.read(_db.eggRecords.quantity.sum()) ?? 0;
  }

  /// Stream del total de hoy (actualización en tiempo real)
  Stream<int> watchTodayEggs() {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return (_db.select(_db.eggRecords)
          ..where((e) => e.datetime.isBiggerOrEqualValue(startOfDay))
          ..where((e) => e.datetime.isSmallerThanValue(endOfDay)))
        .watch()
        .map((records) => records.fold(0, (sum, r) => sum + r.quantity));
  }

  /// Total de huevos de ayer
  Future<int> getYesterdayEggs() async {
    final today = DateTime.now();
    final yesterday = today.subtract(const Duration(days: 1));
    final startOfYesterday = DateTime(yesterday.year, yesterday.month, yesterday.day);
    final endOfYesterday = startOfYesterday.add(const Duration(days: 1));

    final result = await (_db.selectOnly(_db.eggRecords)
          ..addColumns([_db.eggRecords.quantity.sum()])
          ..where(_db.eggRecords.datetime.isBiggerOrEqualValue(startOfYesterday))
          ..where(_db.eggRecords.datetime.isSmallerThanValue(endOfYesterday)))
        .getSingle();

    return result.read(_db.eggRecords.quantity.sum()) ?? 0;
  }

  /// Stream del total de ayer (actualización en tiempo real)
  Stream<int> watchYesterdayEggs() {
    final today = DateTime.now();
    final yesterday = today.subtract(const Duration(days: 1));
    final startOfYesterday = DateTime(yesterday.year, yesterday.month, yesterday.day);
    final endOfYesterday = startOfYesterday.add(const Duration(days: 1));

    return (_db.select(_db.eggRecords)
          ..where((e) => e.datetime.isBiggerOrEqualValue(startOfYesterday))
          ..where((e) => e.datetime.isSmallerThanValue(endOfYesterday)))
        .watch()
        .map((records) => records.fold(0, (sum, r) => sum + r.quantity));
  }

  /// Stream del total de la semana (actualización en tiempo real)
  Stream<int> watchWeekEggs() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final startDate = DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);

    return (_db.select(_db.eggRecords)
          ..where((e) => e.datetime.isBiggerOrEqualValue(startDate)))
        .watch()
        .map((records) => records.fold(0, (sum, r) => sum + r.quantity));
  }

  /// Stream del total del mes (actualización en tiempo real)
  Stream<int> watchMonthEggs() {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);

    return (_db.select(_db.eggRecords)
          ..where((e) => e.datetime.isBiggerOrEqualValue(startOfMonth)))
        .watch()
        .map((records) => records.fold(0, (sum, r) => sum + r.quantity));
  }

  /// Registros de huevos de hoy
  Future<List<EggRecord>> getTodayRecords() async {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    return await (_db.select(_db.eggRecords)
          ..where((e) => e.datetime.isBiggerOrEqualValue(startOfDay))
          ..where((e) => e.datetime.isSmallerThanValue(endOfDay))
          ..orderBy([(e) => OrderingTerm.desc(e.datetime)]))
        .get();
  }
}

// Provider del repositorio
final eggRepositoryProvider = Provider<EggRepository>((ref) {
  final database = ref.watch(databaseProvider);
  return EggRepository(database);
});
