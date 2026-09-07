// import '../../models/id_card_model.dart';

import '../data/models/id_card_model.dart';

abstract class IdCardState {}

class IdCardInitial extends IdCardState {}

class IdCardLoading extends IdCardState {}

class IdCardLoaded extends IdCardState {
  final IdCardModel idCard;

  IdCardLoaded({
    required this.idCard,
  });
}

class IdCardError extends IdCardState {
  final String message;

  IdCardError({
    required this.message,
  });
}