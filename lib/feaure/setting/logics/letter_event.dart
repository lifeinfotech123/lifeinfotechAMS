import 'package:equatable/equatable.dart';

abstract class LetterEvent extends Equatable {
  const LetterEvent();
  @override
  List<Object?> get props => [];
}

class FetchLettersEvent extends LetterEvent {}

class FetchLetterDetailEvent extends LetterEvent {
  final int id;
  const FetchLetterDetailEvent(this.id);

  @override
  List<Object?> get props => [id];
}
