import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/local_note_datasource.dart';

class NoteRepositoryImpl implements NoteRepository {
  final LocalNoteDatasource datasource;

  NoteRepositoryImpl(this.datasource);

  @override
  Future<List<Note>> loadNotes() => datasource.load();

  @override
  Future<void> saveNotes(List<Note> notes) => datasource.save(notes);
}
