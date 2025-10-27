import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/pokemon_card_detail/bloc/card_detail_bloc.dart';
import 'package:pokecard_dex/pokemon_card_detail/view/card_detail_view.dart';
import 'package:pokecard_dex/pokemon_cards/data/repositories/pokemon_card_repository_impl.dart';

class CardDetailPage extends StatelessWidget {
  const CardDetailPage({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          CardDetailBloc(pokemonCardRepository: PokemonCardRepositoryImpl())
            ..add(CardDetailFetched(id)),
      child: const CardDetailView(),
    );
  }
}
