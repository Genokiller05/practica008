import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokecard_dex/pokemon_cards/bloc/pokemon_card_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:pokecard_dex/pokemon_cards/domain/repositories/pokemon_card_repository.dart';

class MockPokemonCardRepository extends Mock implements PokemonCardRepository {}

void main() {
  group('PokemonCardBloc', () {
    late MockPokemonCardRepository mockPokemonCardRepository;

    setUp(() {
      mockPokemonCardRepository = MockPokemonCardRepository();
    });

    test('initial state is correct', () {
      final pokemonCardBloc = PokemonCardBloc(
        pokemonCardRepository: mockPokemonCardRepository,
      );
      expect(pokemonCardBloc.state, const PokemonCardState());
    });

    group('CardsFetched', () {
      final mockCards = [
        const PokemonCard(id: '1', name: 'Pikachu', imageUrl: 'url1'),
        const PokemonCard(id: '2', name: 'Charmander', imageUrl: 'url2'),
      ];

      blocTest<PokemonCardBloc, PokemonCardState>(
        'emits [success] when repository returns cards',
        build: () {
          when(
            () => mockPokemonCardRepository.getCards(page: 1),
          ).thenAnswer((_) async => mockCards);
          return PokemonCardBloc(
            pokemonCardRepository: mockPokemonCardRepository,
          );
        },
        act: (bloc) => bloc.add(CardsFetched()),
        expect: () => <PokemonCardState>[
          PokemonCardState(
            status: PokemonCardStatus.success,
            cards: mockCards,
            hasReachedMax: false,
          ),
        ],
      );

      blocTest<PokemonCardBloc, PokemonCardState>(
        'emits [failure] when repository throws an exception',
        build: () {
          when(
            () => mockPokemonCardRepository.getCards(page: 1),
          ).thenThrow(Exception('oops'));
          return PokemonCardBloc(
            pokemonCardRepository: mockPokemonCardRepository,
          );
        },
        act: (bloc) => bloc.add(CardsFetched()),
        expect: () => <PokemonCardState>[
          const PokemonCardState(status: PokemonCardStatus.failure),
        ],
      );
    });

    group('CardsSearched', () {
      final mockSearchedCards = [
        const PokemonCard(id: '3', name: 'Bulbasaur', imageUrl: 'url3'),
      ];

      blocTest<PokemonCardBloc, PokemonCardState>(
        'emits [initial, success] when search returns cards',
        build: () {
          when(
            () => mockPokemonCardRepository.searchCards(name: 'bulb', page: 1),
          ).thenAnswer((_) async => mockSearchedCards);
          return PokemonCardBloc(
            pokemonCardRepository: mockPokemonCardRepository,
          );
        },
        act: (bloc) => bloc.add(const CardsSearched('bulb')),
        wait: const Duration(milliseconds: 300),
        expect: () => <PokemonCardState>[
          const PokemonCardState(
            status: PokemonCardStatus.initial,
            cards: [],
            hasReachedMax: false,
          ),
          PokemonCardState(
            status: PokemonCardStatus.success,
            cards: mockSearchedCards,
            hasReachedMax: false,
          ),
        ],
      );

      blocTest<PokemonCardBloc, PokemonCardState>(
        'emits [failure] when search throws an exception',
        build: () {
          when(
            () => mockPokemonCardRepository.searchCards(name: 'bulb', page: 1),
          ).thenThrow(Exception('oops'));
          return PokemonCardBloc(
            pokemonCardRepository: mockPokemonCardRepository,
          );
        },
        act: (bloc) => bloc.add(const CardsSearched('bulb')),
        wait: const Duration(milliseconds: 300),
        expect: () => <PokemonCardState>[
          const PokemonCardState(
            status: PokemonCardStatus.initial,
            cards: [],
            hasReachedMax: false,
          ),
          const PokemonCardState(status: PokemonCardStatus.failure),
        ],
      );
    });
  });
}
