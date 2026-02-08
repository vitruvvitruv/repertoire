import 'package:flutter/material.dart';
import 'package:repertoire/data/repositories/editions_repo.dart';
import 'package:repertoire/data/repositories/works_repo.dart';

import 'data/database.dart';
import 'data/repositories/composers_repo.dart';
import 'services/settings_service.dart';
import 'theme/app_colors.dart';
import 'ui/globalWidgets/main_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final database = AppDatabase();
  final composerRepo = ComposerRepository(database);
  final editionRepo = EditionRepository(database);
  final workRepo = WorkRepository(database);
  final settingsService = SettingsService();

  runApp(
    MyApp(
      composerRepo: composerRepo,
      editionRepo: editionRepo,
      workRepo: workRepo,
      settingsService: settingsService,
    ),
  );
}

class MyApp extends StatelessWidget {
  final ComposerRepository composerRepo;
  final EditionRepository editionRepo;
  final WorkRepository workRepo;
  final SettingsService settingsService;

  const MyApp({
    super.key,
    required this.composerRepo,
    required this.editionRepo,
    required this.workRepo,
    required this.settingsService,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Repertoire',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.appBarBackground,
          foregroundColor: AppColors.appBarForeground,
          iconTheme: IconThemeData(color: AppColors.appBarForeground),
          titleTextStyle: TextStyle(
            color: AppColors.appBarForeground,
            fontSize: 20,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: MainShell(
        composerRepo: composerRepo,
        editionRepo: editionRepo,
        workRepo: workRepo,
      ),
    );
  }
}
