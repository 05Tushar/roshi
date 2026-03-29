# Roshi

Android-first Flutter MVP for AI-powered workout tracking.

## Stack

- Flutter + Material 3
- Riverpod (state management)
- go_router (central app routing)
- Drift + SQLite (`sqlite3_flutter_libs`) for local persistence
- flutter_secure_storage (secure API key storage)

## Product constraints (MVP)

- No backend
- Local-first architecture
- User brings their own Gemini / Google AI Studio API key
- App remains usable without an API key

## Project structure

```text
lib/
  app/
    roshi_app.dart
  core/
    config/
      app_constants.dart
      app_config.dart
      app_routes.dart
    router/
      app_router.dart
    storage/
      local_database.dart
      secure_api_key_store.dart
    theme/
      app_theme.dart
    ui/widgets/
      feature_placeholder_view.dart
      roshi_bottom_nav_bar.dart
      roshi_navigation_drawer.dart
      roshi_scaffold.dart
      roshi_section_card.dart
  features/
    splash/
      presentation/screens/
    onboarding/
      data/
      domain/
      presentation/screens/
    home/
      data/
      domain/
      presentation/screens/
    workout_logger/
      data/
      domain/
      presentation/screens/
    recommendations/
      data/
      domain/
      presentation/screens/
    coach_chat/
      data/
      domain/
      presentation/screens/
    history/
      data/
      domain/
      presentation/screens/
    progress/
      data/
      domain/
      presentation/screens/
    integrations/
      data/
      domain/
      presentation/screens/
    settings/
      domain/
      presentation/providers/
      presentation/screens/
  main.dart
```

## Current placeholder screens

- Splash
- Onboarding
- Today/Home
- Workout Logger
- Recommendation Details
- AI Coach Chat
- History
- Progress
- Integrations
- Settings

## Next implementation steps

1. Persist app settings in `shared_preferences`.
2. Integrate Health Connect data reads in `integrations` + `home` feature flows.
3. Add Gemini client with strict structured JSON parsing for recommendation responses.
4. Build AI coach chat prompt orchestration with token-safe history windowing.
