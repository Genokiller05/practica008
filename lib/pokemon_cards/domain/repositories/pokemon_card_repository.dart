import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';

abstract class PokemonCardRepository {
  Future<List<PokemonCard>> getCards({
    required int page,
    int pageSize = 20,
    List<String> types = const [],
  });
  Future<PokemonCard> getCardById(String id);
  Future<List<PokemonCard>> searchCards({
    required String name,
    required int page,
    List<String> types = const [],
  });
}
