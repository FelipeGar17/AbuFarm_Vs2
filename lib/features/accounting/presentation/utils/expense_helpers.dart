import '../../../../core/database/enums.dart';

class ExpenseHelpers {
  static String getCategoryLabel(ExpenseCategory category) {
    switch (category) {
      case ExpenseCategory.lote:
        return 'Lote (Compra aves)';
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
  }
}
