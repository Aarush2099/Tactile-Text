import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:tactile_text/home.dart';

StreamController<String> streamController = StreamController<String>();

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primaryColor: Colors.black,
        scaffoldBackgroundColor: Colors.grey[350],
      ),
      home: Home(),
    );
  }
}
