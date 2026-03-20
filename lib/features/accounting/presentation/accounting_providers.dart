import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../data/accounting_repository.dart';

/// Total de ingresos del mes actual
final monthlyIncomeProvider = StreamProvider<double>((ref) {
  final repository = ref.watch(accountingRepositoryProvider);
  return repository.watchMonthlyIncome();
});

/// Total de gastos del mes actual
final monthlyExpensesProvider = StreamProvider<double>((ref) {
  final repository = ref.watch(accountingRepositoryProvider);
  return repository.watchMonthlyExpenses();
});

/// Balance del mes (ingresos - gastos)
final monthlyBalanceProvider = Provider<AsyncValue<double>>((ref) {
  final incomeAsync = ref.watch(monthlyIncomeProvider);
  final expensesAsync = ref.watch(monthlyExpensesProvider);

  return incomeAsync.when(
    data: (income) => expensesAsync.when(
      data: (expenses) => AsyncValue.data(income - expenses),
      loading: () => const AsyncValue.loading(),
      error: (e, s) => AsyncValue.error(e, s),
    ),
    loading: () => const AsyncValue.loading(),
    error: (e, s) => AsyncValue.error(e, s),
  );
});

/// Últimas 10 transacciones
final recentTransactionsProvider = StreamProvider<List<Transaction>>((ref) {
  final repository = ref.watch(accountingRepositoryProvider);
  return repository.watchRecentTransactions(limit: 10);
});
