# Tixoo — Event Booking App

A pixel-perfect Flutter UI implementation for **Tixoo**, an event discovery and booking platform. Built from a Figma design spec, this app showcases a modern, content-rich mobile interface with multiple scrollable sections, category browsing, artist highlights, and a detailed event booking flow.

---

## Screens

| Home                                        | Discover                                | Event Detail                            |
| ------------------------------------------- | --------------------------------------- | --------------------------------------- |
| Trending events, artists, promoters, offers | Category grid, cashback banners, search | Full event info with sticky booking bar |

---

## How to Run

### Prerequisites

- **Flutter SDK** `≥ 3.10.4` — [Install Flutter](https://docs.flutter.dev/get-started/install)
- A connected device or emulator (iOS Simulator / Android Emulator / Chrome)

### Steps

```bash
# 1. Clone the repository
git clone <repo-url>
cd seersmedia

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

> **Tip:** To run on a specific device, use `flutter run -d <device_id>`. List available devices with `flutter devices`.

---

## Project Structure

```
lib/
├── main.dart                       # App entry point & MainShell (tab navigation)
├── core/
│   ├── constants/
│   │   └── app_constants.dart      # Spacing, padding, radius tokens
│   └── theme/
│       ├── app_colors.dart         # Color palette
│       ├── app_text_styles.dart    # Typography system
│       └── app_theme.dart          # MaterialApp ThemeData
├── features/
│   ├── home/screens/
│   │   └── home_screen.dart        # Home tab (trending, artists, events, offers, promoters)
│   ├── discover/screens/
│   │   └── discover_screen.dart    # Discover tab (categories, cashback, search)
│   └── event_detail/screens/
│       └── event_detail_screen.dart # Event detail with sticky booking bar
└── shared/widgets/
    ├── category_card.dart          # Reusable category card
    ├── custom_bottom_nav_bar.dart  # Bottom navigation bar
    ├── event_card.dart             # Event list item card
    ├── search_bar_widget.dart      # Search bar component
    └── section_title.dart          # Section header with "See All"
```

---

## State Management

### Approach: **`setState`** (built-in Flutter)

This project uses Flutter's **built-in `setState`** for state management. The only stateful piece is the bottom navigation tab index, managed by a `StatefulWidget` (`MainShell` in `main.dart`).

**Why this choice:**

- The app is a **UI-only implementation** (no backend, no async data flows, no shared mutable state across screens).
- All screen data is **static / hardcoded** — there are no network calls, user authentication, or complex state dependencies.
- `setState` is the simplest, zero-dependency solution that perfectly fits the current scope.
- It avoids unnecessary boilerplate that a state management library (Riverpod, Bloc, Provider) would introduce for a UI prototype.

---

## One Decision I Would Change

### **Introduce a proper data layer with Riverpod**

If I had more time, I would replace the hardcoded, inline data (event lists, artist lists, category maps) with a proper **data layer** and adopt **Riverpod** for state management:

1. **Create model classes** (`Event`, `Artist`, `Promoter`, `Category`) in a `models/` directory with `freezed` or manual `copyWith` + `==` implementations.
2. **Move data to a repository layer** (`repositories/`) that could initially return mock data but be trivially swapped to a real API.
3. **Use Riverpod providers** to expose repositories and derived state (filtered events, selected categories, search results) reactively.
4. **Add loading / error states** — right now the UI assumes data is always available; a real app needs `AsyncValue`-style handling.

This separation would make the codebase **testable**, **scalable**, and **ready for a real backend** without touching any UI code.

---

## Dependencies

| Package                                                                 | Purpose                                      |
| ----------------------------------------------------------------------- | -------------------------------------------- |
| [`google_fonts`](https://pub.dev/packages/google_fonts)                 | Custom typography (Google Fonts integration) |
| [`cached_network_image`](https://pub.dev/packages/cached_network_image) | Efficient network image loading with caching |
| [`cupertino_icons`](https://pub.dev/packages/cupertino_icons)           | iOS-style icons                              |

---

## License

This project is for educational / portfolio purposes.
