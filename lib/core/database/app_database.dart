import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import '../constants/app_constants.dart';
import 'enums.dart';

part 'app_database.g.dart';

// ==================== TABLAS ====================

/// Tabla principal de lotes de aves
class Flocks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get purpose => textEnum<FlockPurpose>()();
  TextColumn get species => text().withLength(min: 1, max: 50)(); // gallina, pato, etc
  TextColumn get breed => text().withLength(min: 1, max: 100)(); // criolla, isa brown, etc
  DateTimeColumn get acquisitionDate => dateTime()();
  IntColumn get initialAgeInDays => integer().withDefault(const Constant(0))();
  IntColumn get initialQuantity => integer()();
  IntColumn get currentQuantity => integer()();
  IntColumn get mortalityCount => integer().withDefault(const Constant(0))();
  TextColumn get source => text().nullable()(); // lugar de compra
  RealColumn get purchasePrice => real().nullable()();
  TextColumn get description => text().nullable()();
  TextColumn get notes => text().nullable()();
  TextColumn get status => textEnum<FlockStatus>().withDefault(const Constant('activo'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Tabla de composición temporal de lotes (clasificación por edad/sexo)
class FlockCompositions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get flockId => integer().references(Flocks, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get date => dateTime()();
  TextColumn get category => textEnum<FlockCategory>()();
  IntColumn get quantity => integer()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Tabla de eventos del lote (historial completo)
class FlockEvents extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get flockId => integer().references(Flocks, #id, onDelete: KeyAction.cascade)();
  TextColumn get eventType => textEnum<FlockEventType>()();
  DateTimeColumn get date => dateTime()();
  IntColumn get quantityAffected => integer()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Tabla de registros de huevos (incremental)
class EggRecords extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get datetime => dateTime()(); // fecha + hora de recolección
  IntColumn get quantity => integer()(); // cantidad recogida en esta recolección
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Tabla de transacciones (ingresos y gastos)
class Transactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get type => textEnum<TransactionType>()();
  TextColumn get concept => text().withLength(min: 1, max: 200)(); // texto libre
  RealColumn get amount => real()();
  TextColumn get category => text()(); // IncomeCategory o ExpenseCategory según type
  TextColumn get subcategories => text().nullable()(); // para mixto: "huevos,abono"
  IntColumn get flockId => integer().nullable().references(Flocks, #id, onDelete: KeyAction.setNull)();
  IntColumn get quantity => integer().nullable()(); // cantidad de animales vendidos
  DateTimeColumn get date => dateTime()();
  TextColumn get description => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [
  Flocks,
  FlockCompositions,
  FlockEvents,
  EggRecords,
  Transactions,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => AppConstants.databaseVersion;

  // Migrations se agregarán aquí cuando sea necesario
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, AppConstants.databaseName));
    return NativeDatabase(file);
  });
}
