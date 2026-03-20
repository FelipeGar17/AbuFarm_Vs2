import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/database/enums.dart';

class FlockRepository {
  final AppDatabase _db;

  FlockRepository(this._db);

  // Getter público para acceder a la db desde las pantallas
  AppDatabase get db => _db;

  // ==================== CRUD Básico ====================

  /// Obtener todos los lotes activos
  Stream<List<Flock>> watchActiveFlocks() {
    return (_db.select(_db.flocks)
          ..where((f) => f.status.equals(FlockStatus.activo.name)))
        .watch();
  }

  /// Obtener todos los lotes (activos e inactivos)
  Stream<List<Flock>> watchAllFlocks() {
    return _db.select(_db.flocks).watch();
  }

  /// Observar un lote específico con cambios en tiempo real
  Stream<Flock?> watchFlockById(int id) {
    return (_db.select(_db.flocks)..where((f) => f.id.equals(id)))
        .watchSingleOrNull();
  }

  /// Obtener un lote específico
  Future<Flock?> getFlockById(int id) {
    return (_db.select(_db.flocks)..where((f) => f.id.equals(id)))
        .getSingleOrNull();
  }

  /// Crear un nuevo lote
  Future<int> createFlock({
    required FlockPurpose purpose,
    required String species,
    required String breed,
    required DateTime acquisitionDate,
    required int initialQuantity,
      int initialAgeInDays = 0, 
    required FlockCategory initialCategory,
    String? source,
    double? purchasePrice,
    String? description,
    String? notes,
  }) async {
    // 1. Insertar el lote
    final flockId = await _db.into(_db.flocks).insert(
          FlocksCompanion.insert(
            purpose: purpose,
            species: species,
            breed: breed,
            acquisitionDate: acquisitionDate,
            initialQuantity: initialQuantity,
            initialAgeInDays: Value(initialAgeInDays),
            currentQuantity: initialQuantity,
            source: Value(source),
            purchasePrice: Value(purchasePrice),
            description: Value(description),
            notes: Value(notes),
          ),
        );

    // 2. Crear la composición inicial
    await _db.into(_db.flockCompositions).insert(
          FlockCompositionsCompanion.insert(
            flockId: flockId,
            date: acquisitionDate,
            category: initialCategory,
            quantity: initialQuantity,
          ),
        );

    // 3. Crear evento de compra
    await _db.into(_db.flockEvents).insert(
          FlockEventsCompanion.insert(
            flockId: flockId,
            eventType: FlockEventType.compra,
            date: acquisitionDate,
            quantityAffected: initialQuantity,
            notes: Value('Compra inicial del lote'),
          ),
        );

    // 4. Si tiene precio, crear transacción de gasto
    if (purchasePrice != null && purchasePrice > 0) {
      await _db.into(_db.transactions).insert(
            TransactionsCompanion.insert(
              type: TransactionType.gasto,
              concept: 'Compra lote: $breed',
              amount: purchasePrice,
              category: ExpenseCategory.lote.name,
              flockId: Value(flockId),
              quantity: Value(initialQuantity),
              date: acquisitionDate,
              description: Value('Compra de $initialQuantity aves'),
            ),
          );
    }

    return flockId;
  }

  /// Actualizar datos básicos de un lote
  Future<bool> updateFlock({
    required int id,
    String? species,
    String? breed,
    String? source,
    double? purchasePrice,
    String? description,
    String? notes,
  }) async {
    return await _db.update(_db.flocks).replace(
          (await getFlockById(id))!.copyWith(
            species: species,
            breed: breed,
            source: Value(source),
            purchasePrice: Value(purchasePrice),
            description: Value(description),
            notes: Value(notes),
          ),
        );
  }

  /// Cerrar un lote (cuando current_quantity llega a 0)
  Future<void> closeFlock(int flockId) async {
    await (_db.update(_db.flocks)..where((f) => f.id.equals(flockId)))
        .write(const FlocksCompanion(status: Value(FlockStatus.cerrado)));
  }

  // ==================== Operaciones especiales ====================

