import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/roshi_app.dart';
import 'core/data/local/app_database.dart';
import 'core/data/local/database_initializer.dart';
import 'core/data/providers/app_database_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database = AppDatabase();
  final initializer = LocalDatabaseInitializer(database);
  await initializer.initialize();

  runApp(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(database),
      ],
      child: const RoshiApp(),
    ),
  );
}
