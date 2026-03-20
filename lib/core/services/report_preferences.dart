import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReportPreferences {
  static const String _lastViewedReportKey = 'last_viewed_report';

  // Fecha de prueba temporal para ver la card en cualquier día.
  // Para volver al comportamiento real, cambia este método a DateTime.now().
  DateTime _referenceDate() {
    return DateTime.now();
  }

  /// Verificar si el reporte debe mostrarse
  /// Retorna true si:
  /// 1. Es el último día del mes O el primer día del mes siguiente
  /// 2. Y el reporte de ese mes NO ha sido visto
  Future<bool> shouldShowReport() async {
    final now = _referenceDate();
    
    // Verificar si es día válido (último día del mes o primer día del siguiente)
    if (!_isValidReportDay(now)) {
      return false;
    }

    // Obtener el último reporte visto
    final prefs = await SharedPreferences.getInstance();
    final lastViewedStr = prefs.getString(_lastViewedReportKey);
    
    if (lastViewedStr == null) {
      return true; // Nunca se ha visto ningún reporte
    }

    final lastViewed = DateTime.parse(lastViewedStr);
    
    // Si es día 1, verificar que no se haya visto el reporte del mes anterior
    if (now.day == 1) {
      final previousMonth = DateTime(now.year, now.month - 1);
      return !_isSameMonth(lastViewed, previousMonth);
    }
    
    // Si es último día del mes, verificar que no se haya visto el reporte de este mes
    return !_isSameMonth(lastViewed, now);
  }

  /// Marcar el reporte actual como visto
  Future<void> markReportAsViewed() async {
    final prefs = await SharedPreferences.getInstance();
    final now = _referenceDate();
    
    // Si es día 1, guardar el mes anterior (porque es el reporte del mes que terminó)
    final reportMonth = now.day == 1 
        ? DateTime(now.year, now.month - 1)
        : now;
    
    await prefs.setString(_lastViewedReportKey, reportMonth.toIso8601String());
  }

  /// Obtener el mes del reporte a mostrar
  DateTime getReportMonth() {
    final now = _referenceDate();
    
    // Si es día 1, el reporte es del mes anterior
    if (now.day == 1) {
      return DateTime(now.year, now.month - 1);
    }
    
    // Si es último día, el reporte es del mes actual
    return DateTime(now.year, now.month);
  }

  /// Verificar si es un día válido para mostrar el reporte
  bool _isValidReportDay(DateTime date) {
    // Día 1 del mes
    if (date.day == 1) return true;
    
    // Último día del mes
    final lastDayOfMonth = DateTime(date.year, date.month + 1, 0).day;
    return date.day == lastDayOfMonth;
  }

  /// Verificar si dos fechas están en el mismo mes
  bool _isSameMonth(DateTime date1, DateTime date2) {
    return date1.year == date2.year && date1.month == date2.month;
  }
}

// Provider del servicio
final reportPreferencesProvider = Provider<ReportPreferences>((ref) {
  return ReportPreferences();
});

// Provider para verificar si debe mostrar el reporte (stream que se actualiza)
final shouldShowReportProvider = FutureProvider<bool>((ref) async {
  final service = ref.watch(reportPreferencesProvider);
  return await service.shouldShowReport();
});
