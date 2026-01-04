import 'package:flutter/material.dart';
import 'presentation/pages/note_page.dart';
import 'application/controllers/note_controller.dart';
import 'application/controllers/settings_controller.dart';
import 'application/controllers/stats_controller.dart';
import 'application/usecases/load_notes.dart';
import 'application/usecases/save_notes.dart';
import 'infrastructure/datasources/local_note_datasource.dart';
import 'infrastructure/datasources/local_settings_datasource.dart';
import 'infrastructure/repositories/note_repository_impl.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final noteDatasource = LocalNoteDatasource();
    final noteRepository = NoteRepositoryImpl(noteDatasource);
    final noteController = NoteController(
      loadNotes: LoadNotes(noteRepository),
      saveNotes: SaveNotes(noteRepository),
    );
    final settingsController = SettingsController(LocalSettingsDatasource());
    final statsController = StatsController(noteController);

    return AnimatedBuilder(
      animation: settingsController,
      builder: (context, _) {
        return MaterialApp(
          title: 'Note Desktop App',
          themeMode: settingsController.settings.themeMode,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          home: NotePage(
            controller: noteController,
            settingsController: settingsController,
            statsController: statsController,
          ),
        );
      },
    );
  }
}
