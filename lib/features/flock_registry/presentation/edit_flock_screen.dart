import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' hide Column;
import '../../../core/database/app_database.dart';
import '../../../core/database/enums.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/app_feedback_snackbar.dart';
import '../../../shared/widgets/adaptive_text.dart';
import '../data/flock_repository.dart';
import 'flock_providers.dart';

class EditFlockScreen extends ConsumerStatefulWidget {
  final int flockId;

  const EditFlockScreen({super.key, required this.flockId});

  @override
  ConsumerState<EditFlockScreen> createState() => _EditFlockScreenState();
}

class _EditFlockScreenState extends ConsumerState<EditFlockScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _notesController = TextEditingController();
  FlockPurpose? _selectedPurpose;
  bool _isLoading = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadFlockData();
  }

  Future<void> _loadFlockData() async {
    final flock = await ref
        .read(flockByIdProvider(widget.flockId).future);

    if (flock != null && mounted) {
      setState(() {
        _nameController.text = flock.breed;
        _notesController.text = flock.notes ?? '';
        _selectedPurpose = flock.purpose;
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final db = ref.read(flockByIdProvider(widget.flockId).future);
      final flock = await db;

      if (flock != null) {
        // Actualizar usando Drift
        final repository = ref.read(flockRepositoryProvider);
        await (repository.db.update(repository.db.flocks)
              ..where((f) => f.id.equals(flock.id)))
            .write(
          FlocksCompanion(
            breed: Value(_nameController.text.trim()),
            purpose: Value(_selectedPurpose!),
            notes: Value(_notesController.text.trim().isEmpty
                ? null
                : _notesController.text.trim()),
          ),
        );

        if (mounted) {
          showAppFeedbackSnackBar(
            context,
            message: 'Lote actualizado',
            type: AppFeedbackType.success,
          );
          Navigator.pop(context);
        }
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
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: AppColors.backgroundSoft,
        appBar: AppBar(
          title: const Text('Editar Lote'),
          backgroundColor: AppColors.backgroundSoft,
          elevation: 0,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundSoft,
      appBar: AppBar(
        title: const Text('Editar Lote'),
        backgroundColor: AppColors.backgroundSoft,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SectionCard(
                title: 'Información principal',
                child: Column(
                  children: [
                    TextFormField(
                      controller: _nameController,
                      style: const TextStyle(fontSize: 13),
                      decoration: _inputDecoration(
                        'Nombre del lote *',
                        hint: 'Ej: Lote A, Pollitos Enero',
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'El nombre es obligatorio';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<FlockPurpose>(
                      value: _selectedPurpose,
                      isExpanded: true,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textDark,
                      ),
                      dropdownColor: Colors.white,
                      decoration: _inputDecoration('Propósito *'),
                      items: FlockPurpose.values.map((purpose) {
                        return DropdownMenuItem(
                          value: purpose,
                          child: Text(
                            purpose == FlockPurpose.postura
                                ? 'Postura'
                                : purpose == FlockPurpose.engorde
                                    ? 'Engorde'
                                    : 'Mixto',
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textDark,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() => _selectedPurpose = value);
                      },
                      validator: (value) {
                        if (value == null) {
                          return 'Seleccione el propósito';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              _SectionCard(
                title: 'Notas',
                child: TextFormField(
                  controller: _notesController,
                  style: const TextStyle(fontSize: 13),
                  decoration: _inputDecoration(
                    'Notas',
                    hint: 'Opcional: observaciones adicionales',
                  ),
                  maxLines: 3,
                ),
              ),

              const SizedBox(height: 14),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF6EE),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFCDE6D6)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, color: AppColors.greenPrimary),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: AdaptiveText(
                        'No se puede modificar la fecha de adquisición, edad inicial ni cantidad para mantener consistencia con el historial.',
                        style: TextStyle(fontSize: 12, color: AppColors.textDark),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              SizedBox(
                height: 52,
                child: FilledButton(
                  onPressed: _isSaving ? null : _saveChanges,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.greenPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: _isSaving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'Guardar Cambios',
                          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, {String? hint}) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: TextStyle(
        fontSize: 12,
        color: AppColors.textDark.withOpacity(0.72),
      ),
      hintStyle: TextStyle(
        fontSize: 12,
        color: AppColors.textDark.withOpacity(0.42),
      ),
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
