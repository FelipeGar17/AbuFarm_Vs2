import 'package:flutter/material.dart';
import '../utils/history_helpers.dart';

class HistoryFilters extends StatelessWidget {
  final TransactionFilter typeFilter;
  final DateFilter dateFilter;
  final ValueChanged<TransactionFilter> onTypeChanged;
  final ValueChanged<DateFilter> onDateChanged;

  const HistoryFilters({
    super.key,
    required this.typeFilter,
    required this.dateFilter,
    required this.onTypeChanged,
    required this.onDateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Filtro de tipo
        const Text(
          'Tipo',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            ChoiceChip(
              label: const Text('Todos'),
              selected: typeFilter == TransactionFilter.all,
              onSelected: (_) => onTypeChanged(TransactionFilter.all),
            ),
            ChoiceChip(
              label: const Text('Ingresos'),
              selected: typeFilter == TransactionFilter.income,
              selectedColor: Colors.green.withOpacity(0.3),
              onSelected: (_) => onTypeChanged(TransactionFilter.income),
            ),
            ChoiceChip(
              label: const Text('Gastos'),
              selected: typeFilter == TransactionFilter.expense,
              selectedColor: Colors.red.withOpacity(0.3),
              onSelected: (_) => onTypeChanged(TransactionFilter.expense),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Filtro de fecha
        const Text(
          'Período',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            ChoiceChip(
              label: const Text('Hoy'),
              selected: dateFilter == DateFilter.today,
              onSelected: (_) => onDateChanged(DateFilter.today),
            ),
            ChoiceChip(
              label: const Text('Semana'),
              selected: dateFilter == DateFilter.week,
              onSelected: (_) => onDateChanged(DateFilter.week),
            ),
            ChoiceChip(
              label: const Text('Mes'),
              selected: dateFilter == DateFilter.month,
              onSelected: (_) => onDateChanged(DateFilter.month),
            ),
            ChoiceChip(
              label: const Text('Todo'),
              selected: dateFilter == DateFilter.all,
              onSelected: (_) => onDateChanged(DateFilter.all),
            ),
          ],
        ),
      ],
    );
  }
}
