import 'package:go_router/go_router.dart';
import 'package:pokecard_dex/pokemon_cards/view/cards_page.dart';
import 'package:pokecard_dex/pokemon_card_detail/view/card_detail_page.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const CardsPage(),
      routes: [
        // La ruta de detalles ahora es una sub-ruta
        GoRoute(
          path: 'card/:id', // El path es relativo a la ruta padre
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return CardDetailPage(id: id);
          },
        ),
      ],
    ),
  ],
);
