# Flutter Production Architecture Template

> A feature-first Flutter project structure for real apps — Riverpod (with code generation), a typed Dio API layer, multi-flavor builds, Firebase observability, Sentry, remote config, forced-update and maintenance checks.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Riverpod](https://img.shields.io/badge/Riverpod-generator-00B4AB)
![Dio](https://img.shields.io/badge/Dio-HTTP-0175C2)
![Firebase](https://img.shields.io/badge/Firebase-Analytics%20%7C%20Crashlytics%20%7C%20Remote%20Config-FFCA28?logo=firebase&logoColor=black)
![Sentry](https://img.shields.io/badge/Sentry-monitoring-362D59?logo=sentry&logoColor=white)

Extracted from a medical-education app (auth, specialty selection, MCQ practice, library) and kept as my reference skeleton for new projects.

## What's inside

- **Bootstrap pipeline** — `runZonedGuarded` → `bootstrap.dart` initialises Firebase per environment, Sentry, app config, maintenance check and forced-update check before `runApp`
- **Service locator on Riverpod** — a single `ProviderContainer` exposes app-wide services (API, preferences, dialogs, navigation, analytics, network, event bus) with a `ProviderObserver` for logging
- **Flavors** — `dev`, `uat`, `prod` (`applicationIdSuffix`, per-flavor app name) and an `AppEnvironment` enum (`dev`, `staging`, `production`) selecting the matching Firebase options
- **Networking** — Dio with pretty logging and interceptors, request classes per domain (`auth_request`, `user_request`, `masters_request`, `mcq_request`), centralised error models
- **Features** — `auth` (email → password / OTP → register → specialty), `dashboard` (explore, library), `products/mcq`, `profile`
- **Design system** — light/dark themes, colour/size/text-style tokens, reusable widgets (button, text field, dropdown, shimmer, toast, network image loader, tap-outside-unfocus, keyboard visibility handler)
- **Observability** — Firebase Analytics, Crashlytics, Performance, Remote Config, Sentry logging
- **UX utilities** — responsive framework, pull-to-refresh, typeahead, OTP input (`pinput`), page indicators, persistent bottom nav

## Structure

```
lib/
├── main.dart              # runZonedGuarded entry
├── bootstrap.dart         # env, Firebase, Sentry, config, update/maintenance checks
├── locator.dart           # Riverpod ProviderContainer as service locator
├── router.dart            # go_router routes
├── api/                   # *_request.dart — endpoint definitions per domain
├── app/
│   ├── constants/         # strings, keys, images, sizes
│   ├── styles/            # colors, text styles, light/dark themes
│   └── common_widgets/    # button, edit_text_field, dropdown, shimmer, toast...
├── core/
│   ├── enums/             # environment, request_method, view_state
│   ├── errors/  extension/  models/
├── features/
│   ├── auth/              # models · data (repository) · service · view (+ controllers)
│   ├── dashboard/         # explore · library
│   ├── products/mcq/      # data · service · view
│   └── profile/
├── services/              # api, preference, navigation, dialog, analytics, network,
│                          # device, push notification, event bus, app config
└── utils/                 # api_base_helper, logger, update_checker, maintenance_checker
```

Each feature follows **model → repository → service → controller (Riverpod `@riverpod`) → view**.

## Getting Started

```bash
git clone https://github.com/AnbuAnan/flutter_structure.git
cd flutter_structure
flutter pub get
dart run build_runner build --delete-conflicting-outputs

flutter run --flavor dev
flutter run --flavor uat
flutter build apk --flavor prod --release
```

Add your own Firebase config per flavor (`flutterfire configure`) and Sentry DSN via app config before running.

## Author

**Anand G** — Flutter Developer · [GitHub](https://github.com/AnbuAnan)
