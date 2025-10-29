import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:pokecard_dex/pokemon_cards/domain/repositories/pokemon_card_repository.dart';

import 'package:pokecard_dex/pokemon_cards/domain/repositories/exceptions.dart';

part 'card_detail_event.dart';
part 'card_detail_state.dart';

class CardDetailBloc extends Bloc<CardDetailEvent, CardDetailState> {
  CardDetailBloc({required PokemonCardRepository pokemonCardRepository})
      : _pokemonCardRepository = pokemonCardRepository,
        super(const CardDetailState()) {
    on<CardDetailFetched>(_onCardDetailFetched);
  }

  final PokemonCardRepository _pokemonCardRepository;

  Future<void> _onCardDetailFetched(
    CardDetailFetched event,
    Emitter<CardDetailState> emit,
  ) async {
    try {
      final card = await _pokemonCardRepository.getCardById(event.id);
      emit(state.copyWith(status: CardDetailStatus.success, card: card));
    } on CardNotFoundException {
      emit(state.copyWith(status: CardDetailStatus.success, card: null));
    } catch (e) {
      print(e);
      emit(state.copyWith(status: CardDetailStatus.failure));
    }
  }
}
