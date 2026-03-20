import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/database/enums.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/accounting_repository.dart';
import '../utils/history_helpers.dart';
import '../widgets/transaction_card.dart';

// Provider para transacciones filtradas
final filteredTransactionsProvider = StreamProvider.family<
    List<Transaction>,
    ({TransactionFilter type, DateFilter date})>((ref, filters) {
  final repository = ref.watch(accountingRepositoryProvider);

  // Determinar tipo
  TransactionType? type;
  if (filters.type == TransactionFilter.income) {
    type = TransactionType.ingreso;
  } else if (filters.type == TransactionFilter.expense) {
    type = TransactionType.gasto;
  }

  // Determinar rango de fechas
  DateTime? startDate;
  DateTime? endDate;
  final now = DateTime.now();

  switch (filters.date) {
    case DateFilter.today:
      startDate = DateTime(now.year, now.month, now.day);
      endDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
      break;
    case DateFilter.week:
      startDate = now.subtract(Duration(days: now.weekday - 1));
      startDate = DateTime(startDate.year, startDate.month, startDate.day);
      endDate = DateTime(now.year, now.month, now.day, 23, 59, 59);
      break;
    case DateFilter.month:
      startDate = DateTime(now.year, now.month, 1);
      endDate = DateTime(now.year, now.month + 1, 0, 23, 59, 59);
      break;
    case DateFilter.all:
      // Sin filtro de fecha
      break;
  }

  return repository.watchFilteredTransactions(
    type: type,
    startDate: startDate,
    endDate: endDate,
  );
});

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  TransactionFilter _typeFilter = TransactionFilter.all;
  DateFilter _dateFilter = DateFilter.month;
  _HistoryFilterPanel _activePanel = _HistoryFilterPanel.none;

  @override
  Widget build(BuildContext context) {
    final transactionsAsync = ref.watch(
      filteredTransactionsProvider((type: _typeFilter, date: _dateFilter)),
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundSoft,
      appBar: AppBar(
        title: const Text('Movimientos'),
        backgroundColor: AppColors.backgroundSoft,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(14, 10, 14, 6),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.textDark.withOpacity(0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Filtros',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark.withOpacity(0.55),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _topFilterButton(
                        label: 'All',
                        selected: _typeFilter == TransactionFilter.all &&
                            _dateFilter == DateFilter.all,
                        showArrow: false,
                        onTap: () {
                          setState(() {
                            _typeFilter = TransactionFilter.all;
                            _dateFilter = DateFilter.all;
                            _activePanel = _HistoryFilterPanel.none;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _topFilterButton(
                        label: 'Date',
                        selected: _activePanel == _HistoryFilterPanel.date ||
                            _dateFilter != DateFilter.all,
                        showArrow: true,
                        onTap: () {
                          setState(() {
                            _activePanel = _activePanel == _HistoryFilterPanel.date
                                ? _HistoryFilterPanel.none
                                : _HistoryFilterPanel.date;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _topFilterButton(
                        label: 'Method',
                        selected: _activePanel == _HistoryFilterPanel.method ||
                            _typeFilter != TransactionFilter.all,
                        showArrow: true,
                        onTap: () {
                          setState(() {
                            _activePanel = _activePanel == _HistoryFilterPanel.method
                                ? _HistoryFilterPanel.none
                                : _HistoryFilterPanel.method;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                if (_activePanel != _HistoryFilterPanel.none) ...[
                  const SizedBox(height: 6),
                  Divider(height: 1, color: AppColors.textDark.withOpacity(0.1)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _activePanel == _HistoryFilterPanel.date
                        ? [
                            _compactChip(
                              label: 'Hoy',
                              selected: _dateFilter == DateFilter.today,
                              onTap: () {
                                setState(() {
                                  _dateFilter = DateFilter.today;
                                  _activePanel = _HistoryFilterPanel.none;
                                });
                              },
                            ),
                            _compactChip(
                              label: 'Semana',
                              selected: _dateFilter == DateFilter.week,
                              onTap: () {
                                setState(() {
                                  _dateFilter = DateFilter.week;
                                  _activePanel = _HistoryFilterPanel.none;
                                });
                              },
                            ),
                            _compactChip(
                              label: 'Mes',
                              selected: _dateFilter == DateFilter.month,
                              onTap: () {
                                setState(() {
                                  _dateFilter = DateFilter.month;
                                  _activePanel = _HistoryFilterPanel.none;
                                });
                              },
                            ),
                          ]
                        : [
                            _compactChip(
                              label: 'Gastos',
                              selected: _typeFilter == TransactionFilter.expense,
                              onTap: () {
                                setState(() {
                                  _typeFilter = TransactionFilter.expense;
                                  _activePanel = _HistoryFilterPanel.none;
                                });
                              },
                            ),
                            _compactChip(
                              label: 'Ingresos',
                              selected: _typeFilter == TransactionFilter.income,
                              onTap: () {
                                setState(() {
                                  _typeFilter = TransactionFilter.income;
                                  _activePanel = _HistoryFilterPanel.none;
                                });
                              },
                            ),
                          ],
                  ),
                ],
              ],
            ),
          ),

          Expanded(
            child: transactionsAsync.when(
              data: (transactions) {
                if (transactions.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.receipt_long_outlined,
                          size: 72,
                          color: AppColors.textDark.withOpacity(0.18),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No hay transacciones',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDark.withOpacity(0.68),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Ajusta los filtros o agrega una nueva',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textDark.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final sectionedItems = _buildSectionedItems(transactions);
                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(10, 6, 10, 16),
                  itemCount: sectionedItems.length,
                  itemBuilder: (context, index) {
                    return sectionedItems[index];
                  },
                );
              },
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              error: (error, stack) => Center(
                child: Text(
                  'Error: $error',
                  style: const TextStyle(color: AppColors.textDark),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _compactChip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      showCheckmark: false,
      labelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: selected ? const Color(0xFF1F5F34) : AppColors.textDark,
      ),
      backgroundColor: const Color(0xFFF7FAF5),
      selectedColor: const Color(0xFFE2F1E6),
      color: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const Color(0xFFE2F1E6);
        }
        return const Color(0xFFF7FAF5);
      }),
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      pressElevation: 0,
      side: BorderSide(
        color: selected
            ? const Color(0xFF2E7D46)
            : AppColors.textDark.withOpacity(0.12),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  Widget _topFilterButton({
    required String label,
    required bool selected,
    required bool showArrow,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE2F1E6) : const Color(0xFFF7FAF5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected
                ? const Color(0xFF2E7D46)
                : AppColors.textDark.withOpacity(0.12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: selected ? const Color(0xFF1F5F34) : AppColors.textDark,
              ),
            ),
            if (showArrow) ...[
              const SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 16,
                color: selected ? const Color(0xFF1F5F34) : AppColors.textDark,
              ),
            ],
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSectionedItems(List<Transaction> transactions) {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final weekStart = todayStart.subtract(Duration(days: todayStart.weekday - 1));
    final monthStart = DateTime(now.year, now.month, 1);

    String sectionForDate(DateTime date) {
      final dateStart = DateTime(date.year, date.month, date.day);
      if (!dateStart.isBefore(todayStart)) {
        return 'Hoy';
      }
      if (!dateStart.isBefore(weekStart)) {
        return 'Esta semana';
      }
      if (!dateStart.isBefore(monthStart)) {
        return 'Este mes';
      }
      return 'Anteriores';
    }

    final items = <Widget>[];
    String? lastSection;

    for (final transaction in transactions) {
      final section = sectionForDate(transaction.date);
      if (section != lastSection) {
        items.add(
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 8, 4, 2),
            child: Text(
              section,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark.withOpacity(0.5),
              ),
            ),
          ),
        );
        lastSection = section;
      }

      items.add(TransactionCard(transaction: transaction));
    }

    return items;
  }
}

enum _HistoryFilterPanel { none, date, method }
