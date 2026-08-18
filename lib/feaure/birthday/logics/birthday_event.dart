import 'package:equatable/equatable.dart';

abstract class BirthdayEvent extends Equatable {
  const BirthdayEvent();

  @override
  List<Object> get props => [];
}

class FetchBirthdaysEvent extends BirthdayEvent {}
