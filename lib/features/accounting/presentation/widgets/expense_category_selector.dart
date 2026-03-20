import 'package:flutter/material.dart';
import '../../../../core/database/enums.dart';
import '../../../../core/theme/app_colors.dart';
import '../utils/expense_helpers.dart';

class ExpenseCategorySelector extends StatelessWidget {
  final Set<ExpenseCategory> selectedCategories;
  final ValueChanged<Set<ExpenseCategory>> onChanged;

  const ExpenseCategorySelector({
    super.key,
    required this.selectedCategories,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth - 10) / 2;
        final orderedCategories = [
          ...ExpenseCategory.values.where(
            (c) =>
                c != ExpenseCategory.mantenimiento && c != ExpenseCategory.lote,
          ),
          ExpenseCategory.mantenimiento,
          ExpenseCategory.lote,
        ];

        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: orderedCategories.map((category) {
            final selected = selectedCategories.contains(category);
            final isLongCategory =
                category == ExpenseCategory.mantenimiento ||
                category == ExpenseCategory.lote;
            return SizedBox(
              width: isLongCategory ? constraints.maxWidth : itemWidth,
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () {
                  final newSelection = Set<ExpenseCategory>.from(selectedCategories);
                  if (selected) {
                    newSelection.remove(category);
                  } else {
                    newSelection.add(category);
                  }
                  onChanged(newSelection);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    color: selected ? const Color(0xFFE2F1E6) : const Color(0xFFF7FAF5),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: selected
                          ? const Color(0xFF2E7D46)
                          : AppColors.textDark.withOpacity(0.12),
                      width: 1.2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: selected
                              ? const Color(0xFF2E7D46)
                              : AppColors.textDark.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          _iconForCategory(category),
                          size: 16,
                          color: selected ? Colors.white : AppColors.textDark,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          ExpenseHelpers.getCategoryLabel(category),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: selected
                                ? const Color(0xFF1F5F34)
                                : AppColors.textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  IconData _iconForCategory(ExpenseCategory category) {
    switch (category) {
      case ExpenseCategory.lote:
        return Icons.shopping_basket_rounded;
      case ExpenseCategory.alimento:
        return Icons.feed_rounded;
      case ExpenseCategory.medicina:
        return Icons.medication_rounded;
      case ExpenseCategory.limpieza:
        return Icons.cleaning_services_rounded;
      case ExpenseCategory.mantenimiento:
        return Icons.handyman_rounded;
      case ExpenseCategory.otro:
        return Icons.more_horiz_rounded;
    }
  }
}
