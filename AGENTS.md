# Repository Guidelines

## Project Structure & Module Organization
- `lib/`: application code
  - `pages/<feature>/`: GetX triad per page: `<feature>_view.dart`, `_logic.dart`, `_binding.dart`
  - `routes/`: `app_routes.dart` (route names), `app_pages.dart` (GetPage registry)
  - `core/`: http client, interceptors, utils, logger
  - `services/`: app-wide services (e.g., user, socket)
  - `i18n/`, `constants/`, `bindings/`, `widgets/`
- `test/`: Dart/Flutter tests (`*_test.dart`), mirrors `lib/` layout
- Platform folders: `android/`, `ios/`, `macos/`, `windows/`, `linux/`, `web/`

## Build, Test, and Development Commands
- Install deps: `flutter pub get`
- Run analyzer: `flutter analyze` (uses `analysis_options.yaml` with flutter_lints)
- Format: `dart format .`
- Unit/widget tests: `flutter test` (coverage: `flutter test --coverage`)
- Run app: `flutter run -d <device>` (e.g., `-d chrome`, `-d ios`, `-d android`)
- Release builds: `flutter build apk | ios | macos | web`
- Configure HTTP/logging: use dart-defines
  - `--dart-define=BASE_URL=https://api.example.com`
  - `--dart-define=DEBUG=false`

## Coding Style & Naming Conventions
- Dart style, 2-space indentation; follow `flutter_lints`
- Files: `snake_case.dart`; Classes: `UpperCamelCase`; methods/vars: `lowerCamelCase`
- Pages follow GetX triad naming: `home_view.dart`, `home_logic.dart`, `home_binding.dart`
- Avoid `print`; use `appLogger` and interceptors for HTTP logging
- Keep widgets small; prefer `const` constructors when possible

## Testing Guidelines
- Place tests under `test/`, mirroring `lib/` paths
- Name tests `*_test.dart`; group logically with `group()`
- Run locally with `flutter test` and ensure passing before PRs
- Aim to cover core utils (e.g., encrypt), services, and routing logic

## Commit & Pull Request Guidelines
- Use Conventional Commits: `feat:`, `fix:`, `docs:`, `refactor:`, `chore:`
  - Example: `feat: add H5 page with inappwebview and routing`
- PRs must include:
  - Clear description, linked issues (e.g., `Closes #123`)
  - Screenshots/GIFs for UI changes
  - Notes on testing and any config changes (`dart-define`, permissions)

## Security & Configuration Tips
- Do not commit secrets. Move IDs/keys (e.g., Zego `appID`, `appSign`) to `--dart-define` or secure storage
- Network config reads from `BASE_URL` (see `core/http/http_client.dart`)
- Platform permissions live in `AndroidManifest.xml` and `Info.plist`—update when accessing camera/mic/storage

## Adding a New Page (GetX)
1) Create `lib/pages/<feature>/{<feature>_view, _logic, _binding}.dart`
2) Add route name in `routes/app_routes.dart`
3) Register page in `routes/app_pages.dart` via `GetPage`
4) Navigate with `Get.toNamed(AppRoutes.<feature>)`

