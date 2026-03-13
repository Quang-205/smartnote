import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/note.dart';
import '../services/storage_service.dart';

class EditScreen extends StatefulWidget {
  final StorageService storageService;
  final Note? note;

  const EditScreen({
    super.key,
    required this.storageService,
    this.note,
  });

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  late TextEditingController titleController;
  late TextEditingController contentController;
  bool isDirty = false;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.note?.title ?? '');
    contentController = TextEditingController(text: widget.note?.content ?? '');

    titleController.addListener(() => setState(() => isDirty = true));
    contentController.addListener(() => setState(() => isDirty = true));
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  Future<void> _autoSave() async {
    if (titleController.text.isEmpty && contentController.text.isEmpty) {
      return;
    }

    final now = DateTime.now();
    final note = widget.note == null
        ? Note(
            id: const Uuid().v4(),
            title: titleController.text.isEmpty
                ? 'Ghi chú không tiêu đề'
                : titleController.text,
            content: contentController.text,
            createdAt: now,
            updatedAt: now,
          )
        : widget.note!.copyWith(
            title: titleController.text.isEmpty
                ? 'Ghi chú không tiêu đề'
                : titleController.text,
            content: contentController.text,
            updatedAt: now,
          );

    if (widget.note == null) {
      await widget.storageService.addNote(note);
    } else {
      await widget.storageService.updateNote(note);
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (isDirty) {
          await _autoSave();
        }
        Navigator.pop(context, true);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue.shade700,
          foregroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () async {
              if (isDirty) {
                await _autoSave();
              }
              Navigator.pop(context, true);
            },
          ),
          title: Text(widget.note == null ? 'Ghi chú mới' : 'Chỉnh sửa ghi chú'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Title Input
              TextField(
                controller: titleController,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                decoration: const InputDecoration(
                  hintText: 'Tiêu đề',
                  border: InputBorder.none,
                  hintStyle: TextStyle(
                    color: Colors.grey,
                    fontSize: 22,
                  ),
                ),
                maxLines: 1,
              ),
              const SizedBox(height: 12),
              // Content Input
              Expanded(
                child: TextField(
                  controller: contentController,
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                  decoration: const InputDecoration(
                    hintText: 'Nội dung ghi chú...',
                    border: InputBorder.none,
                    hintStyle: TextStyle(color: Colors.grey),
                  ),
                  maxLines: null,
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
