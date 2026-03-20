import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/enums.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/app_feedback_snackbar.dart';
import '../../../shared/widgets/adaptive_text.dart';
import '../data/flock_repository.dart';

class AddFlockScreen extends ConsumerStatefulWidget {
  const AddFlockScreen({super.key});

  @override
  ConsumerState<AddFlockScreen> createState() => _AddFlockScreenState();
}

class _AddFlockScreenState extends ConsumerState<AddFlockScreen> {
  final _formKey = GlobalKey<FormState>();
  final _speciesController = TextEditingController(text: 'Gallina');
  final _breedController = TextEditingController();
  final _quantityController = TextEditingController();
  final _sourceController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _notesController = TextEditingController();
  final _initialAgeController = TextEditingController();

  FlockPurpose _purpose = FlockPurpose.postura;
  FlockCategory _initialCategory = FlockCategory.pollitoDesconocido;
  DateTime _acquisitionDate = DateTime.now();
  bool _isLoading = false;

  @override
  void dispose() {
    _speciesController.dispose();
    _breedController.dispose();
    _quantityController.dispose();
    _sourceController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _notesController.dispose();
    _initialAgeController.dispose();
    super.dispose();
  }

  Future<void> _saveFlock() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final repository = ref.read(flockRepositoryProvider);

      await repository.createFlock(
        purpose: _purpose,
        species: _speciesController.text.trim(),
        breed: _breedController.text.trim(),
        acquisitionDate: _acquisitionDate,
        initialQuantity: int.parse(_quantityController.text),
        initialAgeInDays: int.tryParse(_initialAgeController.text) ?? 0,
        initialCategory: _initialCategory,
        source:
            _sourceController.text.trim().isEmpty
                ? null
                : _sourceController.text.trim(),
        purchasePrice:
            _priceController.text.trim().isEmpty
                ? null
                : double.parse(_priceController.text),
        description:
            _descriptionController.text.trim().isEmpty
                ? null
                : _descriptionController.text.trim(),
        notes:
            _notesController.text.trim().isEmpty
                ? null
                : _notesController.text.trim(),
      );

      if (mounted) {
        Navigator.of(context).pop();
        showAppFeedbackSnackBar(
          context,
          message: 'Lote registrado exitosamente',
          type: AppFeedbackType.success,
        );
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
        title: const Text('Registrar Lote'),
        backgroundColor: AppColors.backgroundSoft,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
          children: [
            _SectionCard(
              title: 'Información principal',
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<FlockPurpose>(
                          value: _purpose,
                          isExpanded: true,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textDark,
                          ),
                          dropdownColor: Colors.white,
                          decoration: _inputDecoration('Propósito'),
                          items: FlockPurpose.values.map((purpose) {
                            return DropdownMenuItem(
                              value: purpose,
                              child: Text(
                                purpose.name.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textDark,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _purpose = value);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<FlockCategory>(
                          value: _initialCategory,
                          isExpanded: true,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textDark,
                          ),
                          dropdownColor: Colors.white,
                          decoration: _inputDecoration('Categoría inicial'),
                          items: FlockCategory.values.map((category) {
                            return DropdownMenuItem(
                              value: category,
                              child: Text(
                                category.label,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textDark,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _initialCategory = value);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _speciesController,
                          style: const TextStyle(fontSize: 13),
                          decoration: _inputDecoration('Especie'),
                          validator: (v) => v?.trim().isEmpty ?? true
                              ? 'Campo requerido'
                              : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _breedController,
                          style: const TextStyle(fontSize: 13),
                          decoration: _inputDecoration('Raza',
                              hint: 'Ej: Criolla'),
                          validator: (v) => v?.trim().isEmpty ?? true
                              ? 'Campo requerido'
                              : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _SectionCard(
              title: 'Cantidad y edad',
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _quantityController,
                          style: const TextStyle(fontSize: 13),
                          decoration: _inputDecoration('Cantidad inicial'),
                          keyboardType: TextInputType.number,
                          validator: (v) {
                            if (v?.trim().isEmpty ?? true) return 'Campo requerido';
                            final qty = int.tryParse(v!);
                            if (qty == null || qty <= 0) return 'Cantidad inválida';
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _initialAgeController,
                          style: const TextStyle(fontSize: 13),
                          decoration: _inputDecoration('Edad (días)', hint: 'Ej: 5'),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: _acquisitionDate,
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now(),
                      );
                      if (date != null) {
                        setState(() => _acquisitionDate = date);
                      }
                    },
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
                            child: AdaptiveText(
                              'Fecha de adquisición: '
                              '${_acquisitionDate.day}/${_acquisitionDate.month}/${_acquisitionDate.year}',
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _SectionCard(
              title: 'Compra y detalles',
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _sourceController,
                          style: const TextStyle(fontSize: 13),
                          decoration: _inputDecoration('Lugar de compra', hint: 'Opcional'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _priceController,
                          style: const TextStyle(fontSize: 13),
                          decoration: _inputDecoration('Precio', hint: 'Opcional', prefix: '\$ '),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _descriptionController,
                    style: const TextStyle(fontSize: 13),
                    decoration: _inputDecoration('Descripción', hint: 'Opcional'),
                    maxLines: 2,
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
            const SizedBox(height: 22),
            SizedBox(
              height: 52,
              child: FilledButton(
                onPressed: _isLoading ? null : _saveFlock,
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
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : const Text(
                        'Guardar Lote',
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
  final String title;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.child,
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
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AdaptiveText(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark.withOpacity(0.65),
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}
