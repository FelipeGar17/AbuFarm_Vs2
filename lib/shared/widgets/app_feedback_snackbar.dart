import 'dart:async';

import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

enum AppFeedbackType { success, error, warning, info }

OverlayEntry? _activeFeedbackOverlay;
Timer? _activeFeedbackTimer;

void showAppFeedbackSnackBar(
  BuildContext context, {
  required String message,
  AppFeedbackType type = AppFeedbackType.info,
  bool forceOverlay = false,
}) {
  final style = _styleByType(type);

  if (forceOverlay) {
    _showOverlayFeedback(
      context,
      message: message,
      style: style,
    );
    return;
  }

  final messenger = ScaffoldMessenger.of(context);

  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        backgroundColor: Colors.transparent,
        margin: const EdgeInsets.fromLTRB(14, 8, 14, 12),
        duration: const Duration(milliseconds: 2200),
        content: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            color: style.background,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: style.border),
            boxShadow: [
              BoxShadow(
                color: AppColors.textDark.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(style.icon, size: 18, color: style.iconColor),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
}

void _showOverlayFeedback(
  BuildContext context, {
  required String message,
  required _SnackStyle style,
}) {
  final overlay = Overlay.of(context, rootOverlay: true);
  // ignore: unnecessary_null_comparison
  if (overlay == null) {
    return;
  }

  _activeFeedbackTimer?.cancel();
  _activeFeedbackOverlay?.remove();

  final bottomInset = MediaQuery.of(context).viewInsets.bottom;

  final entry = OverlayEntry(
    builder: (_) => Positioned(
      left: 14,
      right: 14,
      bottom: 20 + bottomInset,
      child: Material(
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            color: style.background,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: style.border),
            boxShadow: [
              BoxShadow(
                color: AppColors.textDark.withOpacity(0.12),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(style.icon, size: 18, color: style.iconColor),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  _activeFeedbackOverlay = entry;
  overlay.insert(entry);

  _activeFeedbackTimer = Timer(const Duration(milliseconds: 2200), () {
    _activeFeedbackOverlay?.remove();
    _activeFeedbackOverlay = null;
    _activeFeedbackTimer = null;
  });
}

_SnackStyle _styleByType(AppFeedbackType type) {
  switch (type) {
    case AppFeedbackType.success:
      return const _SnackStyle(
        background: Color(0xFFEAF6EE),
        border: Color(0xFFCDE6D6),
        iconColor: AppColors.greenPrimary,
        icon: Icons.check_circle_rounded,
      );
    case AppFeedbackType.error:
      return const _SnackStyle(
        background: Color(0xFFFDECEC),
        border: Color(0xFFF4C6C6),
        iconColor: Color(0xFFD32F2F),
        icon: Icons.error_rounded,
      );
    case AppFeedbackType.warning:
      return const _SnackStyle(
        background: Color(0xFFFFF4E5),
        border: Color(0xFFFFD9A8),
        iconColor: Color(0xFFE67E22),
        icon: Icons.warning_rounded,
      );
    case AppFeedbackType.info:
      return const _SnackStyle(
        background: Color(0xFFEAF2FF),
        border: Color(0xFFC7D9FF),
        iconColor: Color(0xFF2D6AE3),
        icon: Icons.info_rounded,
      );
  }
}

class _SnackStyle {
  final Color background;
  final Color border;
  final Color iconColor;
  final IconData icon;

  const _SnackStyle({
    required this.background,
    required this.border,
    required this.iconColor,
    required this.icon,
  });
}
