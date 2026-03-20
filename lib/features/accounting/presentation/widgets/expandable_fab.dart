import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../../../core/theme/app_colors.dart';
import '../screens/add_income_screen.dart';
import '../screens/add_expense_screen.dart';
import '../screens/history_screen.dart';

class ExpandableFab extends StatefulWidget {
  const ExpandableFab({super.key});

  @override
  State<ExpandableFab> createState() => _ExpandableFabState();
}

class _ExpandableFabState extends State<ExpandableFab>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _expandAnimation;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _toggle() async {
    if (_isExpanded) {
      Navigator.of(context, rootNavigator: true).maybePop();
      return;
    }

    setState(() => _isExpanded = true);
    _controller.forward();

    await showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Cerrar acciones',
      barrierColor: Colors.white.withOpacity(0.68),
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (dialogContext, _, __) {
        return SafeArea(
          child: Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 16, bottom: 16),
              child: SizedBox(
                width: 300,
                height: 300,
                child: Stack(
                  alignment: Alignment.bottomRight,
                  clipBehavior: Clip.none,
                  children: [
                    _buildOptionButton(
                      icon: Icons.remove_circle_outline,
                      color: const Color(0xFF6FA4CD),
                      label: 'Gasto',
                      onTap: () => _onActionTap(dialogContext, 'gasto'),
                      angleInDegrees: 180,
                      radius: 96,
                    ),
                    _buildOptionButton(
                      icon: Icons.add_circle_outline,
                      color: const Color(0xFF7BAFD6),
                      label: 'Ingreso',
                      onTap: () => _onActionTap(dialogContext, 'ingreso'),
                      angleInDegrees: 225,
                      radius: 112,
                    ),
                    _buildOptionButton(
                      icon: Icons.history,
                      color: const Color(0xFF89BADC),
                      label: 'Historial',
                      onTap: () => _onActionTap(dialogContext, 'historial'),
                      angleInDegrees: 270,
                      radius: 96,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, animation, _, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );

    if (mounted) {
      await _controller.reverse();
      setState(() => _isExpanded = false);
    }
  }

  void _navigate(String route) {
    switch (route) {
      case 'ingreso':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AddIncomeScreen()),
        );
        break;
      case 'gasto':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AddExpenseScreen()),
        );
        break;
      case 'historial':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const HistoryScreen()),
        );
        break;
    }
  }

  void _onActionTap(BuildContext dialogContext, String route) {
    Navigator.of(dialogContext).pop();
    Future<void>.microtask(() => _navigate(route));
  }

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: _toggle,
      backgroundColor: _isExpanded
          ? AppColors.greenPrimary.withOpacity(0.72)
          : AppColors.greenPrimary,
      child: AnimatedBuilder(
        animation: _expandAnimation,
        builder: (context, child) {
          return Transform.rotate(
            angle: _expandAnimation.value * math.pi / 4,
            child: Icon(_isExpanded ? Icons.close : Icons.add),
          );
        },
      ),
    );
  }

  Widget _buildOptionButton({
    required IconData icon,
    required Color color,
    required String label,
    required VoidCallback onTap,
    required double angleInDegrees,
    required double radius,
  }) {
    final radians = angleInDegrees * math.pi / 180;
    final offsetX = math.cos(radians) * radius;
    final offsetY = math.sin(radians) * radius;

    return AnimatedBuilder(
      animation: _expandAnimation,
      builder: (context, child) {
        final progress = _expandAnimation.value;
        return Transform.translate(
          offset: Offset(offsetX * progress, offsetY * progress),
          child: Opacity(
            opacity: progress,
            child: Transform.scale(
              scale: progress,
              child: FloatingActionButton(
                heroTag: '${label}ActionFab',
                backgroundColor: color,
                onPressed: _isExpanded ? onTap : null,
                child: Icon(icon, color: Colors.white, size: 28),
              ),
            ),
          ),
        );
      },
    );
  }
}
