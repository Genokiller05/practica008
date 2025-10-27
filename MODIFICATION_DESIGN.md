# Diseño de Modificación: Botón de Retroceso y Layout Responsivo

## 1. Visión General

Esta modificación aborda dos problemas en la aplicación:
1.  **Botón de Retroceso Ausente:** La pantalla de detalles de la carta (`CardDetailView`) no muestra un botón para regresar a la lista principal.
2.  **Desbordamiento de Layout (Overflow):** El contenido de la misma pantalla de detalles puede desbordarse y mostrar un error de `overflow` en orientaciones horizontales o en pantallas pequeñas.

El objetivo es solucionar ambos problemas para mejorar la navegación y la robustez de la interfaz de usuario.

## 2. Análisis del Problema

### a. Botón de Retroceso Ausente

- **Causa:** El archivo `lib/router.dart` configura las rutas de la lista (`/`) y de los detalles (`/card/:id`) como dos rutas de nivel superior. `go_router` no las interpreta como una pila de navegación jerárquica, por lo que la `AppBar` en la pantalla de detalles no añade automáticamente el botón de retroceso (`BackButton`).
- **Solución:** Se debe anidar la ruta de detalles como una sub-ruta de la ruta principal. Esto le dará a `go_router` el contexto de navegación necesario para gestionar la pila y mostrar el botón de retroceso automáticamente.

### b. Desbordamiento de Layout

- **Causa:** En `lib/pokemon_card_detail/view/card_detail_view.dart`, el contenido principal es un widget `Column` dentro de un `Center`. Cuando la altura de la pantalla es insuficiente (como en modo horizontal), la `Column` intenta renderizar todo su contenido, excediendo el espacio vertical disponible y causando un `RenderFlex overflow`.
- **Solución:** Envolver el contenido principal de la vista en un widget que permita el desplazamiento, como `SingleChildScrollView`. Esto asegurará que el usuario pueda desplazarse para ver todo el contenido si no cabe en la pantalla.

## 3. Alternativas Consideradas

### Para el Botón de Retroceso:

- **Alternativa 1: Añadir un `BackButton` manual.**
    - **Descripción:** Añadir explícitamente `leading: const BackButton()` a la `AppBar` de `CardDetailView`.
    - **Pros:** Solución rápida y localizada.
    - **Contras:** No soluciona la causa raíz del problema en la configuración del router, lo que podría llevar a un comportamiento de navegación inconsistente en el futuro. Es un parche en lugar de una solución estructural.
    - **Decisión:** Rechazada en favor de la solución estructural.

- **Alternativa 2: Reestructurar el Router (Enfoque Elegido).**
    - **Descripción:** Modificar `router.dart` para anidar la ruta de detalles.
    - **Pros:** Soluciona el problema de raíz, sigue las mejores prácticas de `go_router` para navegación jerárquica y permite que Flutter gestione automáticamente el botón de retroceso.
    - **Decisión:** Aceptada.

### Para el Desbordamiento de Layout:

- **Alternativa 1: Usar un `ListView`.**
    - **Descripción:** Reemplazar la `Column` con un `ListView`.
    - **Pros:** También soluciona el problema de desbordamiento.
    - **Contras:** `ListView` está más optimizado para listas de elementos del mismo tipo, mientras que `SingleChildScrollView` es más semántico para un diseño de una sola pantalla con varios widgets diferentes que solo necesita ser desplazable.
    - **Decisión:** Rechazada por ser menos semántica.

- **Alternativa 2: Usar `SingleChildScrollView` (Enfoque Elegido).**
    - **Descripción:** Envolver la `Column` existente con un `SingleChildScrollView`.
    - **Pros:** Es la solución estándar y más simple para este tipo de problema. No requiere grandes cambios en la estructura de widgets existente.
    - **Decisión:** Aceptada.

## 4. Diseño Detallado

### a. Corrección del Router (`lib/router.dart`)

Se modificará la configuración de `GoRouter` para anidar la ruta de detalles.

**Estructura Actual:**
```dart
final router = GoRouter(
  routes: [
    GoRoute(path: '/', ...),
    GoRoute(path: '/card/:id', ...),
  ],
);
```

**Nueva Estructura:**
```dart
final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const CardsPage(),
      routes: [ // La ruta de detalles ahora es una sub-ruta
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
```
La llamada `GoRouter.of(context).go('/card/${card.id}')` en `card_list_item.dart` seguirá funcionando correctamente con esta nueva estructura.

### b. Corrección del Layout (`lib/pokemon_card_detail/view/card_detail_view.dart`)

Se envolverá el widget `Center` del `body` en un `SingleChildScrollView`.

**Diagrama de Widgets:**
```mermaid
graph TD
    subgraph CardDetailView Body
        A(SingleChildScrollView) --> B(Center);
        B --> C(Column);
        C --> D[Image];
        C --> E[Text: Name];
        C --> F[Text: HP];
        C --> G[Text: Type];
    end
    style A fill:#c9f,stroke:#333,stroke-width:2px
```

## 5. Resumen del Diseño

El diseño soluciona los dos problemas de forma limpia y estructural. Primero, se corregirá la configuración de `go_router` para anidar la ruta de detalles, permitiendo que el `AppBar` muestre automáticamente el botón de retroceso. Segundo, se añadirá un `SingleChildScrollView` a la vista de detalles para hacerla desplazable y evitar `overflows` en cualquier orientación de pantalla.

## 6. Referencias

- **GoRouter Sub-routes:** [https://gorouter.dev/user-guide.html#sub-routes](https://gorouter.dev/user-guide.html#sub-routes)
- **Flutter `SingleChildScrollView`:** [https://api.flutter.dev/flutter/widgets/SingleChildScrollView-class.html](https://api.flutter.dev/flutter/widgets/SingleChildScrollView-class.html)
