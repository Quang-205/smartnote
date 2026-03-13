import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';

class StorageService {
  static const String _notesKey = 'notes';
  late SharedPreferences _prefs;

  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Get all notes
  Future<List<Note>> getNotes() async {
    final jsonString = _prefs.getString(_notesKey);
    if (jsonString == null || jsonString.isEmpty) {
      return [];
    }
    try {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((item) => Note.fromJson(item as Map<String, dynamic>)).toList();
    } catch (e) {
      return [];
    }
  }

  // Save notes
  Future<void> saveNotes(List<Note> notes) async {
    final jsonList = notes.map((note) => note.toJson()).toList();
    await _prefs.setString(_notesKey, jsonEncode(jsonList));
  }

  // Add a new note
  Future<void> addNote(Note note) async {
    final notes = await getNotes();
    notes.add(note);
    await saveNotes(notes);
  }

  // Update a note
  Future<void> updateNote(Note note) async {
    final notes = await getNotes();
    final index = notes.indexWhere((n) => n.id == note.id);
    if (index != -1) {
      notes[index] = note;
      await saveNotes(notes);
    }
  }

  // Delete a note
  Future<void> deleteNote(String noteId) async {
    final notes = await getNotes();
    notes.removeWhere((n) => n.id == noteId);
    await saveNotes(notes);
  }

  // Get a single note by id
  Future<Note?> getNote(String noteId) async {
    final notes = await getNotes();
    try {
      return notes.firstWhere((n) => n.id == noteId);
    } catch (e) {
      return null;
    }
  }
}