  /// Registrar mortalidad
  Future<void> registerMortality({
    required int flockId,
    required int quantity,
    FlockCategory? category,
    required DateTime date,
    String? notes,
  }) async {
    final flock = await getFlockById(flockId);
    if (flock == null) return;

    final newQuantity = flock.currentQuantity - quantity;

    // 1. Obtener composición actual
    final currentCompositions = await getCurrentComposition(flockId);
    if (currentCompositions.isNotEmpty) {
      if (category != null) {
        // Reducir solo de la categoría específica
        final categoryComp = currentCompositions.where((c) => c.category == category).firstOrNull;
        if (categoryComp == null || categoryComp.quantity < quantity) {
          throw Exception('No hay suficientes aves en ${category.label} (disponible: ${categoryComp?.quantity ?? 0}, solicitado: $quantity)');
        }
        
        for (final comp in currentCompositions) {
          final newCompQuantity = comp.category == category 
              ? comp.quantity - quantity 
              : comp.quantity;
          
          if (newCompQuantity > 0) {
            await _db.into(_db.flockCompositions).insert(
              FlockCompositionsCompanion.insert(
                flockId: flockId,
                category: comp.category,
                quantity: newCompQuantity,
                date: date,
              ),
            );
          }
        }
      } else {
        // Reducir proporcionalmente de todas las categorías
        final totalCurrent = currentCompositions.fold(0, (sum, c) => sum + c.quantity);
        
        for (final comp in currentCompositions) {
          final proportion = comp.quantity / totalCurrent;
          final reduction = (quantity * proportion).round();
          final newCompQuantity = comp.quantity - reduction;
          
          if (newCompQuantity > 0) {
            await _db.into(_db.flockCompositions).insert(
              FlockCompositionsCompanion.insert(
                flockId: flockId,
                category: comp.category,
                quantity: newCompQuantity,
                date: date,
              ),
            );
          }
        }
      }
    }

    // 2. Actualizar cantidad en tabla flocks
    await (_db.update(_db.flocks)..where((f) => f.id.equals(flockId)))
        .write(FlocksCompanion(
      currentQuantity: Value(newQuantity),
      mortalityCount: Value(flock.mortalityCount + quantity),
    ));

    // 3. Crear evento
    await _db.into(_db.flockEvents).insert(
          FlockEventsCompanion.insert(
            flockId: flockId,
            eventType: FlockEventType.mortalidad,
            date: date,
            quantityAffected: quantity,
            notes: Value(notes),
          ),
        );

    // 4. Si llega a 0, cerrar lote
    if (newQuantity <= 0) {
      await closeFlock(flockId);
    }
  }

  /// Registrar venta de animales (para múltiples categorías en una operación)
  Future<void> registerBulkSale({
    required int flockId,
    required Map<FlockCategory, int> quantitiesByCategory,
    required DateTime date,
    String? notes,
  }) async {
    final flock = await getFlockById(flockId);
    if (flock == null) return;

    // Calcular total a vender
    final totalQuantity = quantitiesByCategory.values.fold<int>(0, (sum, qty) => sum + qty);
    final newQuantity = flock.currentQuantity - totalQuantity;

    // 1. Obtener composición actual
    final currentCompositions = await getCurrentComposition(flockId);
    if (currentCompositions.isEmpty) {
      throw Exception('No hay composición registrada para este lote');
    }

    // 2. Validar que hay suficientes aves en cada categoría
    for (final entry in quantitiesByCategory.entries) {
      final category = entry.key;
      final quantity = entry.value;
      final categoryComp = currentCompositions.where((c) => c.category == category).firstOrNull;
      
      if (categoryComp == null || categoryComp.quantity < quantity) {
        throw Exception('No hay suficientes aves en ${category.label} (disponible: ${categoryComp?.quantity ?? 0}, solicitado: $quantity)');
      }
    }

    // 3. Crear nueva composición con las cantidades reducidas
    for (final comp in currentCompositions) {
      final reduction = quantitiesByCategory[comp.category] ?? 0;
      final newCompQuantity = comp.quantity - reduction;
      
      if (newCompQuantity > 0) {
        await _db.into(_db.flockCompositions).insert(
          FlockCompositionsCompanion.insert(
            flockId: flockId,
            category: comp.category,
            quantity: newCompQuantity,
            date: date,
          ),
        );
      }
    }

    // 4. Actualizar cantidad en tabla flocks
    await (_db.update(_db.flocks)..where((f) => f.id.equals(flockId)))
        .write(FlocksCompanion(currentQuantity: Value(newQuantity)));

    // 5. Crear evento
    final categorySummary = quantitiesByCategory.entries
        .map((e) => '${e.value} ${e.key.label}')
        .join(', ');
    
    await _db.into(_db.flockEvents).insert(
          FlockEventsCompanion.insert(
            flockId: flockId,
            eventType: FlockEventType.venta,
            date: date,
            quantityAffected: totalQuantity,
            notes: Value(notes ?? 'Venta: $categorySummary'),
          ),
        );

    // Nota: La transacción de ingreso se crea desde el módulo de accounting,
    // no aquí. Este método solo actualiza la composición del lote.

    // 6. Si llega a 0, cerrar lote
    if (newQuantity <= 0) {
      await closeFlock(flockId);
    }
  }

