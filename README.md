# Newsly

A clean, modern news reading experience built with Flutter. Newsly pairs a warm
editorial palette with serif headlines and a smooth, gesture-friendly layout.

## Screenshots

|  |  |  |
|:--:|:--:|:--:|
| <img src="screenshots/01_home.png" width="200" alt="Home"><br>**Home** | <img src="screenshots/02_explore.png" width="200" alt="Explore"><br>**Explore** | <img src="screenshots/03_saved.png" width="200" alt="Saved"><br>**Saved** |
| <img src="screenshots/04_profile.png" width="200" alt="Profile"><br>**Profile** | <img src="screenshots/05_stories.png" width="200" alt="Stories"><br>**Stories** | <img src="screenshots/06_article.png" width="200" alt="Article"><br>**Article** |
| <img src="screenshots/07_hot_updates.png" width="200" alt="Hot updates"><br>**Hot updates** |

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
flutter run --dart-define=NEWS_API_KEY=your_newsapi_key
```

The live news request (`lib/Models/Repository/get_new_repo.dart`) uses a
[NewsAPI](https://newsapi.org/) key that is not stored in the source. Pass it
with `--dart-define=NEWS_API_KEY=...`; without it the screens still work on the
bundled mock data, and the live feed stays empty.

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
