import 'package:equatable/equatable.dart';
import '../data/models/office_timing_model.dart';

abstract class OfficeTimingState extends Equatable {
  const OfficeTimingState();
  
  @override
  List<Object?> get props => [];
}

class OfficeTimingInitial extends OfficeTimingState {}

class OfficeTimingLoading extends OfficeTimingState {}

class OfficeTimingLoaded extends OfficeTimingState {
  final OfficeTimingModel timing;
  
  const OfficeTimingLoaded(this.timing);

  @override
  List<Object?> get props => [timing];
}

class OfficeTimingError extends OfficeTimingState {
  final String message;

  const OfficeTimingError(this.message);

  @override
  List<Object?> get props => [message];
}
