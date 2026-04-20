import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:note_app/models/notes_modal.dart';

class NoteServices {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'http://5.161.54.17:1949/'));

  Future<List<Note>> getNotes() async {
    try {
      debugPrint('Fetching notes from API...');
      final response = await _dio.get('/notes');
      return (response.data as List)
          .map((note) => Note.fromJson(note))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> createNote(String title, String text) async {
    try {
      final response = await _dio.post(
        '/notes',
        data: {'title': title, 'text': text},
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> deleteNote(int id) async {
    try {
      final response = await _dio.delete('/notes/$id');
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
