# Diseño de Modificación: Mostrar HP y Tipo en la Vista de Detalles

## 1. Visión General

El objetivo de esta modificación es mejorar la pantalla de detalles de una carta de Pokémon (`CardDetailView`) para que muestre los Puntos de Vida (HP) y el Tipo/Supertipo de la carta, además de la imagen y el nombre que ya se muestran. Este cambio proporcionará información clave al usuario de un vistazo sin alterar la estructura principal ni la funcionalidad de la aplicación.

## 2. Análisis del Problema

Actualmente, la vista de detalles, ubicada en `lib/pokemon_card_detail/view/card_detail_view.dart`, solo renderiza la imagen y el nombre de la carta. Sin embargo, el objeto de estado `state.card` (de tipo `PokemonCard`) que recibe la vista ya contiene los campos `hp` y `supertype`. La interfaz de usuario simplemente no los está utilizando, lo que resulta en una vista de detalles incompleta.

El usuario ha confirmado que, aunque la lista principal (`CardListItem`) ya muestra esta información, la expectativa es que también esté presente y sea claramente visible en la pantalla de detalles al seleccionar una carta.

## 3. Alternativas Consideradas

### Alternativa 1: No hacer cambios
- **Descripción:** Dejar la vista de detalles como está.
- **Pros:** No se requiere trabajo.
- **Contras:** No cumple con los requisitos del usuario y deja la vista de detalles con información incompleta.
- **Decisión:** Rechazada.

### Alternativa 2: Crear un diseño complejo con filas y columnas anidadas
- **Descripción:** Reestructurar la vista para usar `Row` y `Column` para alinear las etiquetas y los valores de HP y Tipo de forma más elaborada.
- **Pros:** Podría ofrecer un mayor control sobre el diseño.
- **Contras:** Es más complejo de lo necesario y va en contra de la solicitud del usuario de realizar solo el cambio mínimo indispensable.
- **Decisión:** Rechazada.

### Alternativa 3: Añadir widgets de texto simples (Enfoque Elegido)
- **Descripción:** Agregar dos `Text` widgets adicionales dentro de la `Column` existente, justo debajo del nombre de la carta.
- **Pros:**
    - Cumple directamente con los requisitos del usuario.
    - Es la solución más simple y rápida de implementar.
    - Minimiza el riesgo de introducir errores al no alterar la lógica ni la estructura existente.
    - Respeta la solicitud del usuario de un cambio enfocado.
- **Contras:** Ninguno significativo para el alcance de esta tarea.
- **Decisión:** Aceptada.

## 4. Diseño Detallado

La modificación se llevará a cabo exclusivamente en el archivo `lib/pokemon_card_detail/view/card_detail_view.dart`.

1.  **Localizar el Widget `Column`:** Dentro del `BlocBuilder`, en el caso `CardDetailStatus.success`, se encuentra una `Column` que contiene la imagen y el nombre de la carta.
2.  **Añadir Widgets de Texto:** Se agregarán dos nuevos widgets `Text` después del `Text` que muestra `state.card!.name`.
    - **Widget de HP:**
        - Mostrará el texto "HP: " seguido del valor de `state.card!.hp`.
        - Se usará el operador de anulación de nulos (`??`) para mostrar 'N/A' si el valor de `hp` es nulo, replicando el comportamiento de la lista (`'HP: ${state.card!.hp ?? 'N/A'}'`).
        - Se le aplicará un estilo de texto coherente con la jerarquía visual, como `Theme.of(context).textTheme.titleMedium`.
    - **Widget de Tipo:**
        - Mostrará el texto "Tipo: " seguido del valor de `state.card!.supertype`.
        - Se usará el operador `??` para mostrar 'Desconocido' si el valor es nulo (`'Tipo: ${state.card!.supertype ?? 'Desconocido'}'`).
        - Se le aplicará el mismo estilo de texto que al HP para mantener la consistencia.
3.  **Añadir Espaciado:** Se agregará un `SizedBox(height: 8)` entre los nuevos campos de texto para mejorar la legibilidad.

### Diagrama de Componentes (Mermaid)

```mermaid
graph TD
    subgraph CardDetailView [CardDetailView]
        direction TB
        A[Column] --> B[Image];
        A --> C[Text: name];
        A --> D(Text: "HP: ...");
        A --> E(Text: "Tipo: ...");
    end

    style D fill:#c9f,stroke:#333,stroke-width:2px
    style E fill:#c9f,stroke:#333,stroke-width:2px
```

## 5. Resumen del Diseño

El diseño consiste en agregar dos `Text` widgets a la `Column` existente en `CardDetailView` para mostrar los campos `hp` y `supertype` del objeto `PokemonCard`. Se manejarán los valores nulos y se aplicará un estilo de texto apropiado para una presentación clara y consistente, cumpliendo con la solicitud del usuario de manera mínima y enfocada.

## 6. Referencias

No se requirió investigación externa, ya que toda la información necesaria se obtuvo del análisis del código fuente existente.
