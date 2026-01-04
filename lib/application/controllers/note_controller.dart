import '../../domain/entities/note.dart';
import '../usecases/load_notes.dart';
import '../usecases/save_notes.dart';
import '../../shared/utils/id_generator.dart';

class NoteController {
  final LoadNotes loadNotes;
  final SaveNotes saveNotes;

  List<Note> notes = [];
  Note? selectedNote; // 選択中のノート

  NoteController({required this.loadNotes, required this.saveNotes});

  Future<void> init() async {
    notes = await loadNotes.execute();
    if (notes.isEmpty) addNote(); // ノートがない場合は新規作成
  }

  void addNote() {
    final newNote = Note(
      id: IdGenerator.generate(),
      title: '新しいノート',
      content: '',
    );

    notes.add(newNote);

    // 新しく作ったノートを選択
    selectedNote = newNote;

    save();
  }

  void deleteNote(Note note) {
    notes.removeWhere((n) => n.id == note.id);

    // 削除したノートが選択中だった場合、選択を解除
    if (selectedNote?.id == note.id) {
      selectedNote = null;
    }

    save();
  }

  int get totalCharacters => notes.fold(0, (sum, n) => sum + n.content.length);

  Future<void> save() async => await saveNotes.execute(notes);
}
