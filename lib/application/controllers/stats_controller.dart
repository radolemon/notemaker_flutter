import 'note_controller.dart';

class StatsController {
  final NoteController noteController;
  final DateTime startTime = DateTime.now();

  StatsController(this.noteController);

  int get totalCharacters => noteController.totalCharacters;

  Duration get runningTime =>
      DateTime.now().difference(startTime);
}
