import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/news_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class Screen3 extends StatelessWidget {
  const Screen3({super.key, required this.article});

  final NewsArticle article;

  void _share(BuildContext context) async {
    await Clipboard.setData(
      ClipboardData(text: '${article.title} — ${article.source}'),
    );
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Story link copied to clipboard')),
      );
  }

  void _openArticle(BuildContext context, NewsArticle next) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => Screen3(article: next)),
    );
  }

  List<NewsArticle> get _related {
    final sameCategory = newsArticles
        .where((item) =>
            item.id != article.id && item.category == article.category)
        .toList();
    if (sameCategory.length >= 2) return sameCategory.take(2).toList();
    final others = newsArticles
        .where((item) =>
            item.id != article.id &&
            !sameCategory.any((saved) => saved.id == item.id))
        .toList();
    return [...sameCategory, ...others].take(2).toList();
  }

  @override
  Widget build(BuildContext context) {
    final related = _related;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: AppColors.background,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: ListView(
          padding: EdgeInsets.zero,
          physics: const BouncingScrollPhysics(),
          children: [
            _buildHero(context),
            Transform.translate(
              offset: const Offset(0, -26),
              child: _buildContent(context, related),
            ),
          ],
        ),
        bottomNavigationBar: _buildBottomBar(context),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    return SizedBox(
      height: 318,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ArticleImage(asset: article.image),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.42),
                  Colors.black.withValues(alpha: 0.04),
                  Colors.black.withValues(alpha: 0.58),
                ],
                stops: const [0, 0.46, 1],
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.arrow_back_rounded,
                    background: Colors.black.withValues(alpha: 0.34),
                    color: Colors.white,
                    tooltip: 'Back',
                    onTap: () => Navigator.of(context).maybePop(),
                  ),
                  const Spacer(),
                  RoundIconButton(
                    icon: Icons.ios_share_rounded,
                    background: Colors.black.withValues(alpha: 0.34),
                    color: Colors.white,
                    tooltip: 'Share',
                    onTap: () => _share(context),
                  ),
                  const SizedBox(width: 8),
                  BookmarkButton(
                    article: article,
                    color: Colors.white,
                    background: Colors.black.withValues(alpha: 0.34),
                    iconSize: 20,
                    padding: 10,
                    showMessage: false,
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 18,
            right: 18,
            bottom: 44,
            child: Row(
              children: [
                CategoryPill(category: article.category, inverted: true),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.34),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.22),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.schedule_rounded,
                        size: 12,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${article.readMinutes} min read',
                        style: AppText.label(
                          10,
                          color: Colors.white,
                          weight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, List<NewsArticle> related) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 34),
      child: Column(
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
          const SizedBox(height: 20),
          Text(
            article.title,
            style: AppText.heading(26, height: 1.25, letterSpacing: -0.6),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              AuthorAvatar(article: article, radius: 18),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'By ${article.author}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.body(
                        12.5,
                        weight: FontWeight.w800,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${article.source}  ·  ${article.dateLabel}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.label(
                        10.5,
                        color: AppColors.muted,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.line),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.visibility_outlined,
                      size: 13,
                      color: AppColors.muted,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      article.viewLabel,
                      style: AppText.label(
                        10.5,
                        color: AppColors.muted,
                        weight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 20),
          Text(
            article.excerpt,
            style: AppText.body(
              16,
              weight: FontWeight.w600,
              color: AppColors.ink,
              height: 1.65,
            ),
          ),
          const SizedBox(height: 18),
          for (int index = 0; index < article.body.length; index++) ...[
            Text(
              article.body[index],
              style: AppText.body(
                15.5,
                color: AppColors.inkSoft,
                height: 1.72,
              ),
            ),
            if (index == 0) ...[
              const SizedBox(height: 20),
              _buildPullQuote(),
            ],
            const SizedBox(height: 18),
          ],
          const SizedBox(height: 2),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final tag in article.tags)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: AppColors.line),
                  ),
                  child: Text(
                    '#$tag',
                    style: AppText.label(
                      10.5,
                      color: AppColors.inkSoft,
                      weight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 24),
          _buildAuthorCard(),
          const SizedBox(height: 28),
          SectionHeader(
            title: 'More to read',
            padding: EdgeInsets.zero,
            actionLabel: 'Explore',
            onAction: () => Navigator.of(context).maybePop(),
          ),
          const SizedBox(height: 14),
          for (final relatedArticle in related)
            ArticleTile(
              article: relatedArticle,
              onTap: () => _openArticle(context, relatedArticle),
            ),
        ],
      ),
    );
  }

  Widget _buildPullQuote() {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.accentSoft,
        borderRadius: BorderRadius.circular(18),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 4, color: AppColors.accent),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 16, 16, 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.format_quote_rounded,
                      size: 24,
                      color: AppColors.accent,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        article.body.length > 1
                            ? article.body[1]
                            : article.excerpt,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.heading(
                          14,
                          weight: FontWeight.w700,
                          height: 1.5,
                          letterSpacing: -0.1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAuthorCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          AuthorAvatar(article: article, radius: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.author,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body(
                    14,
                    weight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Correspondent at ${article.source}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.label(
                    11,
                    color: AppColors.muted,
                    weight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.ink,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              'Follow',
              style: AppText.label(
                11,
                color: Colors.white,
                weight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.06),
            blurRadius: 18,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: ListenableBuilder(
                listenable: FavoritesStore.instance,
                builder: (context, child) {
                  final saved = FavoritesStore.instance.contains(article.id);
                  return SizedBox(
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        final added =
                            FavoritesStore.instance.toggle(article.id);
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(
                              duration: const Duration(milliseconds: 1500),
                              content: Text(
                                added
                                    ? 'Saved to your reading list'
                                    : 'Removed from saved stories',
                              ),
                            ),
                          );
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor:
                            saved ? AppColors.ink : AppColors.accent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      icon: Icon(
                        saved
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        size: 19,
                      ),
                      label: Text(
                        saved ? 'Saved' : 'Save story',
                        style: AppText.body(
                          14,
                          weight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 10),
            RoundIconButton(
              icon: Icons.ios_share_rounded,
              background: AppColors.background,
              onTap: () => _share(context),
            ),
          ],
        ),
      ),
    );
  }
}
