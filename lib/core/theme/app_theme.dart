import 'package:abufarm_official/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AppTheme {
  // ==================== PALETA DE COLORES ====================
  
  // 1️⃣ BASE (Limpieza y claridad)
  static const Color background = Color(0xFFFFFFFF);        // Blanco principal
  static const Color backgroundWarm = Color(0xFFF9FAF7);    // Blanco cálido / fondo suave
  static const Color textSecondary = Color(0xFF5F6368);     // Gris texto secundario
  static const Color textPrimary = Color(0xFF202124);       // Negro texto principal
  
  // 2️⃣ VERDE (Naturaleza, salud, estabilidad)
  static const Color greenPrimary = Color(0xFF2E7D32);      // Verde primario
  static const Color greenLight = Color(0xFF66BB6A);        // Verde claro
  static const Color greenSoft = Color(0xFFE8F5E9);         // Verde muy suave (fondos estados OK)
  
  // 3️⃣ NARANJA (Energía, huevos, acción)
  static const Color orangePrimary = Color(0xFFF57C00);     // Naranja principal
  static const Color orangeSoft = Color(0xFFFFB74D);        // Naranja suave
  static const Color orangeLight = Color(0xFFFFF3E0);       // Naranja claro fondo
  
  // 4️⃣ ROJO (Alertas, muertes, crítico)
  static const Color redPrimary = Color(0xFFD32F2F);        // Rojo principal (muertes, errores)
  static const Color redSoft = Color(0xFFEF5350);           // Rojo suave (hover, alertas leves)
  static const Color redLight = Color(0xFFFFEBEE);          // Rojo fondo (advertencias)
  
  // 5️⃣ AZUL (Finanzas, información)
  static const Color bluePrimary = Color(0xFF1976D2);       // Azul dinero (transacciones, balance)
  static const Color blueLight = Color(0xFF64B5F6);         // Azul claro (info secundaria)
  static const Color blueSoft = Color(0xFFE3F2FD);          // Azul fondo (informativos)
  
  // ==================== USO ESTRATÉGICO ====================
  // - orangePrimary → FAB, CTAs principales, iconos de huevos
  // - greenPrimary → Tab activo, confirmaciones, estados saludables
  // - redPrimary → Muertes, eliminar, alertas críticas
  // - bluePrimary → Ver historial, transacciones financieras
  
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: greenPrimary,
        secondary: orangePrimary,
        tertiary: bluePrimary,
        error: redPrimary,
        surface: background,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: textPrimary,
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: backgroundWarm,
      
      // AppBar
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: AppColors.backgroundSoft,
        foregroundColor: AppColors.textDark,
        iconTheme: IconThemeData(color: AppColors.textDark),
      ),
      
      // Cards
      cardTheme: CardTheme(
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: background,
      ),
      
      // Input
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: background,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      
      // FloatingActionButton
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: orangePrimary,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      
      // Tabs
      tabBarTheme: TabBarTheme(
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white70,
        indicatorColor: orangePrimary,
        indicatorSize: TabBarIndicatorSize.tab,
      ),
      
      // Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: orangePrimary,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: greenPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
      
      // Chips
      chipTheme: ChipThemeData(
        backgroundColor: greenSoft,
        labelStyle: const TextStyle(color: greenPrimary),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
  
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.dark(
        primary: greenLight,
        secondary: orangeSoft,
        tertiary: blueLight,
        error: redSoft,
        surface: const Color(0xFF121212),
        onPrimary: Colors.black,
        onSecondary: Colors.black,
        onSurface: Colors.white,
        onError: Colors.black,
      ),
      scaffoldBackgroundColor: const Color(0xFF121212),
      
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: const Color(0xFF1F1F1F),
        foregroundColor: Colors.white,
      ),
      
      cardTheme: CardTheme(
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: const Color(0xFF1F1F1F),
      ),
      
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: const Color(0xFF2C2C2C),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: orangeSoft,
        foregroundColor: Colors.black,
        elevation: 4,
      ),
      
      tabBarTheme: TabBarTheme(
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white60,
        indicatorColor: orangeSoft,
        indicatorSize: TabBarIndicatorSize.tab,
      ),
      
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: orangeSoft,
          foregroundColor: Colors.black,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: greenLight,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
      
      chipTheme: ChipThemeData(
        backgroundColor: greenPrimary.withOpacity(0.2),
        labelStyle: TextStyle(color: greenLight),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
