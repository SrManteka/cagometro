# Cagómetro

Contador de idas al baño. Un botón, un número, y nada más.

- **Botón +1** y conteo del día
- **Deshacer** y **historial** por día
- **Notificación** con botón +1 *(Fase 2)*
- **Online con amigos**, opt-in: conteo diario y ranking semanal *(Fases 3–4)*

Hecho con Flutter. Funciona sin internet: todo se guarda primero en el teléfono.

## Estado

🚧 En construcción — Fase 1 (app local). Ver [`AGENTS.md`](AGENTS.md) para el detalle técnico y [`docs/`](docs/) para el modelo de datos y las decisiones.

## Desarrollo

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d windows     # prueba rápida en la PC
flutter run                # teléfono Android conectado
```

Para probar en Android real hay que aceptar licencias del SDK una vez: `flutter doctor --android-licenses`.