  /// Registrar venta de animales (método legacy para una sola categoría)
  @Deprecated('Usa registerBulkSale() para evitar duplicaciones')
  Future<void> registerSale({
    required int flockId,
    required int quantity,
    required double amount,
    FlockCategory? category,
    required DateTime date,
    String? notes,
  }) async {
    if (category != null) {
      // Si hay categoría específica, usar el método bulk con un solo item
      await registerBulkSale(
        flockId: flockId,
        quantitiesByCategory: {category: quantity},
        date: date,
        notes: notes,
      );
    } else {
      // Reducir proporcionalmente (comportamiento original)
      final flock = await getFlockById(flockId);
      if (flock == null) return;

      final currentCompositions = await getCurrentComposition(flockId);
      if (currentCompositions.isEmpty) return;

      final totalCurrent = currentCompositions.fold(0, (sum, c) => sum + c.quantity);
      final quantitiesByCategory = <FlockCategory, int>{};
      
      for (final comp in currentCompositions) {
        final proportion = comp.quantity / totalCurrent;
        final reduction = (quantity * proportion).round();
        quantitiesByCategory[comp.category] = reduction;
      }

      await registerBulkSale(
        flockId: flockId,
        quantitiesByCategory: quantitiesByCategory,
        date: date,
        notes: notes,
      );
    }
  }

  /// Reclasificar aves (pollitos → gallinas, etc.)
  Future<void> reclassifyBirds({
    required int flockId,
    required FlockCategory fromCategory,
    required FlockCategory toCategory,
    required int quantity,
    required DateTime date,
    String? notes,
  }) async {
    // 1. Obtener composición actual
    final currentCompositions = await getCurrentComposition(flockId);
    
    // 2. Validar que existe la categoría origen con suficientes aves
    final fromComp = currentCompositions.where((c) => c.category == fromCategory).firstOrNull;
    if (fromComp == null || fromComp.quantity < quantity) {
      throw Exception('No hay suficientes aves en ${fromCategory.label} (disponible: ${fromComp?.quantity ?? 0}, solicitado: $quantity)');
    }
    
    // 3. Crear nueva composición con las cantidades actualizadas
    for (final comp in currentCompositions) {
      int newQuantity = comp.quantity;
      
      // Reducir de la categoría origen
      if (comp.category == fromCategory) {
        newQuantity = comp.quantity - quantity;
      }
      
      // Aumentar en la categoría destino
      if (comp.category == toCategory) {
        newQuantity = comp.quantity + quantity;
      }
      
      // Solo insertar si la cantidad es mayor a 0
      if (newQuantity > 0) {
        await _db.into(_db.flockCompositions).insert(
              FlockCompositionsCompanion.insert(
                flockId: flockId,
                date: date,
                category: comp.category,
                quantity: newQuantity,
              ),
            );
      }
    }
    
    // 4. Si la categoría destino NO existía, crearla
    final existingTarget = currentCompositions.where((c) => c.category == toCategory).firstOrNull;
    if (existingTarget == null) {
      await _db.into(_db.flockCompositions).insert(
            FlockCompositionsCompanion.insert(
              flockId: flockId,
              date: date,
              category: toCategory,
              quantity: quantity,
            ),
          );
    }

    // 5. Crear evento
    await _db.into(_db.flockEvents).insert(
          FlockEventsCompanion.insert(
            flockId: flockId,
            eventType: FlockEventType.reclasificacion,
            date: date,
            quantityAffected: quantity,
            notes: Value(notes ?? 'Reclasificación: $quantity ${fromCategory.label} → ${toCategory.label}'),
          ),
        );
  }

