import 'package:flutter/material.dart';
import '../../application/controllers/note_controller.dart';
import '../../application/controllers/settings_controller.dart';
import '../../application/controllers/stats_controller.dart';
import '../components/note_list.dart';
import '../components/note_editor.dart';
import '../components/more_menu.dart';
import '../../domain/entities/note.dart';

class NotePage extends StatefulWidget {
  final NoteController controller;
  final SettingsController settingsController;
  final StatsController statsController;

  const NotePage({
    super.key,
    required this.controller,
    required this.settingsController,
    required this.statsController,
  });

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  Note? selectedNote;

  @override
  void initState() {
    super.initState();
    widget.controller.init().then((_) {
      setState(() {
        if (widget.controller.notes.isNotEmpty) {
          selectedNote = widget.controller.notes.first;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // 左リスト
          Expanded(
            flex: 1,
            child: NoteList(
              notes: widget.controller.notes,
              selectedNote: selectedNote,
              onSelect: (note) => setState(() => selectedNote = note),
              onAdd: () => setState(() => widget.controller.addNote()),
              onDelete: (note) {
                setState(() {
                  widget.controller.deleteNote(note);
                  if (selectedNote?.id == note.id) selectedNote = null;
                });
              },
              onRename: (note, newTitle) {
                setState(() {
                  note.title = newTitle;
                  widget.controller.save();
                });
              },
              settings: widget.settingsController.settings,
            ),
          ),

          // 右エディタ
          Expanded(
            flex: 3,
            child: selectedNote != null
                ? NoteEditor(
                    note: selectedNote!,
                    onChanged: () => setState(() {
                      widget.controller.save();
                    }),
                    settings: widget.settingsController.settings,
                  )
                : const Center(child: Text("ノートを選択してください")),
          ),
        ],
      ),

      // 右下の「…」メニュー
      floatingActionButton: Align(
        alignment: Alignment.bottomRight,
        child: MoreMenu(
          settingsController: widget.settingsController,
          statsController: widget.statsController,
        ),
      ),
    );
  }
}
