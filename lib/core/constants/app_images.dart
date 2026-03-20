/// Rutas centralizadas de assets de imágenes
/// 
/// Uso: Image.asset(AppImages.logoMain)
class AppImages {
  // Base path
  static const String _basePath = 'assets/images';
  
  // ==================== LOGOS ====================
  static const String logoMain = '$_basePath/logos/TituloAbufarm.png';
  static const String logoWhite = '$_basePath/logos/logo_white.png';
  
  // ==================== ICONOS ====================
  static const String iconChicken = '$_basePath/icons/icon_chicken.png';
  static const String iconEgg = '$_basePath/icons/icon_egg.png';
  static const String iconFarm = '$_basePath/icons/icon_farm.png';
  
  // ==================== ILUSTRACIONES ====================
  static const String illustrationEmpty = '$_basePath/illustrations/empty_state.png';
  static const String illustrationSuccess = '$_basePath/illustrations/success.png';
  
  // ==================== FONDOS ====================
  static const String backgroundFarm = '$_basePath/backgrounds/farm_bg.png';
  
  // Nota: Actualizar esta clase cuando agregues nuevas imágenes
}
