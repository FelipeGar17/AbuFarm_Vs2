import '../../../../core/database/enums.dart';

class IncomeHelpers {
  static String getCategoryLabel(IncomeCategory category) {
    switch (category) {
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
  }

  static String getFlockCategoryLabel(FlockCategory category) {
    return category.label;
  }
}
