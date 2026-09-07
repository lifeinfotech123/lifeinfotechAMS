abstract class BannerEvent {}

class FetchBannersEvent extends BannerEvent {
  final String? token;

  FetchBannersEvent({
    this.token,
  });
}