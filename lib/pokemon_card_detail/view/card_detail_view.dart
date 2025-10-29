import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/pokemon_card_detail/bloc/card_detail_bloc.dart';

class CardDetailView extends StatelessWidget {
  const CardDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Card Detail')),
      body: BlocBuilder<CardDetailBloc, CardDetailState>(
        builder: (context, state) {
          switch (state.status) {
            case CardDetailStatus.failure:
              return const Center(child: Text('Failed to fetch card detail'));
            case CardDetailStatus.success:
              if (state.card == null) {
                return const Center(child: Text('Card not found'));
              }
              return SingleChildScrollView(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network(state.card!.imageUrl),
                      const SizedBox(height: 16),
                      Text(
                        state.card!.name,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'HP: ${state.card!.hp ?? 'N/A'}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Supertype: ${state.card!.supertype ?? 'N/A'}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tipo: ${state.card!.types?.join(', ') ?? 'N/A'}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              );
            case CardDetailStatus.initial:
              return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
