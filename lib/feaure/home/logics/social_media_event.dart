abstract class SocialMediaEvent {}

class GetSocialMediaEvent extends SocialMediaEvent {
  final int page;

  GetSocialMediaEvent({
    this.page = 1,
  });
}///  Amrita Kumari

