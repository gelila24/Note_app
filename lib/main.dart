import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:note_app/bindings/note_bindings.dart';
import 'package:note_app/features/note_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Note App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      getPages: [GetPage(name: '/', page: () => NotePage())],
      initialBinding: NoteBindings(),
    );
  }
}
