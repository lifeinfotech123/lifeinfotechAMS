///  Amrita Kumari

import '../data/models/social_media_model.dart';
// import '../models/social_media_model.dart';

abstract class SocialMediaState {}

class SocialMediaInitial extends SocialMediaState {}

class SocialMediaLoading extends SocialMediaState {}

class SocialMediaSuccess extends SocialMediaState {
  final SocialMediaResponse response;

  SocialMediaSuccess({
    required this.response,
  });
}

class SocialMediaFailure extends SocialMediaState {
  final String message;

  SocialMediaFailure(this.message);
}