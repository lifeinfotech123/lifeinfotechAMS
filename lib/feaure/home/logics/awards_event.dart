abstract class AwardsEvent {}

class FetchAwardsEvent extends AwardsEvent {
  final int page;
  FetchAwardsEvent({this.page = 1});
}
