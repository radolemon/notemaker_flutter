import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';

class SaveNotes {
  final NoteRepository repository;

  SaveNotes(this.repository);

  /// ノートのリストを保存する
  Future<void> execute(List<Note> notes) async {
    await repository.saveNotes(notes);
  }
}
