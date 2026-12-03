# Newsly

A clean, modern news reading experience built with Flutter. Newsly pairs a warm
editorial palette with serif headlines and a smooth, gesture-friendly layout.

## Screens

- **Home** — greeting header, featured story carousel, category filters, top
  stories and a newsletter card.
- **Explore** — live search across headlines, authors, sources and tags, plus a
  category/sort filter sheet.
- **Saved** — a personal reading list with swipe-to-remove and a clear-all flow.
- **Article** — immersive hero image, pull quotes, tags, author card and
  related stories.
- **Hot Updates** — a breaking-news card, trending ranking and the full news
  feed.
- **Profile** — reader stats, notification preferences and settings.

## Highlights

- Consistent design system (`lib/theme/app_theme.dart`) with custom fonts,
  colours and typography helpers.
- Reusable UI components (`lib/widgets/common.dart`) shared across every screen.
- Local mock news data and bundled images, so the app works fully offline.
- In-memory favourites store keeps every screen in sync.
- Responsive layout with `SafeArea`, `IndexedStack` tab navigation and
  `PageView` carousel.

## Getting started

```bash
flutter pub get
flutter run
```

Run the checks with:

```bash
flutter analyze
flutter test
```

## Project structure

```
lib/
  data/       Mock articles and category metadata
  state/      Favourites and settings stores
  theme/      Colours, typography and app theme
  widgets/    Shared UI components
  screens/    Home, explore, saved, article, hot updates, profile and shell
```
