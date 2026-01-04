import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';

class SaveNotes {
  final NoteRepository repository;
  SaveNotes(this.repository);

  Future<void> execute(List<Note> notes) {
    return repository.saveNotes(notes);
  }
}
