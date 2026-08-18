import 'package:equatable/equatable.dart';

abstract class OfficeTimingEvent extends Equatable {
  const OfficeTimingEvent();

  @override
  List<Object?> get props => [];
}

class FetchCurrentTimingEvent extends OfficeTimingEvent {}

class FetchMonthWiseTimingEvent extends OfficeTimingEvent {
  final String month;
  final int year;

  const FetchMonthWiseTimingEvent(this.month, this.year);

  @override
  List<Object?> get props => [month, year];
}
