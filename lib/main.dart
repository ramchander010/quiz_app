import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme.dart';
import 'viewmodels/quiz_bloc/quiz_bloc.dart';
import 'views/screens/start_screen.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => QuizBloc(),
      child: MaterialApp(
        title: 'Neon Quiz',
        theme: AppTheme.neonTheme,
        debugShowCheckedModeBanner: false,
        home: const StartScreen(),
      ),
    );
  }
}
