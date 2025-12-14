import 'package:flutter/material.dart';
import '../data/notes_database.dart';
import '../models/note.dart';

class NotesProvider with ChangeNotifier {
  List<Note> _notes = [];

  List<Note> get notes => _notes;

  Future<void> loadNotes() async {
    _notes = await NotesDatabase.instance.readAllNotes();
    notifyListeners();
  }

  Future<void> addNote(String text) async {
    if (text.trim().isEmpty) return;
    final note = Note(
      text: text,
      createdAt: DateTime.now().toIso8601String(),
    );
    await NotesDatabase.instance.create(note);
    await loadNotes();
  }
}