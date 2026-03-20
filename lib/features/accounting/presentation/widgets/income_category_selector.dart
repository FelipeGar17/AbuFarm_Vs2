import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/database/enums.dart';
import '../../../../core/theme/app_colors.dart';
import '../utils/income_helpers.dart';

class IncomeCategorySelector extends StatelessWidget {
  final Set<IncomeCategory> selectedCategories;
  final ValueChanged<Set<IncomeCategory>> onChanged;

  const IncomeCategorySelector({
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
          ...IncomeCategory.values.where((c) => c != IncomeCategory.animalVivo),
          IncomeCategory.animalVivo,
        ];

        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: orderedCategories.map((category) {
            final selected = selectedCategories.contains(category);
            return SizedBox(
              width: itemWidth,
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () {
                  final newSelection = Set<IncomeCategory>.from(selectedCategories);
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
                        child: Center(
                          child: _iconForCategory(category, selected),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          IncomeHelpers.getCategoryLabel(category),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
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

  Widget _iconForCategory(IncomeCategory category, bool selected) {
    if (category == IncomeCategory.animalVivo) {
      return SvgPicture.asset(
        selected
            ? 'assets/images/icons/plumafilled.svg'
            : 'assets/images/icons/plumaoutline.svg',
        width: 16,
        height: 16,
      );
    }

    final iconData = _materialIconForCategory(category);
    return Icon(
      iconData,
      size: 16,
      color: selected ? Colors.white : AppColors.textDark,
    );
  }

  IconData _materialIconForCategory(IncomeCategory category) {
    switch (category) {
      case IncomeCategory.huevos:
        return Icons.egg_alt_rounded;
      case IncomeCategory.animalVivo:
        return Icons.pets_rounded;
      case IncomeCategory.carne:
        return Icons.restaurant_rounded;
      case IncomeCategory.abono:
        return Icons.eco_rounded;
      case IncomeCategory.mixto:
        return Icons.grid_view_rounded;
      case IncomeCategory.otro:
        return Icons.more_horiz_rounded;
    }
  }
}
