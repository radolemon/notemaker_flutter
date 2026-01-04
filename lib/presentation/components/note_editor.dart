import 'package:flutter/material.dart';
import '../../domain/entities/note.dart';
import '../../domain/entities/app_settings.dart';

class NoteEditor extends StatefulWidget {
  final Note note;
  final VoidCallback onChanged;
  final AppSettings settings;

  const NoteEditor({
    super.key,
    required this.note,
    required this.onChanged,
    required this.settings,
  });

  @override
  State<NoteEditor> createState() => _NoteEditorState();
}

class _NoteEditorState extends State<NoteEditor> {
  late TextEditingController contentController;

  @override
  void initState() {
    super.initState();
    contentController = TextEditingController(text: widget.note.content);

    contentController.addListener(() {
      widget.note.content = contentController.text;
      widget.onChanged();
    });
  }

  @override
  void didUpdateWidget(covariant NoteEditor oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.note.id != widget.note.id) {
      contentController.text = widget.note.content;
    }
  }

  @override
  void dispose() {
    contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.settings.editorBackground, // Editor 背景色を AppSettings から取得
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: contentController,
        maxLines: null,
        expands: true,
        style: TextStyle(
          color: widget.settings.fontColor,
          fontFamily: widget.settings.fontFamily,
          fontSize: 16,
        ),
        textAlign: widget.settings.textAlign, // 左揃えや中央揃えを設定から
        textAlignVertical: TextAlignVertical.top, // 上揃え固定
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: '内容を入力',
        ),
      ),
    );
  }
}
