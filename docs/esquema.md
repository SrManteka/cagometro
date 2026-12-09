# Esquema de datos

Un **registro de eventos**: cada ida al baño es una fila. El conteo es siempre una consulta derivada, no un dato almacenado.

## Por qué eventos y no un contador

| Contador (`conteo += 1`) | Eventos (una fila por visita) |
|---|---|
| Dos dispositivos sumando a la vez se pisan | Cada dispositivo agrega sus filas; nunca se pisan |
| Deshacer no es exacto | Deshacer = marcar la fila con `deleted_at` |
| Sin historial ni estadísticas | Historial, promedios y horas pico gratis |
| Cambiar de backend es delicado | Migrar = copiar filas |

## Tabla `events`

| Campo | Tipo | Nota |
|---|---|---|
| `id` | UUID (texto) | **Generado en el teléfono.** Funciona offline y hace el reenvío idempotente |
| `occurred_at` | DateTime UTC | Cuándo ocurrió |
| `tz_offset_min` | int | Desfase de zona horaria del usuario en ese momento |
| `local_date` | texto `YYYY-MM-DD` | Día local ya calculado al registrar; el historial no cambia si el usuario viaja |
| `kind` | texto | Reservado (default `'visit'`). Sin UI por ahora; evita una migración si algún día hay tipos |
| `deleted_at` | DateTime UTC, nullable | Lápida: el borrado también se sincroniza |
| `device_id` | texto | Qué teléfono lo creó (Fase 3) |
| `synced_at` | DateTime UTC, nullable | Solo local: si es null, falta subirlo (Fase 3) |

> En Fase 1 se pueden dejar `device_id` y `synced_at` nulos/ausentes; añadirlos después es una migración trivial de drift.

## Consultas clave

- **Conteo de hoy:** `COUNT(*) WHERE local_date = <hoy local> AND deleted_at IS NULL`.
- **Historial:** `GROUP BY local_date`, últimos 7/30 días.
- **Deshacer:** poner `deleted_at` en el evento activo más reciente.

## Reglas

- El conteo **nunca** se guarda ni se incrementa.
- Calcular "hoy" con la zona horaria **actual** del teléfono, y guardar `local_date` en el momento de registrar.
- La notificación (Fase 2) debe recalcular "hoy" al publicarse y republicarse justo después de medianoche.

## Fase 3+ (online, solo referencia)

`users`, `friendships(user_id, friend_id, status)` y `sharing_settings(user_id, share_daily_count)`. Se solicitan permisos explícitos antes de compartir cualquier cosa.
