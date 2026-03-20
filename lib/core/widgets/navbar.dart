import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/app_colors.dart';

class NequiNavBar extends StatelessWidget {
  final TabController tabController;

  const NequiNavBar({
    super.key,
    required this.tabController,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Contenedor de los 3 tabs normales
          Positioned(
            left: 0,
            right: 82, // Espacio para el botón flotante
            top: 12,
            child: Container(
              height: 62,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.greenTab.withOpacity(0.35),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(4),
              child: Row(
                children: [
                  _buildNormalTab(
                    index: 0,
                    iconActive: Icons.home,
                    iconInactive: Icons.home_outlined,
                    label: 'Inicio',
                  ),
                  const SizedBox(width: 4),
                  _buildNormalTab(
                    index: 1,
                    iconActive: Icons.egg,
                    iconInactive: Icons.egg_outlined,
                    label: 'Huevos',
                  ),
                  const SizedBox(width: 4),
                  _buildSvgTab(
                    index: 2,
                    svgActive: 'assets/images/icons/plumafilled.svg',
                    svgInactive: 'assets/images/icons/plumaoutline.svg',
                    label: 'Aves',
                  ),
                ],
              ),
            ),
          ),
          // Botón de dinero flotante (ovalado)
          Positioned(
            right: 4,
            top: 12,
            child: _buildFloatingMoneyButton(),
          ),
        ],
      ),
    );
  }

  Widget _buildNormalTab({
    required int index,
    required IconData iconActive,
    required IconData iconInactive,
    required String label,
  }) {
    final isActive = tabController.index == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          tabController.animateTo(index);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFFF4F7F2) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isActive ? [
              BoxShadow(
                color: const Color(0xFFF4F7F2).withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ] : [],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isActive ? iconActive : iconInactive,
                size: 22,
                color: AppColors.textDark,
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSvgTab({
    required int index,
    required String svgActive,
    required String svgInactive,
    required String label,
  }) {
    final isActive = tabController.index == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          tabController.animateTo(index);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFFF4F7F2) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isActive ? [
              BoxShadow(
                color: const Color(0xFFF4F7F2).withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ] : [],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                isActive ? svgActive : svgInactive,
                width: 23,
                height: 23,
                fit: BoxFit.contain,
                colorFilter: ColorFilter.mode(
                  AppColors.textDark,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  height: 1,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildFloatingMoneyButton() {
    final isActive = tabController.index == 3;

    return GestureDetector(
      onTap: () {
        tabController.animateTo(3);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 72,
        height: 62,
        decoration: BoxDecoration(
          color: isActive ? AppColors.greenTab : AppColors.greenPrimary,
          borderRadius: BorderRadius.circular(20), // Ovalado
          boxShadow: [
            BoxShadow(
              color: (isActive ? AppColors.greenTab : AppColors.greenPrimary)
                  .withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          isActive ? Icons.attach_money : Icons.attach_money_outlined,
          size: 36,
          color: Colors.white,
        ),
      ),
    );
  }
}
