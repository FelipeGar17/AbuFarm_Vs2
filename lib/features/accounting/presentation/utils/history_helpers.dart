import 'package:intl/intl.dart';
import '../../../../core/database/enums.dart';

class HistoryHelpers {
  static final _currencyFormat = NumberFormat.currency(
    locale: 'es_CO',
    symbol: '\$',
    decimalDigits: 0,
  );

  static final _dateFormat = DateFormat('dd/MMM/yyyy');
  static final _timeFormat = DateFormat('h:mm a');

  static String formatCurrency(double amount) {
    return _currencyFormat.format(amount);
  }

  static String formatDate(DateTime date) {
    return _dateFormat.format(date);
  }

  static String formatTime(DateTime date) {
    return _timeFormat.format(date);
  }

  static String formatDateTime(DateTime date) {
    return '${formatDate(date)} - ${formatTime(date)}';
  }

  static String getCategoryLabel(String category) {
    // Intentar parsear como IncomeCategory
    try {
      final income = IncomeCategory.values.byName(category);
      switch (income) {
        case IncomeCategory.huevos:
          return 'Huevos';
        case IncomeCategory.animalVivo:
          return 'Animal Vivo';
        case IncomeCategory.carne:
          return 'Carne';
        case IncomeCategory.abono:
          return 'Abono';
        case IncomeCategory.mixto:
          return 'Mixto';
        case IncomeCategory.otro:
          return 'Otro';
      }
    } catch (_) {
      // Si no es IncomeCategory, intentar ExpenseCategory
      try {
        final expense = ExpenseCategory.values.byName(category);
        switch (expense) {
          case ExpenseCategory.lote:
            return 'Lote';
          case ExpenseCategory.alimento:
            return 'Alimento';
          case ExpenseCategory.medicina:
            return 'Medicina';
          case ExpenseCategory.limpieza:
            return 'Limpieza';
          case ExpenseCategory.mantenimiento:
            return 'Mantenimiento';
          case ExpenseCategory.otro:
            return 'Otro';
        }
      } catch (_) {
        return category;
      }
    }
  }
}

enum TransactionFilter {
  all,
  income,
  expense,
}

enum DateFilter {
  today,
  week,
  month,
  all,
}
