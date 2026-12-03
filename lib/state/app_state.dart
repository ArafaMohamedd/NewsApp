import 'package:flutter/foundation.dart';

import '../data/news_data.dart';

/// Keeps saved stories in memory so every screen stays in sync.
class FavoritesStore extends ChangeNotifier {
  FavoritesStore._();

  static final FavoritesStore instance = FavoritesStore._();
  final Set<String> _ids = <String>{};

  int get count => _ids.length;

  bool contains(String id) => _ids.contains(id);

  List<NewsArticle> get articles =>
      newsArticles.where((article) => _ids.contains(article.id)).toList();

  bool toggle(String id) {
    final added = !_ids.remove(id);
    if (added) {
      _ids.add(id);
    }
    notifyListeners();
    return added;
  }

  void clear() {
    if (_ids.isEmpty) return;
    _ids.clear();
    notifyListeners();
  }
}

/// Simple in-memory preferences used by the profile screen.
class SettingsStore extends ChangeNotifier {
  SettingsStore._();

  static final SettingsStore instance = SettingsStore._();

  bool breakingAlerts = true;
  bool weeklyDigest = false;
  bool compactCards = false;

  void update({
    bool? breakingAlerts,
    bool? weeklyDigest,
    bool? compactCards,
  }) {
    if (breakingAlerts != null) this.breakingAlerts = breakingAlerts;
    if (weeklyDigest != null) this.weeklyDigest = weeklyDigest;
    if (compactCards != null) this.compactCards = compactCards;
    notifyListeners();
  }
}
