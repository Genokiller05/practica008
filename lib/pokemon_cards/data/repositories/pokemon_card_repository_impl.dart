import 'package:dio/dio.dart';
import 'package:pokecard_dex/pokemon_cards/data/models/pokemon_card_model.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:pokecard_dex/pokemon_cards/domain/repositories/exceptions.dart';
import 'package:pokecard_dex/pokemon_cards/domain/repositories/pokemon_card_repository.dart';

class PokemonCardRepositoryImpl implements PokemonCardRepository {
  PokemonCardRepositoryImpl({Dio? dio}) : _dio = dio ?? Dio() {
    _dio.options.headers['X-Api-Key'] = _apiKey;
  }

  final Dio _dio;
  final String _baseUrl = 'https://api.pokemontcg.io/v2';
  final String _apiKey = '8609857d-4b72-42ee-a5d8-8be52865b6af';

  @override
  Future<List<PokemonCard>> getCards({
    required int page,
    int pageSize = 20,
    List<String> types = const [],
  }) async {
    try {
      String? query;
      if (types.isNotEmpty) {
        query = 'types:${types.join('|')}';
      }

      final response = await _dio.get(
        '$_baseUrl/cards',
        queryParameters: {
          'page': page,
          'pageSize': pageSize,
          'orderBy': 'name',
          if (query != null) 'q': query,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final results = response.data['data'] as List;
        final cards = results
            .map(
              (cardData) => PokemonCardModel.fromJson(
                cardData as Map<String, dynamic>,
              ).toEntity(),
            )
            .toList();
        return cards;
      } else {
        throw Exception('Failed to load Pokémon cards');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return [];
      }
      throw Exception('Failed to load Pokémon cards: ${e.message}');
    }
  }

  @override
  Future<PokemonCard> getCardById(String id) async {
    try {
      final response = await _dio.get('$_baseUrl/cards/$id');

      if (response.statusCode == 200 && response.data != null) {
        final result = response.data['data'] as Map<String, dynamic>;
        final card = PokemonCardModel.fromJson(result).toEntity();
        return card;
      } else {
        throw Exception('Failed to load Pokémon card');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw CardNotFoundException();
      }
      throw Exception('Failed to load Pokémon card: ${e.message}');
    }
  }

  @override
  Future<List<PokemonCard>> searchCards({
    required String name,
    required int page,
    List<String> types = const [],
  }) async {
    try {
      String query = 'name:"$name"';
      if (types.isNotEmpty) {
        query += ' AND types:${types.join('|')}';
      }

      final response = await _dio.get(
        '$_baseUrl/cards',
        queryParameters: {
          'q': query,
          'page': page,
          'pageSize': 20,
          'orderBy': 'name',
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final results = response.data['data'] as List;
        final cards = results
            .map(
              (cardData) => PokemonCardModel.fromJson(
                cardData as Map<String, dynamic>,
              ).toEntity(),
            )
            .toList();
        return cards;
      } else {
        throw Exception('Failed to load Pokémon cards');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return [];
      }
      throw Exception('Failed to load Pokémon cards: ${e.message}');
    }
  }
}




