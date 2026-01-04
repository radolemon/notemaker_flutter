import 'package:flutter/material.dart';

class AppSettings {
  ThemeMode themeMode;
  Color listBackground;
  Color editorBackground;
  Color fontColor;
  TextAlign textAlign;
  String fontFamily;

  AppSettings({
    required this.themeMode,
    required this.listBackground,
    required this.editorBackground,
    required this.fontColor,
    required this.textAlign,
    required this.fontFamily,
  });

  factory AppSettings.defaultValue() {
    return AppSettings(
      themeMode: ThemeMode.system,
      listBackground: const Color.fromARGB(255, 34, 34, 34),
      editorBackground: const Color.fromARGB(255, 19, 19, 19),
      fontColor: const Color.fromARGB(255, 255, 255, 255),
      textAlign: TextAlign.left,
      fontFamily: 'Arial',
    );
  }
}
