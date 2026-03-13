import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../viewmodels/quiz_bloc/quiz_bloc.dart';
import '../../viewmodels/quiz_bloc/quiz_event.dart';
import '../../viewmodels/quiz_bloc/quiz_state.dart';
import '../widgets/exit_dialog.dart';
import '../widgets/gradient_background.dart';
import '../widgets/neon_box.dart';
import 'start_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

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
          child: BlocBuilder<QuizBloc, QuizState>(
            builder: (context, state) {
              if (state is QuizCompleted) {
                // passing mark is 50%
                final bool isWin = state.score >= (state.totalQuestions / 2);

                final String mainText = isWin ? "CONGRATS!" : "OH NO!";
                final String subText = isWin ? "YOU WIN!" : "YOU LOST";

                return SafeArea(
                  child: Center(
                    child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Spacer(),

                      Text(
                        mainText,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 2,
                        ),
                      ),

                      const SizedBox(height: 40),

                      NeonBox(
                        glowColor: const Color(0xFFA500FF),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 60,
                          vertical: 30,
                        ),
                        borderRadius: 40,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                SizedBox(
                                  width: 120,
                                  height: 120,
                                  child: CircularProgressIndicator(
                                    value: state.totalQuestions > 0
                                        ? state.score / state.totalQuestions
                                        : 0,
                                    strokeWidth: 12,
                                    backgroundColor: Colors.white24,
                                    color: const Color(0xFF00EDFF),
                                    strokeCap: StrokeCap.round,
                                  ),
                                ),
                                Text(
                                  "${state.score} / ${state.totalQuestions}",
                                  textDirection: TextDirection.ltr,
                                  style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Text(
                              subText,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white70,
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Spacer(),

                      GestureDetector(
                        onTap: () {
                          context.read<QuizBloc>().add(RestartQuizEvent());
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const StartScreen(),
                            ),
                          );
                        },
                        child: NeonBox(
                          glowColor: const Color(0xFF00EDFF),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 15,
                          ),
                          child: Text(
                            isWin ? 'PLAY AGAIN' : 'TRY AGAIN',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 50),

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
                            const Color(0xFF00EDFF),
                            () {},
                          ),
                          _buildCircularButton(
                            Icons.close,
                            const Color(0xFF00EDFF),
                            () {
                              context.read<QuizBloc>().add(RestartQuizEvent());
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const StartScreen(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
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
