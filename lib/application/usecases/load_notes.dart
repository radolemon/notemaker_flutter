import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';

class LoadNotes {
  final NoteRepository repository;
  LoadNotes(this.repository);

  Future<List<Note>> execute() {
    return repository.loadNotes();
  }
}
