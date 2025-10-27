import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:pokecard_dex/pokemon_cards/domain/repositories/pokemon_card_repository.dart';
import 'package:stream_transform/stream_transform.dart';

part 'pokemon_card_event.dart';
part 'pokemon_card_state.dart';

const _throttleDuration = Duration(milliseconds: 100);
const _debounceDuration = Duration(milliseconds: 300);

EventTransformer<E> throttleDroppable<E>(Duration duration) {
  return (events, mapper) {
    return droppable<E>().call(events.throttle(duration), mapper);
  };
}

EventTransformer<E> debounceRestartable<E>(Duration duration) {
  return (events, mapper) {
    return restartable<E>().call(events.debounce(duration), mapper);
  };
}

class PokemonCardBloc extends Bloc<PokemonCardEvent, PokemonCardState> {
  PokemonCardBloc({required PokemonCardRepository pokemonCardRepository})
    : _pokemonCardRepository = pokemonCardRepository,
      super(const PokemonCardState()) {
    on<CardsFetched>(
      _onCardsFetched,
      transformer: throttleDroppable(_throttleDuration),
    );
    on<CardsRefreshed>(
      _onCardsRefreshed,
      transformer: throttleDroppable(_throttleDuration),
    );
    on<CardsSearched>(
      _onCardsSearched,
      transformer: debounceRestartable(_debounceDuration),
    );
  }

  final PokemonCardRepository _pokemonCardRepository;
  int _currentPage = 1;
  String? _currentQuery;

  Future<void> _onCardsFetched(
    CardsFetched event,
    Emitter<PokemonCardState> emit,
  ) async {
    if (state.hasReachedMax) return;
    try {
      if (state.status == PokemonCardStatus.initial) {
        final cards = _currentQuery == null
            ? await _pokemonCardRepository.getCards(page: _currentPage)
            : await _pokemonCardRepository.searchCards(
                name: _currentQuery!,
                page: _currentPage,
              );
        _currentPage++;
        return emit(
          state.copyWith(
            status: PokemonCardStatus.success,
            cards: cards,
            hasReachedMax: false,
          ),
        );
      }

      final cards = _currentQuery == null
          ? await _pokemonCardRepository.getCards(page: _currentPage)
          : await _pokemonCardRepository.searchCards(
              name: _currentQuery!,
              page: _currentPage,
            );
      _currentPage++;
      if (cards.isEmpty) {
        emit(state.copyWith(hasReachedMax: true));
      } else {
        emit(
          state.copyWith(
            status: PokemonCardStatus.success,
            cards: List.of(state.cards)..addAll(cards),
            hasReachedMax: false,
          ),
        );
      }
    } catch (_) {
      emit(state.copyWith(status: PokemonCardStatus.failure));
    }
  }

  Future<void> _onCardsRefreshed(
    CardsRefreshed event,
    Emitter<PokemonCardState> emit,
  ) async {
    _currentPage = 1;
    _currentQuery = null;
    try {
      final cards = await _pokemonCardRepository.getCards(page: _currentPage);
      _currentPage++;
      emit(
        state.copyWith(
          status: PokemonCardStatus.success,
          cards: cards,
          hasReachedMax: false,
        ),
      );
    } catch (_) {
      emit(state.copyWith(status: PokemonCardStatus.failure));
    }
  }

  Future<void> _onCardsSearched(
    CardsSearched event,
    Emitter<PokemonCardState> emit,
  ) async {
    _currentPage = 1;
    _currentQuery = event.query;

    if (event.query.isEmpty) {
      add(CardsRefreshed());
      return;
    }

    emit(
      state.copyWith(
        status: PokemonCardStatus.initial,
        cards: [],
        hasReachedMax: false,
      ),
    );
    try {
      final cards = await _pokemonCardRepository.searchCards(
        name: event.query,
        page: _currentPage,
      );
      _currentPage++;
      emit(
        state.copyWith(
          status: PokemonCardStatus.success,
          cards: cards,
          hasReachedMax: false,
        ),
      );
    } catch (_) {
      emit(state.copyWith(status: PokemonCardStatus.failure));
    }
  }
}
