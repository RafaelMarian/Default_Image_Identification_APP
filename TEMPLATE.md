# Identifier App Template

This is a **reusable Flutter template** for identifier-style apps (e.g. Tree Identifier, Coin Identifier, Stone Identifier). Use it as a base and customize it per app in a separate project or copy.

---

## What’s in the template

- **Android & iOS** – Standard Flutter project, runs on both.
- **Single config** – `lib/app_config.dart`: app name, identifier type label, theme color.
- **Screens** (placeholders you can replace):
  - **Home** – Main entry, “Identify” button.
  - **Identify** – Placeholder for camera / gallery (no real capture yet).
  - **Result** – Placeholder for showing identification result.
  - **History** – Placeholder for past identifications.
  - **Settings** – Placeholder for about / preferences.
- **Navigation** – Bottom nav (Home, History, Settings) and routes for Identify and Result.

---

## Customizing for a specific app

When you create a new app from this template (e.g. “Tree Identifier”):

1. **Copy the project** or create a new Flutter project and copy `lib/` and this file.

2. **Edit `lib/app_config.dart`** (only file you must change for branding):
   - `appName` → e.g. `'Tree Identifier'`
   - `identifierType` → e.g. `'Tree'` (used in “Identify a Tree”, “Tree history”, etc.)
   - `seedColor` → e.g. `Colors.green` for a tree app

3. **Implement per-app logic** (in a later step):
   - **Identify screen** – Add image picker (`image_picker`) and/or camera; send image to your backend or ML.
   - **Result screen** – Receive and display name, confidence, description, images.
   - **History screen** – Persist results (e.g. `shared_preferences`, SQLite, or API) and list them here.
   - **Settings** – Add real “About”, “Privacy”, “Help” content and links.

4. **Optional**: Update `pubspec.yaml` – `name`, `description`, and add packages (e.g. `image_picker`, `http`, `provider` or `riverpod`).

---

## Project structure

```
lib/
  main.dart           # App entry, routes, bottom nav shell
  app_config.dart     # ← Customize app name, identifier type, theme
  theme/
    app_theme.dart    # Theme built from app_config
  screens/
    home_screen.dart
    identify_screen.dart   # Add camera/gallery + API/ML here
    result_screen.dart     # Show identification result here
    history_screen.dart    # List past identifications here
    settings_screen.dart
```

---

## Run the template

```bash
flutter pub get
flutter run
```

Choose a device or emulator when prompted. The template runs as a normal Flutter app with placeholder screens and navigation.
