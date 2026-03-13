import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../viewmodels/quiz_bloc/quiz_bloc.dart';
import '../../viewmodels/quiz_bloc/quiz_event.dart';
import '../../viewmodels/quiz_bloc/quiz_state.dart';
import '../widgets/gradient_background.dart';
import '../widgets/neon_box.dart';
import 'result_screen.dart';
import 'start_screen.dart';

class QuestionScreen extends StatelessWidget {
  const QuestionScreen({super.key});

  Future<bool> _showExitDialog(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) {
            return AlertDialog(
              backgroundColor: const Color(0xFF1E1D2F),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: Color(0xFF00EDFF), width: 2),
              ),
              title: const Text(
                'Exit Quiz?',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: const Text(
                'Are you sure you want to exit? Your progress will be lost.',
                style: TextStyle(color: Colors.white70),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text(
                    'No',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop(true);
                  },
                  child: const Text(
                    'Yes',
                    style: TextStyle(
                      color: Color(0xFFFF0055),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            );
          },
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldExit = await _showExitDialog(context);
        if (shouldExit && context.mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => const StartScreen(),
            ),
          );
        }
      },
      child: Scaffold(
        body: GradientBackground(
          child: BlocConsumer<QuizBloc, QuizState>(
            listener: (context, state) {
              if (state is QuizCompleted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const ResultScreen()),
                );
              }
            },
            builder: (context, state) {
              if (state is QuizActive) {
                final question = state.currentQuestion;

                return SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        NeonBox(
                          glowColor: const Color(0xFFA500FF),
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            question.text,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const Spacer(),

                        ...question.options.map((option) {
                          bool isSelected = state.selectedAnswer == option;
                          bool isCorrect = option == question.correctOption;

                          Color glowColor = const Color(0xFF00EDFF);
                          IconData? trailingIcon;

                          if (state.isAnswerSubmitted) {
                            if (isCorrect) {
                              glowColor = const Color(0xFF00FF00);
                              trailingIcon = Icons.check;
                            } else if (isSelected) {
                              glowColor = const Color(0xFFFF0000);
                              trailingIcon = Icons.close;
                            } else {
                              glowColor = Colors.transparent;
                            }
                          } else if (isSelected) {
                            glowColor = const Color(0xFFA500FF);
                          }
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: GestureDetector(
                              onTap: () {
                                if (!state.isAnswerSubmitted) {
                                  context.read<QuizBloc>().add(
                                    AnswerQuestionEvent(option),
                                  );
                                }
                              },
                              child: NeonBox(
                                glowColor: glowColor == Colors.transparent
                                    ? const Color(0xFF00EDFF)
                                    : glowColor,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 16,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 32,
                                      height: 32,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 1,
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        String.fromCharCode(
                                          97 + question.options.indexOf(option),
                                        ),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Text(
                                        option,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ),
                                    if (trailingIcon != null)
                                      Icon(
                                        trailingIcon,
                                        color: glowColor,
                                        size: 24,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                        const Spacer(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildCircularButton(
                              Icons.menu,
                              const Color(0xFF00EDFF),
                              () {},
                            ),
                            _buildCircularButton(
                              Icons.arrow_forward,
                              state.isAnswerSubmitted
                                  ? const Color(0xFF00EDFF)
                                  : Colors.grey.withValues(alpha: 0.5),
                              () {
                                if (state.isAnswerSubmitted) {
                                  context.read<QuizBloc>().add(
                                    NextQuestionEvent(),
                                  );
                                }
                              },
                            ),
                            _buildCircularButton(
                              Icons.close,
                              const Color(0xFF00EDFF),
                              () async {
                                final shouldExit = await _showExitDialog(context);
                                if (shouldExit && context.mounted) {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const StartScreen(),
                                    ),
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                );
              }
              return const Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ),
    );
  }

  Widget _buildCircularButton(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color, width: 2),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.4),
              blurRadius: 10,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }
}
