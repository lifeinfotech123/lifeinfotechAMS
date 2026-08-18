import '../data/models/awards_model.dart';

abstract class AwardsState {}

class AwardsInitial extends AwardsState {}

class AwardsLoading extends AwardsState {}

class AwardsLoaded extends AwardsState {
  final List<AwardItem> awards;
  final bool hasReachedMax;
  AwardsLoaded({required this.awards, required this.hasReachedMax});
}

class AwardsError extends AwardsState {
  final String message;
  AwardsError(this.message);
}
