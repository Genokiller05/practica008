# Plan de Implementación: Botón de Retroceso y Layout Responsivo

Este documento detalla los pasos para implementar las correcciones descritas en `MODIFICATION_DESIGN.md`.

## Diario (Journal)

*Esta sección se actualizará cronológicamente a medida que se completen las fases.*

- **Fase 1:** Completada. Las pruebas iniciales pasaron con éxito.
- **Fase 2:** Modificado `lib/router.dart` para usar una estructura de rutas anidada.
- **Fase 3:** Modificado `lib/pokemon_card_detail/view/card_detail_view.dart` para envolver el contenido en un `SingleChildScrollView`.
- **Fase 4:** Se ejecutaron con éxito las herramientas `dart_fix`, `analyze_files`, `flutter test` y `dart_format`.

---

## Plan

### Fase 1: Preparación y Verificación Inicial

- [x] Ejecutar todos los tests existentes para asegurar que el proyecto se encuentra en un estado estable.

### Fase 2: Modificación del Router

- [x] Abrir el archivo `lib/router.dart`.
- [x] Reemplazar la configuración actual de `GoRouter` con la nueva estructura anidada, como se detalla en el documento de diseño. La ruta `/card/:id` se convertirá en una sub-ruta `card/:id` de la ruta principal `/`.

### Fase 3: Modificación del Layout de la UI

- [x] Abrir el archivo `lib/pokemon_card_detail/view/card_detail_view.dart`.
- [x] En el método `build`, envolver el widget `Center` que se encuentra en el `body` del `Scaffold` con un widget `SingleChildScrollView`.

*Instrucción: Después de completar una tarea, si añadiste algún TODO al código o no implementaste algo completamente, asegúrate de añadir nuevas tareas para poder volver y completarlas más tarde.*

### Fase 4: Pruebas y Verificación

- [x] Ejecutar la herramienta `dart_fix` para limpiar el código.
- [x] Ejecutar la herramienta `analyze_files` y corregir cualquier problema que se encuentre.
- [x] Ejecutar todas las pruebas para asegurar que pasan. (No se crearán pruebas nuevas, ya que los cambios son en la configuración del router y en el layout, cuya verificación se hará de forma manual).
- [x] Ejecutar `dart_format` para asegurar que el formato del código es correcto.
- [x] Actualizar la sección "Diario" de este archivo.
- [ ] Usar `git diff` para verificar los cambios y proponer un mensaje de commit al usuario.
- [ ] Esperar la aprobación del usuario para el commit y luego realizarlo.

### Fase 5: Finalización

- [ ] Revisar y, si es necesario, actualizar `README.md` o `GEMINI.md`.
- [ ] Pedir al usuario que inspeccione la aplicación (en ambas orientaciones, vertical y horizontal) y confirme si está satisfecho con el resultado.
