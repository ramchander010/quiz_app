import 'package:equatable/equatable.dart';
import '../../models/question.dart';

abstract class QuizState extends Equatable {
  const QuizState();
  @override
  List<Object?> get props => [];
}

class QuizInitial extends QuizState {}

class QuizActive extends QuizState {
  final List<Question> questions;
  final int currentQuestionIndex;
  final int score;
  final String? selectedAnswer;
  final bool isAnswerSubmitted;

  const QuizActive({
    required this.questions,
    required this.currentQuestionIndex,
    required this.score,
    required this.selectedAnswer,
    required this.isAnswerSubmitted,
  });
  
  Question get currentQuestion => questions[currentQuestionIndex];

  QuizActive copyWith({
    List<Question>? questions,
    int? currentQuestionIndex,
    int? score,
    String? selectedAnswer,
    bool? isAnswerSubmitted,
  }) {
    return QuizActive(
      questions: questions ?? this.questions,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      score: score ?? this.score,
      selectedAnswer: selectedAnswer ?? this.selectedAnswer,
      isAnswerSubmitted: isAnswerSubmitted ?? this.isAnswerSubmitted,
    );
  }

  @override
  List<Object?> get props => [
    questions, currentQuestionIndex, score, selectedAnswer, isAnswerSubmitted
  ];
}

class QuizCompleted extends QuizState {
  final int score;
  final int totalQuestions;
  const QuizCompleted({required this.score, required this.totalQuestions});
  @override
  List<Object> get props => [score, totalQuestions];
}
