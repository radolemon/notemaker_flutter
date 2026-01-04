import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import '../../domain/entities/app_settings.dart';

class LocalSettingsDatasource {
  final File file = File('settings.json');

  Future<AppSettings> load() async {
    if (!await file.exists()) return AppSettings.defaultValue();
    final json = jsonDecode(await file.readAsString());
    return AppSettings(
      themeMode: ThemeMode.values[json['theme']],
      listBackground: Color(json['listBg']),
      editorBackground: Color(json['editorBg']),
      fontColor: Color(json['fontColor']),
      textAlign: TextAlign.values[json['align']],
      fontFamily: json['fontFamily'] ?? 'Arial',
    );
  }

  Future<void> save(AppSettings settings) async {
    await file.writeAsString(jsonEncode({
      'theme': settings.themeMode.index,
      'listBg': settings.listBackground.value,
      'editorBg': settings.editorBackground.value,
      'fontColor': settings.fontColor.value,
      'align': settings.textAlign.index,
      'fontFamily': settings.fontFamily,
    }));
  }
}
