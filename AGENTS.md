# Cagómetro

App móvil de **una sola función**: contar idas al baño. Botón +1, conteo del día, deshacer, historial y una notificación con botón +1. Después, versión online "social ligera" para compartir el conteo con amigos (opt-in). Proyecto personal y divertido; no se vende.

**Este archivo es la fuente de verdad técnica del repo.** Antes de tocar código, léelo completo, y lee `docs/esquema.md` (modelo de datos) y `docs/decisiones.md` (el porqué de cada decisión, no solo el qué).

## Filosofía — no negociable sin discutirlo primero

- **Una sola función.** Nada de notas, fotos, ubicación, logros ni feed. Si una idea no es "registrar una visita" o "ver el conteo", probablemente no entra.
- **Offline-first.** La app y la notificación **nunca** esperan a la red. Todo se escribe primero en SQLite local; el online es sincronización en segundo plano.
- **Registro de eventos, no un contador.** Cada visita es una fila. El conteo se calcula (`COUNT`), nunca se guarda ni se incrementa.
- **Privado por defecto.** Compartir con amigos es opt-in; solo se comparte conteo por día, **nunca horas exactas**.
- **Sin Mac disponible, permanente.** Cualquier decisión de build/distribución de iOS asume esto. Por eso **no hay widgets ni Live Activities** (requieren una extensión de Xcode).

## Stack

- **Flutter (Dart)** — un solo código para Android e iOS (+ Windows solo para probar rápido en la PC).
- **SQLite local con `drift`** — la fuente de verdad en el teléfono.
- **`uuid`** — los IDs de los eventos se generan en el teléfono (funciona sin internet y hace la sincronización idempotente).
- **`flutter_local_notifications`** — *Fase 2*: notificación con conteo y botón +1.
- **Supabase** — *Fase 3*: Postgres + Auth (correo con código). Migración futura posible a un servidor propio.

## Alcance por fases

1. **Fase 1 — App local** *(actual)*: botón +1, conteo de hoy, deshacer, historial por día. Sin internet, sin cuentas.
2. **Fase 2 — Notificación**: "Hoy: N" con botón +1. Persistente en Android; en iOS es "mejor esfuerzo" (iOS no tiene notificaciones persistentes).
3. **Fase 3 — Online**: cuenta, sincronización de eventos, borrado de cuenta.
4. **Fase 4 — Amigos**: amistades por código, opt-in de compartir, ranking semanal.
5. **Fase 5 — Pulido y cierre.**

## Shipped

App instalada en mi teléfono, con la notificación +1 funcionando, y al menos **3 amigos registrando durante una semana**.

**Si una sesión se desvía sin acercarse a eso, redirigir con:** "¿esto nos acerca a tener el registro + la notificación funcionando en un teléfono real y a 3 amigos usándolo, o es algo que puede esperar?"

## Modelo de datos

Ver `docs/esquema.md`. Resumen: una tabla `events` (id UUID generado en el cliente, `occurred_at` en UTC, `local_date` ya calculada, `tz_offset_min`, `kind` reservado, `deleted_at` como lápida).

## Diseño visual

**Pospuesto a propósito.** Por ahora solo funcional, con el tema por defecto de Material 3. Ver `docs/diseno.md`. **No proponer ni implementar identidad visual** hasta que el dueño lo pida.

## Distribución (sin Mac, sin pagar)

Igual que AppEscolar:

1. `.apk` de Android vía GitHub Actions (`.github/workflows/build.yml`, manual con `workflow_dispatch`).
2. `.ipa` **sin firmar** vía GitHub Actions (`macos-latest`, gratis por ser repo público); se instala en iPhone con **SideStore** y un Apple ID gratis.
3. Compartir con amigos desde GitHub Releases.

## Convenciones

- Español neutro con tuteo en documentación/comentarios; identificadores de código en inglés.
- **Nunca** subir secretos al repo. Las claves de Supabase (Fase 3) van fuera del control de versiones.
- El código generado (`*.g.dart`) está en `.gitignore`: se regenera con `dart run build_runner build --delete-conflicting-outputs`.
- Commits y push solo cuando el dueño del repo lo pida.

## Entorno de desarrollo (Windows)

- Flutter estable, Dart 3.12.
- Para probar en un teléfono Android real hay que aceptar las licencias del SDK una vez: `flutter doctor --android-licenses`.
- Prueba rápida sin teléfono: `flutter run -d windows`.

## Estado actual

**Repo recién creado (2026-12-09).** Proyecto Flutter generado, dependencias de la Fase 1 instaladas (`drift`, `drift_flutter`, `path_provider`, `uuid`, `drift_dev`, `build_runner`), pipeline de build copiado de AppEscolar. **Aún no hay código de la app** (`lib/main.dart` es el ejemplo por defecto de Flutter).

**Siguiente paso:** definir la tabla `events` con drift y su `EventRepository`, luego la pantalla principal.

<!-- TODO: actualizar esta sección conforme avance -->
