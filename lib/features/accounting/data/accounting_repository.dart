import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/database/enums.dart';

final accountingRepositoryProvider = Provider<AccountingRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return AccountingRepository(db);
});

class AccountingRepository {
  final AppDatabase _db;

  AccountingRepository(this._db);

  /// Obtener total de ingresos del mes actual
  Future<double> getMonthlyIncome() async {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0, 23, 59, 59);

    final result = await (_db.selectOnly(_db.transactions)
          ..addColumns([_db.transactions.amount.sum()])
          ..where(_db.transactions.type.equals(TransactionType.ingreso.name))
          ..where(_db.transactions.date.isBiggerOrEqualValue(startOfMonth))
          ..where(_db.transactions.date.isSmallerOrEqualValue(endOfMonth)))
        .getSingle();

    return result.read(_db.transactions.amount.sum()) ?? 0.0;
  }

  /// Obtener total de gastos del mes actual
  Future<double> getMonthlyExpenses() async {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0, 23, 59, 59);

    final result = await (_db.selectOnly(_db.transactions)
          ..addColumns([_db.transactions.amount.sum()])
          ..where(_db.transactions.type.equals(TransactionType.gasto.name))
          ..where(_db.transactions.date.isBiggerOrEqualValue(startOfMonth))
          ..where(_db.transactions.date.isSmallerOrEqualValue(endOfMonth)))
        .getSingle();

    return result.read(_db.transactions.amount.sum()) ?? 0.0;
  }

  /// Obtener las últimas N transacciones del mes actual
  Future<List<Transaction>> getRecentTransactions({int limit = 10}) async {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0, 23, 59, 59);

    return await (_db.select(_db.transactions)
          ..where((t) => t.date.isBiggerOrEqualValue(startOfMonth))
          ..where((t) => t.date.isSmallerOrEqualValue(endOfMonth))
          ..orderBy([(t) => OrderingTerm.desc(t.date)])
          ..limit(limit))
        .get();
  }

  /// Observar las últimas N transacciones del mes actual
  Stream<List<Transaction>> watchRecentTransactions({int limit = 10}) {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0, 23, 59, 59);

    return (_db.select(_db.transactions)
          ..where((t) => t.date.isBiggerOrEqualValue(startOfMonth))
          ..where((t) => t.date.isSmallerOrEqualValue(endOfMonth))
          ..orderBy([(t) => OrderingTerm.desc(t.date)])
          ..limit(limit))
        .watch();
  }

  /// Observar total de ingresos del mes
  Stream<double> watchMonthlyIncome() async* {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0, 23, 59, 59);

    await for (final transactions in (_db.select(_db.transactions)
              ..where((t) => t.type.equals(TransactionType.ingreso.name))
              ..where((t) => t.date.isBiggerOrEqualValue(startOfMonth))
              ..where((t) => t.date.isSmallerOrEqualValue(endOfMonth)))
            .watch()) {
      final total = transactions.fold<double>(0.0, (sum, t) => sum + t.amount);
      yield total;
    }
  }

  /// Observar total de gastos del mes
  Stream<double> watchMonthlyExpenses() async* {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0, 23, 59, 59);

    await for (final transactions in (_db.select(_db.transactions)
              ..where((t) => t.type.equals(TransactionType.gasto.name))
              ..where((t) => t.date.isBiggerOrEqualValue(startOfMonth))
              ..where((t) => t.date.isSmallerOrEqualValue(endOfMonth)))
            .watch()) {
      final total = transactions.fold<double>(0.0, (sum, t) => sum + t.amount);
      yield total;
    }
  }

  /// Agregar una nueva transacción
  Future<int> addTransaction({
    required TransactionType type,
    required double amount,
    required String concept,
    required String category,
    String? subcategories,
    required DateTime date,
    String? description,
    int? flockId,
    int? quantity,
  }) async {
    return await _db.into(_db.transactions).insert(
          TransactionsCompanion.insert(
            type: type,
            amount: amount,
            concept: concept,
            category: category,
            subcategories: Value(subcategories),
            date: date,
            description: Value(description),
            flockId: Value(flockId),
            quantity: Value(quantity),
          ),
        );
  }

  /// Observar transacciones con filtros
  Stream<List<Transaction>> watchFilteredTransactions({
    TransactionType? type,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    final query = _db.select(_db.transactions);

    if (type != null) {
      query.where((t) => t.type.equals(type.name));
    }

    if (startDate != null) {
      query.where((t) => t.date.isBiggerOrEqualValue(startDate));
    }

    if (endDate != null) {
      query.where((t) => t.date.isSmallerOrEqualValue(endDate));
    }

    query.orderBy([(t) => OrderingTerm.desc(t.date)]);

    return query.watch();
  }
}
