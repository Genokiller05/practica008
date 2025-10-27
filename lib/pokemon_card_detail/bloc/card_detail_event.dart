part of 'card_detail_bloc.dart';

sealed class CardDetailEvent extends Equatable {
  const CardDetailEvent();

  @override
  List<Object> get props => [];
}

final class CardDetailFetched extends CardDetailEvent {
  const CardDetailFetched(this.id);
  final String id;
}
