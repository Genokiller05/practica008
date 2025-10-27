# Diseño de Modificación: Búsqueda de Cartas por Nombre

## 1. Visión General

Esta modificación introducirá una funcionalidad de búsqueda en la pantalla principal (`CardsView`) para permitir a los usuarios encontrar cartas de Pokémon por su nombre. Se añadirá un campo de texto en la `AppBar`. A medida que el usuario escriba, la aplicación consultará la API y mostrará los resultados relevantes, reemplazando la lista de cartas actual.

## 2. Análisis del Problema

Actualmente, la aplicación solo permite ver una lista paginada de todas las cartas de Pokémon. No existe un mecanismo para que los usuarios busquen una carta específica, lo que hace que la navegación sea ineficiente si se busca algo en particular. La solución propuesta sigue el patrón BLoC existente para gestionar el estado de la búsqueda y se integra con la capa de repositorio para obtener los datos de la API.

## 3. Alternativas Consideradas

### Alternativa 1: Búsqueda local
- **Descripción:** Descargar una gran cantidad de cartas y realizar la búsqueda en el lado del cliente.
- **Pros:** Búsquedas instantáneas después de la carga inicial.
- **Contras:** Alto consumo de memoria y datos iniciales. No escala bien y los datos pueden quedar desactualizados.
- **Decisión:** Rechazada.

### Alternativa 2: Búsqueda en la API con un botón de "Buscar"
- **Descripción:** Añadir un `TextField` y un `IconButton` separado. La búsqueda solo se activa al pulsar el botón.
- **Pros:** Menos llamadas a la API que una búsqueda en tiempo real.
- **Contras:** Peor experiencia de usuario; no es tan fluida como la búsqueda "en vivo".
- **Decisión:** Rechazada en favor de una experiencia más moderna.

### Alternativa 3: Búsqueda en la API en tiempo real (Enfoque Elegido)
- **Descripción:** A medida que el usuario escribe en el `TextField`, se envía un evento al BLoC (con un *debounce* para evitar llamadas excesivas a la API). El BLoC obtiene los resultados y actualiza la UI.
- **Pros:** Experiencia de usuario fluida y reactiva. Los resultados siempre están actualizados. Carga de datos eficiente.
- **Contras:** Requiere un manejo cuidadoso de los eventos para no sobrecargar la API.
- **Decisión:** Aceptada, ya que se alinea con las mejores prácticas modernas y el plan del usuario.

## 4. Diseño Detallado

La implementación se dividirá en las tres capas principales de la arquitectura de la aplicación: **UI (Vista)**, **Lógica de Negocio (BLoC)** y **Datos (Repositorio)**.

### a. Capa de Datos

1.  **`pokemon_card_repository.dart` (Interfaz):**
    - Se añadirá un nuevo método al `abstract class PokemonCardRepository`:
      ```dart
      Future<List<PokemonCard>> searchCards({required String name, required int page});
      ```

2.  **`pokemon_card_repository_impl.dart` (Implementación):**
    - Se implementará el nuevo método `searchCards`.
    - Este método hará una llamada GET a `$_baseUrl/cards`.
    - Utilizará el parámetro de consulta `q` de la API. El valor será `name:${name}*` para permitir búsquedas de prefijo (por ejemplo, "pika" encontrará "Pikachu").
    - También incluirá los parámetros `page` y `pageSize` para la paginación.

### b. Lógica de Negocio (BLoC)

1.  **`pokemon_card_event.dart`:**
    - Se creará un nuevo evento para manejar la búsqueda:
      ```dart
      final class CardsSearched extends PokemonCardEvent {
        const CardsSearched(this.query);
        final String query;

        @override
        List<Object> get props => [query];
      }
      ```

2.  **`pokemon_card_bloc.dart`:**
    - Se registrará un manejador para el evento `CardsSearched`.
    - Este manejador (`_onCardsSearched`) hará lo siguiente:
        - Reiniciará el contador de página `_currentPage = 1`.
        - Limpiará la lista actual de cartas emitiendo un estado con una lista vacía y el estado `initial` para mostrar un indicador de carga.
        - Llamará al nuevo método `_pokemonCardRepository.searchCards()` con la `query` del evento.
        - Emitirá un nuevo estado `success` con las cartas encontradas.
    - Se añadirá un `debounce` (similar al `throttleDroppable` existente) al manejador de eventos de búsqueda para evitar llamadas a la API en cada pulsación de tecla. Un `debounce` de 300ms es un buen punto de partida.

### c. UI (Vista)

1.  **`cards_view.dart`:**
    - Se convertirá la `AppBar` en un widget con estado o se manejará su estado dentro de `_CardsViewState`.
    - Se añadirá un `TextField` a la `AppBar`. Podría estar en el `title` o en el `actions`.
    - Un `TextEditingController` gestionará el contenido del `TextField`.
    - Se añadirá un `listener` al controlador. Cuando el texto cambie, se añadirá el evento `CardsSearched(newText)` al `PokemonCardBloc`.
    - Se podría añadir un icono para limpiar el campo de búsqueda.

### Diagrama de Flujo (Mermaid)

```mermaid
sequenceDiagram
    participant User
    participant CardsView
    participant PokemonCardBloc
    participant PokemonCardRepository
    participant PokemonTCG_API

    User->>CardsView: Escribe en el TextField ("pika")
    CardsView->>PokemonCardBloc: add(CardsSearched("pika"))
    PokemonCardBloc->>PokemonCardBloc: Reinicia paginación y limpia la lista de cartas
    PokemonCardBloc->>PokemonCardRepository: searchCards(name: "pika", page: 1)
    PokemonCardRepository->>PokemonTCG_API: GET /cards?q=name:pika*&page=1
    PokemonTCG_API-->>PokemonCardRepository: Devuelve JSON con resultados
    PokemonCardRepository-->>PokemonCardBloc: Devuelve List<PokemonCard>
    PokemonCardBloc->>CardsView: emit(State con nuevas cartas)
    CardsView->>User: Muestra la lista de cartas encontradas
```

## 5. Resumen del Diseño

El diseño propone una solución integral y reactiva para la búsqueda de cartas. Se modificará la `AppBar` para incluir un `TextField`. La entrada del usuario activará un nuevo evento `CardsSearched` en el `PokemonCardBloc`, que, tras un `debounce`, llamará a un nuevo método en la capa de repositorio. Este método consultará la API de Pokémon TCG usando el parámetro de búsqueda por nombre. Finalmente, el BLoC emitirá un nuevo estado que la `CardsView` usará para mostrar los resultados, proporcionando una experiencia de usuario fluida y eficiente.

## 6. Referencias

- **Documentación de la API de Pokémon TCG:** [https://docs.pokemontcg.io/api-reference/cards/search](https://docs.pokemontcg.io/api-reference/cards/search)
- **Documentación de Flutter BLoC (Debounce):** [https://bloclibrary.dev/docs/recipes/debounce/](https://bloclibrary.dev/docs/recipes/debounce/)