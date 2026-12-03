import 'package:flutter/material.dart';

import '../data/news_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'screen3.dart';

enum _SortOption { recommended, latest, mostViewed }

extension _SortOptionX on _SortOption {
  String get label {
    switch (this) {
      case _SortOption.recommended:
        return 'Recommended';
      case _SortOption.latest:
        return 'Latest';
      case _SortOption.mostViewed:
        return 'Most viewed';
    }
  }
}

class _FilterSelection {
  const _FilterSelection({required this.category, required this.sort});

  final NewsCategory category;
  final _SortOption sort;
}

class Screen2 extends StatefulWidget {
  const Screen2({super.key});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  NewsCategory _category = NewsCategory.all;
  _SortOption _sort = _SortOption.recommended;

  bool get _hasActiveFilter =>
      _category != NewsCategory.all || _sort != _SortOption.recommended;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<NewsArticle> get _results {
    final query = _query.trim().toLowerCase();
    final filtered = newsArticles.where((article) {
      final matchesCategory =
          _category == NewsCategory.all || article.category == _category;
      final matchesQuery = query.isEmpty ||
          article.title.toLowerCase().contains(query) ||
          article.author.toLowerCase().contains(query) ||
          article.source.toLowerCase().contains(query) ||
          article.category.label.toLowerCase().contains(query) ||
          article.tags.any((tag) => tag.toLowerCase().contains(query));
      return matchesCategory && matchesQuery;
    }).toList();

    switch (_sort) {
      case _SortOption.recommended:
        break;
      case _SortOption.latest:
        filtered.sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
        break;
      case _SortOption.mostViewed:
        filtered.sort((a, b) => b.views.compareTo(a.views));
        break;
    }

    return filtered;
  }

  void _openArticle(NewsArticle article) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => Screen3(article: article),
      ),
    );
  }

  Future<void> _openFilter() async {
    final result = await showModalBottomSheet<_FilterSelection>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => _FilterSheet(
        initialCategory: _category,
        initialSort: _sort,
      ),
    );

    if (result != null && mounted) {
      setState(() {
        _category = result.category;
        _sort = result.sort;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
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
                        Text(
                          'Explore',
                          style: AppText.heading(30, letterSpacing: -0.6),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Find your next great read',
                          style: AppText.body(13, color: AppColors.muted),
                        ),
                      ],
                    ),
                  ),
                  RoundIconButton(
                    icon: Icons.tune_rounded,
                    showDot: _hasActiveFilter,
                    tooltip: 'Filter stories',
                    onTap: _openFilter,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              child: Container(
                height: 54,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(17),
                  border: Border.all(color: AppColors.line),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.search_rounded,
                      size: 21,
                      color: AppColors.muted,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) => setState(() => _query = value),
                        textInputAction: TextInputAction.search,
                        style: AppText.body(14),
                        decoration: InputDecoration(
                          isDense: true,
                          border: InputBorder.none,
                          hintText: 'Search news, people or topics',
                          hintStyle: AppText.body(
                            13.5,
                            color: AppColors.muted,
                          ),
                        ),
                      ),
                    ),
                    if (_query.isNotEmpty)
                      GestureDetector(
                        onTap: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                        child: const Padding(
                          padding: EdgeInsets.all(4),
                          child: Icon(
                            Icons.close_rounded,
                            size: 18,
                            color: AppColors.muted,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            CategorySelector(
              selected: _category,
              onSelected: (category) {
                setState(() => _category = category);
              },
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${results.length}',
                            style: AppText.label(
                              13,
                              color: AppColors.ink,
                              weight: FontWeight.w900,
                            ),
                          ),
                          TextSpan(
                            text: _query.isEmpty
                                ? ' stories to explore'
                                : ' results for “$_query”',
                            style: AppText.label(
                              13,
                              color: AppColors.muted,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (_hasActiveFilter || _query.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        _searchController.clear();
                        setState(() {
                          _query = '';
                          _category = NewsCategory.all;
                          _sort = _SortOption.recommended;
                        });
                      },
                      child: Text(
                        'Clear',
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
            Expanded(
              child: ListenableBuilder(
                listenable: SettingsStore.instance,
                builder: (context, child) => results.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                        physics: const BouncingScrollPhysics(),
                        itemCount: results.length,
                        itemBuilder: (context, index) {
                          final article = results[index];
                          return ArticleTile(
                            article: article,
                            compact: SettingsStore.instance.compactCards,
                            onTap: () => _openArticle(article),
                          );
                        },
                      ),
              ),
            ),
          ],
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
              width: 82,
              height: 82,
              decoration: const BoxDecoration(
                color: AppColors.accentSoft,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.search_off_rounded,
                size: 38,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'No stories found',
              style: AppText.heading(21),
            ),
            const SizedBox(height: 8),
            Text(
              'Try a different keyword or clear your filters to see all the latest stories.',
              textAlign: TextAlign.center,
              style: AppText.body(13.5, color: AppColors.muted),
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: 'Reset filters',
              icon: Icons.restart_alt_rounded,
              expanded: false,
              onPressed: () {
                _searchController.clear();
                setState(() {
                  _query = '';
                  _category = NewsCategory.all;
                  _sort = _SortOption.recommended;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet(
      {required this.initialCategory, required this.initialSort});

  final NewsCategory initialCategory;
  final _SortOption initialSort;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late NewsCategory _category = widget.initialCategory;
  late _SortOption _sort = widget.initialSort;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.line,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Text('Filter stories', style: AppText.heading(22)),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _category = NewsCategory.all;
                      _sort = _SortOption.recommended;
                    });
                  },
                  child: Row(
                    children: [
                      const Icon(
                        Icons.restart_alt_rounded,
                        size: 16,
                        color: AppColors.accent,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        'Reset',
                        style: AppText.label(
                          12,
                          color: AppColors.accent,
                          weight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'SORT BY',
              style: AppText.label(
                10,
                weight: FontWeight.w900,
                color: AppColors.muted,
                letterSpacing: 1.4,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final option in _SortOption.values)
                  _SheetOption(
                    label: option.label,
                    selected: _sort == option,
                    onTap: () => setState(() => _sort = option),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'CATEGORY',
              style: AppText.label(
                10,
                weight: FontWeight.w900,
                color: AppColors.muted,
                letterSpacing: 1.4,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final category in NewsCategory.values)
                  _SheetOption(
                    label: category.label,
                    icon: category.icon,
                    selected: _category == category,
                    onTap: () => setState(() => _category = category),
                  ),
              ],
            ),
            const SizedBox(height: 28),
            PrimaryButton(
              label: 'Apply filters',
              icon: Icons.check_rounded,
              onPressed: () {
                Navigator.of(context).pop(
                  _FilterSelection(category: _category, sort: _sort),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SheetOption extends StatelessWidget {
  const _SheetOption({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.accent : AppColors.background,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: selected ? AppColors.accent : AppColors.line,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 13,
                color: selected ? Colors.white : AppColors.muted,
              ),
              const SizedBox(width: 5),
            ],
            Text(
              label,
              style: AppText.label(
                12,
                color: selected ? Colors.white : AppColors.inkSoft,
                weight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
