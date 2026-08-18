import 'package:equatable/equatable.dart';
import '../data/models/birthday_model.dart';

abstract class BirthdayState extends Equatable {
  const BirthdayState();

  @override
  List<Object> get props => [];
}

class BirthdayInitial extends BirthdayState {}

class BirthdayLoading extends BirthdayState {}

class BirthdayLoaded extends BirthdayState {
  final BirthdayResponse birthdayResponse;

  const BirthdayLoaded(this.birthdayResponse);

  @override
  List<Object> get props => [birthdayResponse];
}

class BirthdayError extends BirthdayState {
  final String error;

  const BirthdayError(this.error);

  @override
  List<Object> get props => [error];
}
