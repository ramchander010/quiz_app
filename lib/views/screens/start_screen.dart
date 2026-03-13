import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../viewmodels/quiz_bloc/quiz_bloc.dart';
import '../../viewmodels/quiz_bloc/quiz_event.dart';
import '../widgets/exit_dialog.dart';
import '../widgets/gradient_background.dart';
import '../widgets/neon_box.dart';
import 'question_screen.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  void _showCategorySelection(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Color(0xFF1E1E2C),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Select Topic',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 20),
              _buildCategoryOption(context, 'Flutter', const Color(0xFF00EDFF)),
              const SizedBox(height: 10),
              _buildCategoryOption(context, 'iOS', const Color(0xFFFF0055)),
              const SizedBox(height: 10),
              _buildCategoryOption(context, 'Android', const Color(0xFF00FF66)),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCategoryOption(
    BuildContext context,
    String category,
    Color glowColor,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        context.read<QuizBloc>().add(StartQuizEvent(category));
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const QuestionScreen()),
        );
      },
      child: NeonBox(
        glowColor: glowColor,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        child: Center(
          child: Text(
            category,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldExit = await ExitDialog.show(context);
        if (shouldExit) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        body: GradientBackground(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              const Spacer(),
              const NeonBox(
                glowColor: Color(0xFF00EDFF),
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 25),
                borderRadius: 40,
                child: Text(
                  'QUIZ',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 4,
                  ),
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => _showCategorySelection(context),
                child: const NeonBox(
                  glowColor: Color(0xFFA500FF),
                  padding: EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                  child: Text(
                    'START',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    ),
  );
  }
}
