# Decisiones

Registro del **porqué** de cada decisión. Fecha de todas: 2026-12-09, salvo que se indique otra.

## Social ligero y online
Los amigos que acepten pueden ver el conteo del día y un ranking semanal. No hay feed, reacciones ni retos: eso rompería "una sola función". *Alternativas descartadas:* solo respaldo (sin gracia social), social completo (demasiado alcance), solo local.

## Sin widget → notificación con botón +1
Se descartó el widget de pantalla de inicio porque en iOS requiere una **Widget Extension** (Swift, Xcode) y no hay Mac, de forma permanente. Una notificación local con botón de acción no necesita extensión.
**Límites conocidos:**
- *Android:* notificación persistente con botón +1; hay incidencias abiertas del plugin sobre el callback en segundo plano → **probar en un teléfono real temprano** (Fase 2).
- *iOS:* los botones de acción existen, pero no hay notificaciones persistentes como en Android; tocar un botón normalmente la descarta, así que se republica. Es "mejor esfuerzo". En iPhone el camino principal es el +1 dentro de la app.
- *Live Activities* (iOS) también requieren extensión de Xcode → descartadas.

## Flutter
Un solo código para Android e iOS, y ya se usa en AppEscolar (misma pila: drift, notificaciones locales, pipeline de build y distribución).

## Backend: arquitectura por capas, Supabase primero
La app es **offline-first** con una interfaz de repositorio. La Fase 3 conecta Supabase (Postgres + Auth) por rapidez; más adelante se puede migrar a un servidor propio sin tocar la app, porque los eventos son *append-only* con IDs únicos (migrar = copiar filas).
**Notas del plan gratuito de Supabase** (según su documentación oficial): los proyectos gratuitos se pausan tras una semana sin actividad de base de datos.

## Login con correo y código
Sin contraseñas; cuenta recuperable. Detalles de implementación con Supabase en la Fase 3.

## Campo `kind` reservado
Un solo botón +1 hoy, pero el modelo guarda `kind` desde el inicio: cuesta una columna y evita una migración si hay tipos de visita.

## Privacidad
Por defecto todo es privado. Compartir es opt-in, solo conteo por día, **sin horas**. Debe poder borrarse la cuenta y los datos. Amigos por código de invitación, sin registro abierto.

## Distribución
Igual que AppEscolar: `.apk` y `.ipa` sin firmar desde GitHub Actions (manual), SideStore para iPhone con Apple ID gratis, Releases para compartir. Con la notificación (sin extensiones de Xcode) no se complica el sideload.

## Nombre: Cagómetro
Identificador del paquete: `com.javierdev.cagometro`.
