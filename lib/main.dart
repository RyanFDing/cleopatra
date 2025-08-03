import 'package:cleopatra/screens/quiz_screen.dart';
import 'package:flutter/material.dart';
import 'package:cleopatra/screens/welcome_screen.dart';
import 'package:cleopatra/screens/lesson_screen.dart';
import 'package:cleopatra/screens/roleplay_screen.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:cleopatra/screens/flashcards_screen.dart';

Future<void> main() async {
  // Load the .env file
  await dotenv.load(fileName: ".env");
  runApp(CleopatraApp());

}


class CleopatraApp extends StatelessWidget {
  const CleopatraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cleopatra',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: WelcomeScreen(),
      routes: {
        '/welcome': (context) => WelcomeScreen(),
        '/quiz': (context) => QuizScreen(),
        '/lesson': (context) => LessonScreen(),
        '/roleplay': (context) => RoleplayScreen(),
        '/flashcards': (context) => FlashcardsScreen(), // Reusing LessonScreen for flashcards
      },
    );
  }
}