  /// Obtener el total de gallinas en postura (de todos los lotes activos)
  Future<int> getTotalLayingHens() async {
    final compositions = await (_db.select(_db.flockCompositions)
          ..where((c) => c.category.equals(FlockCategory.gallinaPostura.name))
          ..orderBy([(c) => OrderingTerm.desc(c.date)]))
        .get();

    // Agrupar por lote y tomar la última composición de cada uno
    final Map<int, int> latestByFlock = {};
    for (final comp in compositions) {
      if (!latestByFlock.containsKey(comp.flockId)) {
        latestByFlock[comp.flockId] = comp.quantity;
      }
    }

    return latestByFlock.values.fold<int>(0, (sum, qty) => sum + qty);
  }

  /// Observar el total de gallinas en postura con actualizaciones en tiempo real
  Stream<int> watchTotalLayingHens() async* {
    await for (final compositions in (_db.select(_db.flockCompositions)
              ..where((c) => c.category.equals(FlockCategory.gallinaPostura.name))
              ..orderBy([(c) => OrderingTerm.desc(c.date)]))
            .watch()) {
      // Agrupar por lote y tomar la última composición de cada uno
      final Map<int, int> latestByFlock = {};
      for (final comp in compositions) {
        if (!latestByFlock.containsKey(comp.flockId)) {
          latestByFlock[comp.flockId] = comp.quantity;
        }
      }

      yield latestByFlock.values.fold<int>(0, (sum, qty) => sum + qty);
    }
  }

  /// Obtener composición actual de un lote
  Future<List<FlockComposition>> getCurrentComposition(int flockId) async {
    // Obtener la fecha de la última composición
    final latestDate = await (_db.selectOnly(_db.flockCompositions)
          ..addColumns([_db.flockCompositions.date.max()])
          ..where(_db.flockCompositions.flockId.equals(flockId)))
        .getSingle();

    final maxDate = latestDate.read(_db.flockCompositions.date.max());
    if (maxDate == null) return [];

    // Obtener todas las composiciones de esa fecha
    return await (_db.select(_db.flockCompositions)
          ..where((c) => c.flockId.equals(flockId) & c.date.equals(maxDate)))
        .get();
  }

  /// Stream de composición actual de un lote
  Stream<List<FlockComposition>> watchFlockComposition(int flockId) async* {
    // Observar TODAS las composiciones del lote ordenadas por fecha descendente
    await for (final allCompositions in (_db.select(_db.flockCompositions)
          ..where((c) => c.flockId.equals(flockId))
          ..orderBy([(c) => OrderingTerm.desc(c.date)]))
        .watch()) {
      
      if (allCompositions.isEmpty) {
        yield [];
        continue;
      }
      
      // Obtener la fecha más reciente
      final maxDate = allCompositions.first.date;
      
      // Filtrar solo las composiciones de la fecha más reciente
      final latestCompositions = allCompositions
          .where((c) => c.date.isAtSameMomentAs(maxDate))
          .toList();
      
      yield latestCompositions;
    }
  }

  /// Obtener historial de eventos de un lote
  Stream<List<FlockEvent>> watchFlockEvents(int flockId) {
    return (_db.select(_db.flockEvents)
          ..where((e) => e.flockId.equals(flockId))
          ..orderBy([(e) => OrderingTerm.desc(e.date)]))
        .watch();
  }

  /// Obtener total de muertes del mes actual
  Future<int> getMonthlyDeaths() async {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 1);

    final events = await (_db.select(_db.flockEvents)
          ..where((e) =>
              e.eventType.equals(FlockEventType.mortalidad.name) &
              e.date.isBiggerOrEqualValue(startOfMonth) &
              e.date.isSmallerThanValue(endOfMonth)))
        .get();

    return events.fold<int>(0, (sum, event) => sum + event.quantityAffected);
  }

  /// Observar total de muertes del mes actual en tiempo real
  Stream<int> watchMonthlyDeaths() async* {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 1);

    await for (final events in (_db.select(_db.flockEvents)
              ..where((e) =>
                  e.eventType.equals(FlockEventType.mortalidad.name) &
                  e.date.isBiggerOrEqualValue(startOfMonth) &
                  e.date.isSmallerThanValue(endOfMonth)))
            .watch()) {
      yield events.fold<int>(0, (sum, event) => sum + event.quantityAffected);
    }
  }
}

// Provider del repositorio
final flockRepositoryProvider = Provider<FlockRepository>((ref) {
  final database = ref.watch(databaseProvider);
  return FlockRepository(database);
});
