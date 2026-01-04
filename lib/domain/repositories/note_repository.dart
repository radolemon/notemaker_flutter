import '../entities/note.dart';

abstract class NoteRepository {
  Future<List<Note>> loadNotes();
  Future<void> saveNotes(List<Note> notes);
}
