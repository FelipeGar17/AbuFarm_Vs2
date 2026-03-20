// Enums para la base de datos

enum FlockPurpose {
  postura,    // Gallinas ponedoras
  engorde,    // Pollos de engorde
  mixto,      // Uso mixto
}

enum FlockStatus {
  activo,     // Lote activo
  cerrado,    // Lote cerrado/vendido
}

enum FlockCategory {
  // Pollitos
  pollitoMacho,
  pollitoHembra,
  pollitoDesconocido,
  
  // Juveniles
  juvenilMacho,
  juvenilHembra,
  
  // Adultos
  gallinaPostura,
  gallo,
  polloEngorde,
}

enum FlockEventType {
  compra,           // Compra inicial
  reclasificacion,  // Cambio de categoría
  mortalidad,       // Muerte de aves
  venta,            // Venta de aves
}

enum TransactionType {
  ingreso,
  gasto,
}

enum IncomeCategory {
  huevos,
  animalVivo,
  carne,
  abono,
  mixto,
  otro,
}

enum ExpenseCategory {
  lote,           // Compra de aves
  alimento,
  medicina,
  limpieza,
  mantenimiento,
  otro,
}

// Extensión para obtener labels legibles
extension FlockCategoryExtension on FlockCategory {
  String get label {
    switch (this) {
      case FlockCategory.pollitoMacho:
        return 'Pollito Macho';
      case FlockCategory.pollitoHembra:
        return 'Pollito Hembra';
      case FlockCategory.pollitoDesconocido:
        return 'Pollito';
      case FlockCategory.juvenilMacho:
        return 'Juvenil Macho';
      case FlockCategory.juvenilHembra:
        return 'Juvenil Hembra';
      case FlockCategory.gallinaPostura:
        return 'Gallina Postura';
      case FlockCategory.gallo:
        return 'Gallo';
      case FlockCategory.polloEngorde:
        return 'Pollo Engorde';
    }
  }
}
