import 'package:flutter/material.dart';
import '../../domain/entities/note.dart';
import '../../domain/entities/app_settings.dart';

class NoteList extends StatelessWidget {
  final List<Note> notes;
  final Note? selectedNote;
  final Function(Note) onSelect;
  final VoidCallback onAdd;
  final Function(Note) onDelete;
  final Function(Note, String) onRename;
  final AppSettings settings; // AppSettingsを受け取る

  const NoteList({
    super.key,
    required this.notes,
    required this.onSelect,
    required this.onAdd,
    required this.onDelete,
    required this.onRename,
    required this.settings,
    this.selectedNote,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: settings.listBackground, // 設定から取得
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return Material(
                  color: selectedNote?.id == note.id
                      ? settings.editorBackground.withOpacity(0.5) // 選択時は少し明るく
                      : Colors.transparent,
                  child: InkWell(
                    onTap: () => onSelect(note),
                    onLongPress: () => _showContextMenu(context, note),
                    onSecondaryTapDown: (details) =>
                        _showContextMenuAtPosition(context, note, details.globalPosition),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Text(
                        note.title,
                        style: TextStyle(
                          color: settings.fontColor,
                          fontFamily: settings.fontFamily,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: onAdd,
            child: const Text('ノート追加'),
          ),
        ],
      ),
    );
  }

  void _showContextMenu(BuildContext context, Note note) {
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final Offset position = renderBox.localToGlobal(Offset.zero);
    _showContextMenuAtPosition(context, note, position);
  }

  void _showContextMenuAtPosition(BuildContext context, Note note, Offset position) {
    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
          position.dx, position.dy, position.dx, position.dy),
      items: [
        PopupMenuItem(
          child: const Text('名前を変更'),
          onTap: () async {
            await Future.delayed(const Duration());
            _showRenameDialog(context, note);
          },
        ),
        PopupMenuItem(
          child: const Text('削除'),
          onTap: () async {
            await Future.delayed(const Duration());
            onDelete(note);
          },
        ),
      ],
    );
  }

  void _showRenameDialog(BuildContext context, Note note) {
    final controller = TextEditingController(text: note.title);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ノート名を変更'),
        content: TextField(
          controller: controller,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('キャンセル'),
          ),
          TextButton(
            onPressed: () {
              onRename(note, controller.text);
              Navigator.of(context).pop();
            },
            child: const Text('変更'),
          ),
        ],
      ),
    );
  }
}
