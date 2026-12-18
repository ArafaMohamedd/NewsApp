# Newsly

Newsly is a Flutter news reader for people who want a calm feed instead of a crowded one. It opens on a featured story carousel and a category filter, lets you search every headline, author, source and tag, saves articles to a personal reading list, and opens each story on a full reading page. The design does the work here: serif headlines, a warm editorial palette, and one consistent set of components across every screen.

## What it does

- **Home**: a greeting header, a featured story carousel, category filters, top stories and a newsletter card
- **Explore**: live search across headlines, authors, sources and tags, with a category and sort filter sheet
- **Saved**: a reading list with swipe-to-remove and a clear-all flow
- **Article**: a full reading page with a hero image, pull quotes, tags, an author card and related stories
- **Hot updates**: a breaking-news card, a trending ranking and the full news feed
- **Profile**: reader stats, notification preferences and settings
- Pull-to-refresh and a tab bar that keeps each tab's state when you switch

## Built with

- Flutter and Dart (Dart SDK 3.1 and up)
- `flutter_bloc` and `bloc`, with a `Cubit` that loads the feed (`lib/Models/GetNewsCubit`)
- `http` for the [NewsAPI](https://newsapi.org/) request in `lib/Models/Repository`
- `flutter_svg` for the icons, plus bundled fonts and images
- A small design system: `lib/theme/app_theme.dart` for colours and typography, `lib/widgets/common.dart` for the shared components
- Local mock data in `lib/data/news_data.dart`, so every screen works offline

## My role

A course project I built while learning Flutter, and the app where I worked on design properly. I built the screens, the theme and the shared components, and wrote the Cubit and repository that fetch the live feed.

## Inside the app

The six screens that make up the reading flow, from the home feed to a finished article.

|  |  |  |
|:--:|:--:|:--:|
| <img src="screenshots/01_home.png" width="200" alt="Home"><br>**Home** | <img src="screenshots/02_explore.png" width="200" alt="Explore"><br>**Explore** | <img src="screenshots/03_saved.png" width="200" alt="Saved"><br>**Saved** |
| <img src="screenshots/04_profile.png" width="200" alt="Profile"><br>**Profile** | <img src="screenshots/05_stories.png" width="200" alt="Stories"><br>**Stories** | <img src="screenshots/06_article.png" width="200" alt="Article"><br>**Article** |
| <img src="screenshots/07_hot_updates.png" width="200" alt="Hot updates"><br>**Hot updates** | | |

## Running it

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
