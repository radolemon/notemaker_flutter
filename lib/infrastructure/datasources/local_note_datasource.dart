import 'dart:convert';
import 'dart:io';
import '../../domain/entities/note.dart';

class LocalNoteDatasource {
  final File file = File('notes.json');

  Future<List<Note>> load() async {
    if (!await file.exists()) return [];
    final List data = jsonDecode(await file.readAsString());
    return data.map((e) => Note(
      id: e['id'],
      title: e['title'],
      content: e['content'],
    )).toList();
  }

  Future<void> save(List<Note> notes) async {
    await file.writeAsString(jsonEncode(
      notes.map((n) => {
        'id': n.id,
        'title': n.title,
        'content': n.content,
      }).toList(),
    ));
  }
}
