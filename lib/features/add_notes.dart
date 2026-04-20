import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:note_app/features/note_controller.dart';

class AddNotes {
  @override
  final titleController = TextEditingController();
  final textController = TextEditingController();

  final NoteController controller = Get.find<NoteController>();
  void addNote() {
    final title = titleController.text;
    final text = textController.text;
    controller.createNote(title, text);
    titleController.clear();
    textController.clear();
  }

  Widget build(BuildContext context) {
    return AlertDialog(
      actions: [
        Row(
          children: [
            TextButton(onPressed: addNote, child: Text('Save')),
            Spacer(),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Close'),
            ),
          ],
        ),
      ],
      content: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Column(
          children: [
            baseTextField(controller: titleController, labelText: 'Title'),
            SizedBox(height: 20),
            baseTextField(controller: textController, labelText: 'Text Note'),
            SizedBox(height: 20),
            ElevatedButton(onPressed: addNote, child: Text('Add Note')),
          ],
        ),
      ),
    );
  }

  Widget baseTextField({
    required TextEditingController controller,
    required String labelText,
    Key? key,
  }) {
    return TextField(
      key: key,
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder(),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue, width: 2.0),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        suffixIcon: IconButton(
          icon: Icon(Icons.clear),
          onPressed: () => controller.clear(),
        ),
      ),
      onChanged: (value) => controller.text = value,
      onSubmitted: (value) => controller.text = value,
      textInputAction: TextInputAction.done,
      autofocus: true,
    );
  }
}
