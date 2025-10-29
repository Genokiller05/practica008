import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokecard_dex/pokemon_card_detail/bloc/card_detail_bloc.dart';
import 'package:pokecard_dex/pokemon_card_detail/view/card_detail_view.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:network_image_mock/network_image_mock.dart';

class MockCardDetailBloc extends MockBloc<CardDetailEvent, CardDetailState>
    implements CardDetailBloc {}

void main() {
  group('CardDetailView', () {
    late CardDetailBloc cardDetailBloc;

    setUp(() {
      cardDetailBloc = MockCardDetailBloc();
    });

    testWidgets('renders card details correctly when status is success', (
      tester,
    ) async {
      mockNetworkImagesFor(() async {
        const card = PokemonCard(
          id: '1',
          name: 'Pikachu',
          imageUrl: 'http://example.com/pikachu.png',
          hp: '60',
          supertype: 'Pokémon',
          types: ['Water', 'Fire'],
        );

        when(() => cardDetailBloc.state).thenReturn(
          const CardDetailState(status: CardDetailStatus.success, card: card),
        );

        await tester.pumpWidget(
          BlocProvider.value(
            value: cardDetailBloc,
            child: const MaterialApp(home: CardDetailView()),
          ),
        );

        // Verify that the card name, HP, and supertype are displayed.
        expect(find.text('Pikachu'), findsOneWidget);
        expect(find.text('HP: 60'), findsOneWidget);
        expect(find.text('Supertype: Pokémon'), findsOneWidget);
        expect(find.text('Tipo: Water, Fire'), findsOneWidget);
      });
    });

    testWidgets('renders loading indicator when status is initial', (
      tester,
    ) async {
      when(
        () => cardDetailBloc.state,
      ).thenReturn(const CardDetailState(status: CardDetailStatus.initial));

      await tester.pumpWidget(
        BlocProvider.value(
          value: cardDetailBloc,
          child: const MaterialApp(home: CardDetailView()),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('renders error message when status is failure', (tester) async {
      when(
        () => cardDetailBloc.state,
      ).thenReturn(const CardDetailState(status: CardDetailStatus.failure));

      await tester.pumpWidget(
        BlocProvider.value(
          value: cardDetailBloc,
          child: const MaterialApp(home: CardDetailView()),
        ),
      );

      expect(find.text('Failed to fetch card detail'), findsOneWidget);
    });
  });
}
