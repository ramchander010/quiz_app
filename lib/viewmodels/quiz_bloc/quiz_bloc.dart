import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/quiz_repository.dart';
import 'quiz_event.dart';
import 'quiz_state.dart';

class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final QuizRepository _repository;

  QuizBloc() : _repository = QuizRepository(), super(QuizInitial()) {
    on<StartQuizEvent>(_onStartQuiz);
    on<AnswerQuestionEvent>(_onAnswerQuestion);
    on<NextQuestionEvent>(_onNextQuestion);
    on<RestartQuizEvent>(_onRestartQuiz);
  }

  void _onStartQuiz(StartQuizEvent event, Emitter<QuizState> emit) {
    final questions = _repository.getQuestions(event.category);
    emit(QuizActive(
      questions: questions,
      currentQuestionIndex: 0,
      score: 0,
      selectedAnswer: null,
      isAnswerSubmitted: false,
    ));
  }

  void _onAnswerQuestion(AnswerQuestionEvent event, Emitter<QuizState> emit) {
    if (state is QuizActive) {
      final currentState = state as QuizActive;
      if (currentState.isAnswerSubmitted) return;

      int newScore = currentState.score;
      if (event.selectedOption == currentState.currentQuestion.correctOption) {
        newScore += 1;
      }
      
      emit(currentState.copyWith(
        selectedAnswer: event.selectedOption,
        isAnswerSubmitted: true,
        score: newScore,
      ));
    }
  }

  void _onNextQuestion(NextQuestionEvent event, Emitter<QuizState> emit) {
    if (state is QuizActive) {
      final currentState = state as QuizActive;
      
      if (currentState.currentQuestionIndex + 1 < currentState.questions.length) {
        emit(currentState.copyWith(
          currentQuestionIndex: currentState.currentQuestionIndex + 1,
          selectedAnswer: null,
          isAnswerSubmitted: false,
        ));
      } else {
        emit(QuizCompleted(
          score: currentState.score,
          totalQuestions: currentState.questions.length,
        ));
      }
    }
  }

  void _onRestartQuiz(RestartQuizEvent event, Emitter<QuizState> emit) {
     emit(QuizInitial());
  }
}
