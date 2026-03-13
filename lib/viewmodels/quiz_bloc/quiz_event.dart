import 'package:equatable/equatable.dart';

abstract class QuizEvent extends Equatable {
  const QuizEvent();
  @override
  List<Object> get props => [];
}

class StartQuizEvent extends QuizEvent {
  final String category;
  const StartQuizEvent(this.category);
  
  @override
  List<Object> get props => [category];
}

class AnswerQuestionEvent extends QuizEvent {
  final String selectedOption;
  const AnswerQuestionEvent(this.selectedOption);
  @override
  List<Object> get props => [selectedOption];
}

class NextQuestionEvent extends QuizEvent {}

class RestartQuizEvent extends QuizEvent {}
