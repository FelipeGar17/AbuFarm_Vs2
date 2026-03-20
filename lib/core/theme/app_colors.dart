import 'package:flutter/material.dart';

/// Constantes de colores centralizadas para fácil acceso en toda la app
class AppColors {
  // ==================== BASE ====================
  static const Color background = Color(0xFFFFFFFF);
  static const Color backgroundWarm = Color(0xFFF9FAF7);
  static const Color backgroundSoft = Color(0xFFF4F7F2); // Fondo suave para AppBar
  static const Color textSecondary = Color(0xFF5F6368);
  static const Color textPrimary = Color(0xFF202124);
  static const Color textDark = Color(0xFF222D1B); // Texto principal oscuro
  
  // ==================== VERDE (Naturaleza, salud) ====================
  static const Color greenPrimary = Color(0xFF2E7D32);
  static const Color greenLight = Color(0xFF66BB6A);
  static const Color greenSoft = Color(0xFFE8F5E9);
  static const Color greenTab = Color(0xFFABC29C); // Tab seleccionado
  
  // ==================== NARANJA (Energía, huevos, acción) ====================
  static const Color orangePrimary = Color(0xFFF57C00);
  static const Color orangeSoft = Color(0xFFFFB74D);
  static const Color orangeLight = Color(0xFFFFF3E0);
  
  // ==================== ROJO (Alertas, muertes) ====================
  static const Color redPrimary = Color(0xFFD32F2F);
  static const Color redSoft = Color(0xFFEF5350);
  static const Color redLight = Color(0xFFFFEBEE);
  
  // ==================== AZUL (Finanzas, info) ====================
  static const Color bluePrimary = Color(0xFF1976D2);
  static const Color blueLight = Color(0xFF64B5F6);
  static const Color blueSoft = Color(0xFFE3F2FD);
  
  // ==================== GRADIENTES ====================
  static const LinearGradient greenGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [greenPrimary, greenLight],
  );
  
  static const LinearGradient orangeGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [orangePrimary, orangeSoft],
  );
  
  static const LinearGradient blueGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [bluePrimary, blueLight],
  );
  
  // ==================== SOMBRAS ====================
  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];
  
  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 4,
      offset: const Offset(0, 1),
    ),
  ];
}
