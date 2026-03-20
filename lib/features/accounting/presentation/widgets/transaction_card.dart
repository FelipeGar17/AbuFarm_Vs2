import 'package:flutter/material.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/enums.dart';
import '../../../../core/theme/app_colors.dart';
import '../utils/history_helpers.dart';

class TransactionCard extends StatefulWidget {
  final Transaction transaction;

  const TransactionCard({
    super.key,
    required this.transaction,
  });

  @override
  State<TransactionCard> createState() => _TransactionCardState();
}

class _TransactionCardState extends State<TransactionCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final isIncome = widget.transaction.type == TransactionType.ingreso;
    final color = isIncome ? AppColors.greenPrimary : const Color(0xFFD32F2F);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: Container(
                width: 3,
                color: color.withOpacity(0.45),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFFFFFFF), Color(0xFFFCFEFB)],
                ),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.textDark.withOpacity(0.08)),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.textDark.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: AppColors.textDark.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: InkWell(
        onTap: () {
          setState(() => _isExpanded = !_isExpanded);
        },
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: isIncome
                          ? const Color(0xFFEAF6EE)
                          : const Color(0xFFFDECEC),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      isIncome
                          ? Icons.south_west_rounded
                          : Icons.north_east_rounded,
                      color: color,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.transaction.concept,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          HistoryHelpers.formatDate(widget.transaction.date),
                          style: TextStyle(
                            fontSize: 10.5,
                            color: AppColors.textDark.withOpacity(0.56),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.textDark.withOpacity(0.06),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _categoryIcon(widget.transaction.category),
                                size: 11,
                                color: AppColors.textDark.withOpacity(0.62),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                HistoryHelpers.getCategoryLabel(widget.transaction.category),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textDark.withOpacity(0.62),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        HistoryHelpers.formatCurrency(widget.transaction.amount),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              if (_isExpanded) ...[
                Divider(
                  height: 20,
                  color: AppColors.textDark.withOpacity(0.12),
                ),
                _buildDetailRow(
                  'Categoría',
                  HistoryHelpers.getCategoryLabel(widget.transaction.category),
                ),
                if (widget.transaction.subcategories != null)
                  _buildDetailRow(
                    'Subcategorías',
                    widget.transaction.subcategories!
                        .split(',')
                        .map((c) => HistoryHelpers.getCategoryLabel(c))
                        .join(', '),
                  ),
                if (widget.transaction.quantity != null)
                  _buildDetailRow(
                    'Cantidad',
                    '${widget.transaction.quantity} aves',
                  ),
                _buildDetailRow(
                  'Fecha completa',
                  HistoryHelpers.formatDateTime(widget.transaction.date),
                ),
                if (widget.transaction.description != null &&
                    widget.transaction.description!.isNotEmpty)
                  _buildDetailRow(
                    'Notas',
                    widget.transaction.description!,
                  ),
              ],

              Center(
                child: Icon(
                  _isExpanded ? Icons.expand_less : Icons.expand_more,
                  color: AppColors.textDark.withOpacity(0.35),
                ),
              ),
            ],
          ),
        ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              color: AppColors.textDark.withOpacity(0.62),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Divider(
            height: 1,
            thickness: 0.8,
            color: AppColors.textDark.withOpacity(0.1),
          ),
        ],
      ),
    );
  }

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'huevos':
        return Icons.egg_alt_rounded;
      case 'animalVivo':
        return Icons.pets_rounded;
      case 'carne':
        return Icons.restaurant_rounded;
      case 'abono':
        return Icons.eco_rounded;
      case 'lote':
        return Icons.shopping_basket_rounded;
      case 'alimento':
        return Icons.feed_rounded;
      case 'medicina':
        return Icons.medication_rounded;
      case 'limpieza':
        return Icons.cleaning_services_rounded;
      case 'mantenimiento':
        return Icons.handyman_rounded;
      default:
        return Icons.more_horiz_rounded;
    }
  }
}
