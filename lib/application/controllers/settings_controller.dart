import 'package:flutter/material.dart';
import '../../domain/entities/app_settings.dart';
import '../../infrastructure/datasources/local_settings_datasource.dart';

class SettingsController extends ChangeNotifier {
  AppSettings settings = AppSettings.defaultValue();
  final LocalSettingsDatasource datasource;

  SettingsController(this.datasource) {
    load();
  }

  Future<void> load() async {
    settings = await datasource.load();
    notifyListeners();
  }

  Future<void> update(AppSettings newSettings) async {
    settings = newSettings;
    await datasource.save(settings);
    notifyListeners();
  }
}
