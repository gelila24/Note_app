import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:note_app/ervices/note_services.dart';
import 'package:note_app/models/notes_modal.dart';

class NoteController extends GetxController {
  final NoteServices _noteServices = NoteServices();

  var notes = <Note>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    getNotes();
    super.onInit();
  }

  void getNotes() async {
    try {
      isLoading.value = true;
      final notes = await _noteServices.getNotes();
      debugPrint('Fetched notes: $notes');
      this.notes.value = notes;
    } catch (e) {
      debugPrint('Error fetching notes: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void createNote(String title, String text) async {
    try {
      debugPrint('Creating note with title: $title and text: $text');
      await _noteServices.createNote(title, text);

      getNotes(); // Refresh the notes list after creating a new note
    } catch (e) {
      // Handle error
    }
  }

  void deleteNote(int id) async {
    try {
      await _noteServices.deleteNote(id);
      getNotes(); // Refresh the notes list after deleting a note
    } catch (e) {
      // Handle error
    }
  }
}
