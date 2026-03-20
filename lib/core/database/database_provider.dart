import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_database.dart';

// Provider global de la base de datos
final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(() => database.close());
  return database;
});
