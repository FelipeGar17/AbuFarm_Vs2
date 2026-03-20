import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/enums.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/adaptive_text.dart';
import 'add_flock_screen.dart';
import 'flock_detail_screen.dart';
import 'flock_providers.dart';

class FlockListScreen extends ConsumerStatefulWidget {
  const FlockListScreen({super.key});

  @override
  ConsumerState<FlockListScreen> createState() => _FlockListScreenState();
}

class _FlockListScreenState extends ConsumerState<FlockListScreen> {
  bool _isAddButtonCollapsed = false;
  bool _isNavigating = false;

  Future<void> _pushAddFlock(BuildContext context) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const AddFlockScreen()),
    );
  }

  Future<void> _onAddButtonPressed() async {
    if (_isNavigating) return;

    setState(() {
      _isNavigating = true;
      _isAddButtonCollapsed = true;
    });

    HapticFeedback.lightImpact();
    await Future.delayed(const Duration(milliseconds: 180));
    if (!mounted) return;

    await _pushAddFlock(context);

    if (mounted) {
      setState(() {
        _isAddButtonCollapsed = false;
        _isNavigating = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final flocksAsync = ref.watch(activeFlocsProvider);
    final totalLayingAsync = ref.watch(totalLayingHensProvider);

    return Scaffold(
      body: Column(
        children: [
          // Header con estadísticas
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: SvgPicture.asset(
                      'assets/images/icons/plumafilled.svg',
                      width: 28,
                      height: 28,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                    label: 'Lotes de aves activos',
                    value: flocksAsync.when(
                      data: (flocks) => flocks.length.toString(),
                      loading: () => '...',
                      error: (_, __) => '0',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _StatCard(
                    icon: SvgPicture.asset(
                      'assets/images/icons/ponedora.svg',
                      width: 28,
                      height: 28,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                    label: 'Gallinas en postura',
                    value: totalLayingAsync.when(
                      data: (count) => count.toString(),
                      loading: () => '...',
                      error: (_, __) => '0',
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Lista de lotes
          Expanded(
            child: flocksAsync.when(
              data: (flocks) {
                if (flocks.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.pets_outlined,
                          size: 80,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(height: 16),
                        AdaptiveText(
                          'No hay lotes registrados',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextButton.icon(
                          onPressed: () => _pushAddFlock(context),
                          icon: const Icon(Icons.add),
                          label: const Text('Registrar primer lote'),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: flocks.length,
                  itemBuilder: (context, index) {
                    final flock = flocks[index];
                    return _FlockCard(flock: flock);
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(
                child: Text('Error: $error'),
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: _AnimatedAddFlockButton(
        isCollapsed: _isAddButtonCollapsed,
        onTap: _onAddButtonPressed,
      ),
    );
  }
}

class _AnimatedAddFlockButton extends StatelessWidget {
  final bool isCollapsed;
  final VoidCallback onTap;

  const _AnimatedAddFlockButton({
    required this.isCollapsed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeInOut,
          width: isCollapsed ? 62 : 240,
          height: 58,
          padding: EdgeInsets.symmetric(horizontal: isCollapsed ? 0 : 16),
          decoration: BoxDecoration(
            color: AppColors.greenPrimary,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: AppColors.greenPrimary.withOpacity(0.35),
                blurRadius: 12,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: isCollapsed
              ? Center(
                  child: SvgPicture.asset(
                    'assets/images/icons/ponedora.svg',
                    width: 30,
                    height: 30,
                    colorFilter: const ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                )
              : Row(
                  children: [
                    SvgPicture.asset(
                      'assets/images/icons/ponedora.svg',
                      width: 32,
                      height: 32,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: AdaptiveText(
                        'Agrega un nuevo lote',
                        maxLines: 1,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final Widget icon;
  final String label;
  final String value;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.greenPrimary,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.greenPrimary.withOpacity(0.26),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: Center(child: icon),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: AdaptiveText(
                    label,
                    maxLines: 2,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Center(
              child: AdaptiveText(
                value,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FlockCard extends StatelessWidget {
  final Flock flock;

  const _FlockCard({required this.flock});

  String _purposeLabel(FlockPurpose purpose) {
    switch (purpose) {
      case FlockPurpose.postura:
        return 'Postura';
      case FlockPurpose.engorde:
        return 'Engorde';
      case FlockPurpose.mixto:
        return 'Mixto';
    }
  }

  String _purposeIconAsset(FlockPurpose purpose) {
    switch (purpose) {
      case FlockPurpose.postura:
        return 'assets/images/icons/ponedora.svg';
      case FlockPurpose.engorde:
        return 'assets/images/icons/engorde.svg';
      case FlockPurpose.mixto:
        return 'assets/images/icons/mixtofilled.svg';
    }
  }

  Color _purposeColor(FlockPurpose purpose) {
    switch (purpose) {
      case FlockPurpose.postura:
        return const Color(0xFF1976D2);
      case FlockPurpose.engorde:
        return const Color(0xFFF57C00);
      case FlockPurpose.mixto:
        return const Color(0xFF7B1FA2);
    }
  }

  @override
  Widget build(BuildContext context) {
    final age = DateTime.now().difference(flock.acquisitionDate).inDays + flock.initialAgeInDays;
    final ageText = age < 30
        ? '$age días'
        : age < 365
            ? '${(age / 30).floor()} meses'
            : '${(age / 365).floor()} años';
    final purposeColor = _purposeColor(flock.purpose);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: purposeColor.withOpacity(0.16),
          child: SvgPicture.asset(
            _purposeIconAsset(flock.purpose),
            width: 20,
            height: 20,
            colorFilter: ColorFilter.mode(
              purposeColor,
              BlendMode.srcIn,
            ),
          ),
        ),
        title: AdaptiveText(
          flock.breed,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AdaptiveText('${_purposeLabel(flock.purpose)} • $ageText'),
            AdaptiveText(
              '${flock.currentQuantity} aves (${flock.mortalityCount} bajas)',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.circle,
              size: 12,
              color: flock.currentQuantity > 0 ? Colors.green : Colors.grey,
            ),
            const SizedBox(height: 4),
            AdaptiveText(
              flock.status.name,
              style: const TextStyle(fontSize: 10),
            ),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FlockDetailScreen(flockId: flock.id),
            ),
          );
        },
      ),
    );
  }
}
