import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/database/enums.dart';
import '../../../../shared/widgets/app_feedback_snackbar.dart';
import '../../../flock_registry/data/flock_repository.dart';
import '../../data/accounting_repository.dart';
import '../widgets/income_category_selector.dart';
import '../widgets/flock_composition_form.dart';

class AddIncomeScreen extends ConsumerStatefulWidget {
  const AddIncomeScreen({super.key});

  @override
  ConsumerState<AddIncomeScreen> createState() => _AddIncomeScreenState();
}

class _AddIncomeScreenState extends ConsumerState<AddIncomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _conceptController = TextEditingController();
  final _notesController = TextEditingController();

  Set<IncomeCategory> _selectedCategories = {};
  DateTime _selectedDate = DateTime.now();
  int? _selectedFlockId;
  Map<FlockCategory, int> _saleQuantities = {};
  bool _isLoading = false;

  @override
  void dispose() {
    _amountController.dispose();
    _conceptController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  bool get _needsFlockSelection {
    return _selectedCategories.contains(IncomeCategory.animalVivo) ||
        _selectedCategories.contains(IncomeCategory.carne);
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _saveIncome() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCategories.isEmpty) {
      showAppFeedbackSnackBar(
        context,
        message: 'Selecciona al menos una categoría',
        type: AppFeedbackType.warning,
      );
      return;
    }

    if (_needsFlockSelection && _selectedFlockId == null) {
      showAppFeedbackSnackBar(
        context,
        message: 'Selecciona un lote',
        type: AppFeedbackType.warning,
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final repository = ref.read(accountingRepositoryProvider);
      final amount = double.parse(_amountController.text);
      final categoriesList = _selectedCategories.map((e) => e.name).toList();

      // Determinar categoría principal y subcategorías
      String mainCategory;
      String? subcategories;

      if (categoriesList.length == 1) {
        mainCategory = categoriesList.first;
      } else {
        mainCategory = IncomeCategory.mixto.name;
        subcategories = categoriesList.join(',');
      }

      // Calcular cantidad total vendida si es venta de animales
      int? totalQuantity;
      if (_needsFlockSelection && _saleQuantities.isNotEmpty) {
        totalQuantity =
            _saleQuantities.values.fold<int>(0, (sum, qty) => sum + qty);
      }

      // Guardar transacción
      await repository.addTransaction(
        type: TransactionType.ingreso,
        amount: amount,
        concept: _conceptController.text,
        category: mainCategory,
        subcategories: subcategories,
        date: _selectedDate,
        description:
            _notesController.text.isEmpty ? null : _notesController.text,
        flockId: _selectedFlockId,
        quantity: totalQuantity,
      );

      // Si es venta de animales, actualizar lote
      if (_needsFlockSelection && _selectedFlockId != null && _saleQuantities.isNotEmpty) {
        final flockRepo = ref.read(flockRepositoryProvider);
        
        // Filtrar solo las cantidades mayores a 0
        final validQuantities = Map<FlockCategory, int>.fromEntries(
          _saleQuantities.entries.where((e) => e.value > 0),
        );
        
        if (validQuantities.isNotEmpty) {
          await flockRepo.registerBulkSale(
            flockId: _selectedFlockId!,
            quantitiesByCategory: validQuantities,
            date: _selectedDate,
            notes: 'Venta registrada: ${_conceptController.text}',
          );
        }
      }

      if (mounted) {
        showAppFeedbackSnackBar(
          context,
          message: 'Ingreso registrado exitosamente',
          type: AppFeedbackType.success,
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        showAppFeedbackSnackBar(
          context,
          message: 'Error: $e',
          type: AppFeedbackType.error,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundSoft,
      appBar: AppBar(
        title: const Text('Registrar Ingreso'),
        backgroundColor: AppColors.backgroundSoft,
        elevation: 0,
        actions: [
          if (_isLoading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          children: [
            Row(
              children: [
                Icon(
                  Icons.category_rounded,
                  size: 16,
                  color: AppColors.textDark.withOpacity(0.55),
                ),
                const SizedBox(width: 6),
                Text(
                  'Categorías',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark.withOpacity(0.55),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _SectionCard(
              childPadding: const EdgeInsets.all(12),
              child: IncomeCategorySelector(
                selectedCategories: _selectedCategories,
                onChanged: (newCategories) {
                  setState(() {
                    _selectedCategories = newCategories;
                    if (!_needsFlockSelection) {
                      _selectedFlockId = null;
                      _saleQuantities.clear();
                    }
                  });
                },
              ),
            ),
            const SizedBox(height: 14),

            if (_needsFlockSelection) ...[
              Row(
                children: [
                  Icon(
                    Icons.inventory_2_outlined,
                    size: 16,
                    color: AppColors.textDark.withOpacity(0.55),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Venta por lote',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark.withOpacity(0.55),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              _SectionCard(
                child: FlockCompositionForm(
                  selectedFlockId: _selectedFlockId,
                  onFlockChanged: (flockId) {
                    setState(() {
                      _selectedFlockId = flockId;
                      _saleQuantities.clear();
                    });
                  },
                  saleQuantities: _saleQuantities,
                  onQuantitiesChanged: (quantities) {
                    setState(() {
                      _saleQuantities = quantities;
                    });
                  },
                ),
              ),
              const SizedBox(height: 14),
            ],

            Row(
              children: [
                Icon(
                  Icons.edit_note_rounded,
                  size: 16,
                  color: AppColors.textDark.withOpacity(0.55),
                ),
                const SizedBox(width: 6),
                Text(
                  'Datos del ingreso',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark.withOpacity(0.55),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _SectionCard(
              child: Column(
                children: [
                  TextFormField(
                    controller: _amountController,
                    style: const TextStyle(fontSize: 13),
                    decoration: _inputDecoration('Monto *', prefix: '\$ '),
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                    ],
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'El monto es requerido';
                      }
                      final amount = double.tryParse(value);
                      if (amount == null || amount <= 0) {
                        return 'Ingresa un monto válido mayor a 0';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _conceptController,
                    style: const TextStyle(fontSize: 13),
                    decoration: _inputDecoration(
                      'Concepto *',
                      hint: 'Ej: Venta de 50 docenas',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'El concepto es requerido';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: _selectDate,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7FAF5),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today_rounded, size: 18),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Fecha: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _notesController,
                    style: const TextStyle(fontSize: 13),
                    decoration: _inputDecoration('Notas', hint: 'Opcional'),
                    maxLines: 3,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            SizedBox(
              height: 52,
              child: FilledButton(
                onPressed: _isLoading ? null : _saveIncome,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.greenPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Guardar Ingreso',
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, {String? hint, String? prefix}) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixText: prefix,
      labelStyle: TextStyle(
        fontSize: 12,
        color: AppColors.textDark.withOpacity(0.72),
      ),
      hintStyle: TextStyle(
        fontSize: 12,
        color: AppColors.textDark.withOpacity(0.42),
      ),
      prefixStyle: const TextStyle(fontSize: 13),
      filled: true,
      fillColor: const Color(0xFFF7FAF5),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String? title;
  final Widget child;
  final EdgeInsetsGeometry childPadding;

  const _SectionCard({
    // ignore: unused_element_parameter
    this.title,
    required this.child,
    this.childPadding = const EdgeInsets.all(14),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.textDark.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: childPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title!,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark.withOpacity(0.65),
              ),
            ),
            const SizedBox(height: 10),
          ],
          child,
        ],
      ),
    );
  }
}
