abstract class IdCardEvent {}

class FetchIdCard extends IdCardEvent {
  final String? token;

  FetchIdCard({
    this.token,
  });
}