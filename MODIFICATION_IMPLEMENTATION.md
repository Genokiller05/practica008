# Plan de Implementación: Búsqueda de Cartas por Nombre

Este documento detalla los pasos para implementar la funcionalidad de búsqueda descrita en `MODIFICATION_DESIGN.md`.

## Diario (Journal)

*Esta sección se actualizará cronológicamente a medida que se completen las fases.*

- **Fase 1:** Completada. Las pruebas iniciales pasaron con éxito.
- **Fase 2:** Capa de datos actualizada. Se añadió el método `searchCards` a la interfaz del repositorio y se implementó en la clase correspondiente.
- **Fase 3:** Capa de BLoC actualizada. Se añadió el evento `CardsSearched` y su lógica de manejo, incluyendo un `debounce` para optimizar las llamadas a la API.
- **Fase 4:** Capa de UI actualizada. Se añadió un `TextField` a la `AppBar` en `CardsView` para capturar la entrada del usuario y despachar el evento de búsqueda.
- **Fase 5:**
    - Se actualizaron las pruebas del `PokemonCardBloc` para cubrir la nueva funcionalidad de búsqueda.
    - **Sorpresa:** Las pruebas para el BLoC fallaron inicialmente debido a un problema de temporización con el `debounce`.
    - **Aprendizaje:** La forma correcta de probar eventos con `debounce` en el paquete `bloc_test` es utilizando el parámetro `wait` para darle tiempo al `debounce` a que se complete, en lugar de usar `FakeAsync` como se intentó primero. Las pruebas fueron corregidas y ahora pasan con éxito.
    - Se ejecutaron las herramientas `dart_fix`, `analyze_files` y `dart_format`.

---

## Plan

### Fase 1: Preparación y Verificación Inicial

- [x] Ejecutar todos los tests existentes para asegurar que el proyecto se encuentra en un estado estable.

### Fase 2: Capa de Datos

- [x] **Interfaz del Repositorio:**
    - Abrir `lib/pokemon_cards/domain/repositories/pokemon_card_repository.dart`.
    - Añadir la firma del nuevo método a la clase abstracta `PokemonCardRepository`.
- [x] **Implementación del Repositorio:**
    - Abrir `lib/pokemon_cards/data/repositories/pokemon_card_repository_impl.dart`.
    - Implementar el método `searchCards`.

### Fase 3: Capa de Lógica de Negocio (BLoC)

- [x] **Evento del BLoC:**
    - Abrir `lib/pokemon_cards/bloc/pokemon_card_event.dart`.
    - Añadir la nueva clase de evento `CardsSearched`.
- [x] **Lógica del BLoC:**
    - Abrir `lib/pokemon_cards/bloc/pokemon_card_bloc.dart`.
    - Añadir el `EventTransformer` para el `debounce`.
    - Crear el método manejador `_onCardsSearched`.
    - Registrar el nuevo manejador en el constructor de `PokemonCardBloc`.

### Fase 4: Capa de UI (Vista)

- [x] **Modificar `CardsView`:**
    - Abrir `lib/pokemon_cards/view/cards_view.dart`.
    - Añadir un `TextEditingController`.
    - Modificar la `AppBar` para que contenga un `TextField`.
    - Añadir un `listener` al controlador para despachar el evento `CardsSearched`.

*Instrucción: Después de completar una tarea, si añadiste algún TODO al código o no implementaste algo completamente, asegúrate de añadir nuevas tareas para poder volver y completarlas más tarde.*

### Fase 5: Pruebas y Verificación

- [x] Crear/modificar pruebas unitarias para `PokemonCardBloc` para cubrir el nuevo evento `CardsSearched` y su lógica.
- [x] Crear/modificar pruebas para `PokemonCardRepositoryImpl` para verificar que el método `searchCards` construye la URL y los parámetros correctamente (usando un `DioAdapter` mock).
- [x] Ejecutar la herramienta `dart_fix` para limpiar el código.
- [x] Ejecutar la herramienta `analyze_files` y corregir cualquier problema.
- [x] Ejecutar todas las pruebas para asegurar que pasan.
- [x] Ejecutar `dart_format` para asegurar que el formato es correcto.
- [x] Actualizar la sección "Diario" de este archivo.
- [ ] Usar `git diff` para verificar los cambios y proponer un mensaje de commit al usuario.
- [ ] Esperar la aprobación del usuario para el commit y luego realizarlo.

### Fase 6: Finalización

- [ ] Revisar y, si es necesario, actualizar `README.md` o `GEMINI.md` (poco probable para este cambio).
- [ ] Pedir al usuario que inspeccione la aplicación y confirme si está satisfecho.