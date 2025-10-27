# Plan de Implementación: Mostrar HP y Tipo en Vista de Detalles

Este documento detalla los pasos para implementar la modificación descrita en `MODIFICATION_DESIGN.md`.

## Diario (Journal)

*Esta sección se actualizará cronológicamente a medida que se completen las fases.*

- **Fase 1:** Completada con éxito. Todas las pruebas iniciales pasaron.
- **Fase 2:** Se modificó `lib/pokemon_card_detail/view/card_detail_view.dart` para añadir los `Text` widgets para HP y Supertype.
- **Fase 3:** 
    - Se creó una nueva prueba de widget, `test/pokemon_card_detail/view/card_detail_view_test.dart`.
    - **Sorpresa:** La nueva prueba falló con una `NetworkImageLoadException`. Esto se debió a que el entorno de prueba de Flutter no realiza solicitudes de red reales.
    - **Aprendizaje:** Para solucionar el fallo de la prueba, se añadió la dependencia de desarrollo `network_image_mock`. La prueba se modificó para usar la función `mockNetworkImagesFor`, que intercepta las solicitudes de imágenes de red y evita el error.
    - **Aprendizaje:** La herramienta `analyze_files` detectó que faltaba la dependencia del paquete `bloc`. Se añadió al `pubspec.yaml` para corregirlo.
    - Se ejecutaron con éxito las herramientas `dart_fix`, `analyze_files` y `dart_format`. Todas las pruebas, incluidas las nuevas, ahora pasan.

---

## Plan

### Fase 1: Preparación y Verificación Inicial

- [x] Ejecutar todos los tests existentes para asegurar que el proyecto se encuentra en un estado estable antes de iniciar las modificaciones.

### Fase 2: Implementación del Cambio en la UI

- [x] Modificar el archivo `lib/pokemon_card_detail/view/card_detail_view.dart`.
- [x] Dentro del `Column` widget en el caso `CardDetailStatus.success`, añadir los siguientes widgets debajo del `Text` que muestra el nombre de la carta:
    - Un `SizedBox(height: 16)` para dar espacio.
    - Un `Text` widget para mostrar el HP. El texto debe ser `'HP: ${state.card!.hp ?? 'N/A'}'` y debe usar el estilo `Theme.of(context).textTheme.titleMedium`.
    - Un `SizedBox(height: 8)` para espaciar.
    - Un `Text` widget para mostrar el tipo. El texto debe ser `'Tipo: ${state.card!.supertype ?? 'Desconocido'}'` y debe usar el mismo estilo `titleMedium`.

*Instrucción: Después de completar una tarea, si añadiste algún TODO al código o no implementaste algo completamente, asegúrate de añadir nuevas tareas para poder volver y completarlas más tarde.*

### Fase 3: Pruebas y Verificación

- [x] Crear un nuevo archivo de prueba de widget `test/pokemon_card_detail/view/card_detail_view_test.dart` para verificar que los nuevos widgets de texto para HP y Tipo se renderizan correctamente cuando el estado es `success`.
- [x] Ejecutar la herramienta `dart_fix` para limpiar el código.
- [x] Ejecutar la herramienta `analyze_files` y corregir cualquier problema que se encuentre.
- [x] Ejecutar todas las pruebas (incluyendo las nuevas) para asegurar que todas pasan.
- [x] Ejecutar `dart_format` para asegurar que el formato del código es correcto.
- [x] Releer este archivo `MODIFICATION_IMPLEMENTATION.md` para verificar si algo ha cambiado en el plan.
- [x] Actualizar la sección "Diario" de este archivo con el estado actual, incluyendo aprendizajes, sorpresas o desviaciones del plan. Marcar las casillas de las tareas completadas.
- [ ] Usar `git diff` para verificar los cambios realizados y crear un mensaje de commit adecuado. Presentar el mensaje de commit al usuario para su aprobación. El mensaje propuesto será:

  ```
  feat(detail): display HP and supertype in CardDetailView

  Adds the HP and Supertype fields to the card detail screen to provide users with more complete information, as requested.

  The changes are made in `card_detail_view.dart` by adding two new Text widgets. Null values for hp and supertype are handled gracefully.
  ```

- [ ] Esperar la aprobación del usuario para el commit.
- [ ] Una vez aprobado, realizar el commit de los cambios.
- [ ] Si una aplicación está en ejecución, usar la herramienta `hot_reload` para recargarla.

### Fase 4: Finalización

- [ ] Revisar y, si es necesario, actualizar el archivo `README.md` con la información relevante de la modificación (es poco probable para este cambio).
- [ ] Revisar y, si es necesario, actualizar el archivo `GEMINI.md` para que siga describiendo correctamente la aplicación (es poco probable para este cambio).
- [ ] Pedir al usuario que inspeccione el paquete (y la aplicación en ejecución, si la hay) y confirme si está satisfecho con el resultado o si se necesitan modificaciones adicionales.
