import 'dart:convert';
import 'dart:io';
import '../../domain/entities/note.dart';

class LocalNoteDatasource {
  // JSONファイルをアプリ実行ディレクトリに保存
  final File file = File('notes.json');

  /// ノートを読み込む
  Future<List<Note>> load() async {
    if (!await file.exists()) return [];

    try {
      final content = await file.readAsString();
      final decoded = jsonDecode(content);

      // Map形式 { "notes": [...] }
      if (decoded is Map<String, dynamic>) {
        final List list = decoded['notes'] ?? [];
        return list.map((e) => Note(
          id: e['id'],
          title: e['title'],
          content: e['content'],
        )).toList();
      }

      // List形式（互換）
      if (decoded is List) {
        return decoded.map((e) => Note(
          id: e['id'],
          title: e['title'],
          content: e['content'],
        )).toList();
      }

      return [];
    } catch (e) {
      // ファイル破損やJSONエラーの場合は空リスト
      print('Failed to load notes: $e');
      return [];
    }
  }

  /// ノートを保存する
  Future<void> save(List<Note> notes) async {
    final data = {
      'notes': notes.map((n) => {
        'id': n.id,
        'title': n.title,
        'content': n.content,
      }).toList(),
    };

    final jsonString = jsonEncode(data);

    try {
      await file.writeAsString(jsonString);
    } catch (e) {
      print('Failed to save notes: $e');
    }
  }
}
