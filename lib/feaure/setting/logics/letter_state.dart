import 'package:equatable/equatable.dart';
import '../data/models/letter_model.dart';

abstract class LetterState extends Equatable {
  const LetterState();
  @override
  List<Object?> get props => [];
}

class LetterInitial extends LetterState {}

class LetterLoading extends LetterState {}

class LettersLoaded extends LetterState {
  final List<LetterModel> letters;
  const LettersLoaded(this.letters);

  @override
  List<Object?> get props => [letters];
}

class LetterDetailLoaded extends LetterState {
  final LetterModel letter;
  const LetterDetailLoaded(this.letter);

  @override
  List<Object?> get props => [letter];
}

class LetterError extends LetterState {
  final String message;
  const LetterError(this.message);

  @override
  List<Object?> get props => [message];
}
