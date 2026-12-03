import 'package:flutter/material.dart';

import '../data/news_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'screen3.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key, this.onExplore});

  final VoidCallback? onExplore;

  void _openArticle(BuildContext context, NewsArticle article) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => Screen3(article: article)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: ListenableBuilder(
          listenable: Listenable.merge([
            FavoritesStore.instance,
            SettingsStore.instance,
          ]),
          builder: (context, child) {
            final saved = FavoritesStore.instance.articles;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  'Saved',
                                  style: AppText.heading(
                                    30,
                                    letterSpacing: -0.6,
                                  ),
                                ),
                                const SizedBox(width: 9),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.accentSoft,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    '${saved.length}',
                                    style: AppText.label(
                                      11,
                                      color: AppColors.accent,
                                      weight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Your personal reading list',
                              style: AppText.body(
                                13,
                                color: AppColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (saved.isNotEmpty)
                        GestureDetector(
                          onTap: () => _confirmClear(context),
                          child: Text(
                            'Clear all',
                            style: AppText.label(
                              12,
                              color: AppColors.accent,
                              weight: FontWeight.w800,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: saved.isEmpty
                      ? _buildEmptyState()
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 26),
                          physics: const BouncingScrollPhysics(),
                          itemCount: saved.length,
                          itemBuilder: (context, index) {
                            final article = saved[index];
                            return Dismissible(
                              key: ValueKey<String>(article.id),
                              direction: DismissDirection.endToStart,
                              onDismissed: (_) {
                                FavoritesStore.instance.toggle(article.id);
                                ScaffoldMessenger.of(context)
                                  ..hideCurrentSnackBar()
                                  ..showSnackBar(
                                    const SnackBar(
                                      duration: Duration(milliseconds: 1500),
                                      content: Text('Story removed from saved'),
                                    ),
                                  );
                              },
                              background: Container(
                                margin: const EdgeInsets.only(bottom: 14),
                                padding: const EdgeInsets.only(right: 22),
                                alignment: Alignment.centerRight,
                                decoration: BoxDecoration(
                                  color: AppColors.accent,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Icon(
                                  Icons.delete_outline_rounded,
                                  color: Colors.white,
                                ),
                              ),
                              child: ArticleTile(
                                article: article,
                                compact: SettingsStore.instance.compactCards,
                                onTap: () => _openArticle(context, article),
                              ),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.line),
              ),
              child: const Icon(
                Icons.bookmark_border_rounded,
                size: 40,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 20),
            Text('Nothing saved yet', style: AppText.heading(22)),
            const SizedBox(height: 8),
            Text(
              'Tap the bookmark icon on any story and it will be waiting for you here.',
              textAlign: TextAlign.center,
              style: AppText.body(13.5, color: AppColors.muted),
            ),
            const SizedBox(height: 22),
            PrimaryButton(
              label: 'Explore stories',
              icon: Icons.explore_rounded,
              expanded: false,
              onPressed: onExplore ?? () {},
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmClear(BuildContext context) async {
    final shouldClear = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        title: Text('Clear saved stories?', style: AppText.heading(20)),
        content: Text(
          'This will remove every story from your reading list.',
          style: AppText.body(13.5, color: AppColors.muted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(
              'Cancel',
              style: AppText.label(
                12,
                color: AppColors.muted,
                weight: FontWeight.w800,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              'Clear all',
              style: AppText.label(
                12,
                color: AppColors.accent,
                weight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );

    if (shouldClear == true) {
      FavoritesStore.instance.clear();
    }
  }
}
