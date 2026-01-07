import 'package:db_exos/pages/Search.dart';
import 'package:db_exos/pages/myNotes.dart';
import 'package:db_exos/pages/notifications.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/Search': (context) => Search(),
        '/Notifications': (context) => Notifications(),
      },
      debugShowCheckedModeBanner: false,
      home: Rechercher(),
    );
  }
}
