import 'package:flutter/material.dart';

import '../data/news_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'screen3.dart';

class Screen1 extends StatefulWidget {
  const Screen1({
    super.key,
    this.onSearchTap,
    this.onSeeAll,
    this.onProfileTap,
  });

  final VoidCallback? onSearchTap;
  final VoidCallback? onSeeAll;
  final VoidCallback? onProfileTap;

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  NewsCategory _selectedCategory = NewsCategory.all;
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.92);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<NewsArticle> get _featured => NewsArticle.featured;

  List<NewsArticle> get _stories {
    final items = _selectedCategory == NewsCategory.all
        ? newsArticles
        : newsArticles
            .where((article) => article.category == _selectedCategory)
            .toList();
    return items.take(6).toList();
  }

  String get _dateLine {
    const weekdays = <String>[
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = <String>[
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    final now = DateTime.now();
    return '${weekdays[now.weekday - 1]}, ${now.day} ${months[now.month - 1]}'
        .toUpperCase();
  }

  void _openArticle(NewsArticle article) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => Screen3(article: article),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 28),
          physics: const BouncingScrollPhysics(),
          children: [
            _buildHeader(),
            _buildSearchBar(),
            const SizedBox(height: 26),
            SectionHeader(
              title: 'Latest News',
              actionLabel: 'See all',
              onAction: widget.onSeeAll,
            ),
            _buildFeaturedCarousel(),
            const SizedBox(height: 10),
            _buildPageIndicator(),
            const SizedBox(height: 26),
            SectionHeader(
              title: _selectedCategory == NewsCategory.all
                  ? 'Top Stories'
                  : '${_selectedCategory.label} Stories',
              actionLabel: 'View all',
              onAction: widget.onSeeAll,
            ),
            CategorySelector(
              selected: _selectedCategory,
              onSelected: (category) {
                setState(() => _selectedCategory = category);
              },
            ),
            const SizedBox(height: 16),
            if (_stories.isEmpty)
              _buildEmptyCategory()
            else
              ListenableBuilder(
                listenable: SettingsStore.instance,
                builder: (context, child) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      for (final article in _stories)
                        ArticleTile(
                          article: article,
                          compact: SettingsStore.instance.compactCards,
                          onTap: () => _openArticle(article),
                        ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 14),
            _buildNewsletterCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _dateLine,
                  style: AppText.label(
                    10,
                    weight: FontWeight.w800,
                    color: AppColors.muted,
                    letterSpacing: 1.6,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Good morning, Arafa',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.heading(25, letterSpacing: -0.5),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          RoundIconButton(
            icon: Icons.notifications_none_rounded,
            showDot: true,
            tooltip: 'Notifications',
            onTap: () {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(
                    duration: Duration(milliseconds: 1600),
                    content: Text('You are all caught up — no new alerts'),
                  ),
                );
            },
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: widget.onProfileTap,
            child: Container(
              width: 42,
              height: 42,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.accent, AppColors.gold],
                ),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accent.withValues(alpha: 0.22),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Text(
                'A',
                style: AppText.heading(
                  17,
                  color: Colors.white,
                  weight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: GestureDetector(
        onTap: widget.onSearchTap,
        child: Container(
          height: 54,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: AppColors.line),
            boxShadow: [
              BoxShadow(
                color: AppColors.ink.withValues(alpha: 0.035),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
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
                child: Text(
                  'Search stories, topics or authors',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body(13.5, color: AppColors.muted),
                ),
              ),
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.accentSoft,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.tune_rounded,
                  size: 17,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedCarousel() {
    return SizedBox(
      height: 292,
      child: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: PageView.builder(
          controller: _pageController,
          padEnds: false,
          itemCount: _featured.length,
          onPageChanged: (value) => setState(() => _currentPage = value),
          itemBuilder: (context, index) {
            final article = _featured[index];
            return Padding(
              padding: const EdgeInsets.only(right: 14),
              child: _FeaturedCard(
                article: article,
                onTap: () => _openArticle(article),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int index = 0; index < _featured.length; index++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: index == _currentPage ? 20 : 6,
            height: 6,
            decoration: BoxDecoration(
              color: index == _currentPage ? AppColors.accent : AppColors.line,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
      ],
    );
  }

  Widget _buildEmptyCategory() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      child: Column(
        children: [
          const Icon(
            Icons.auto_stories_outlined,
            size: 42,
            color: AppColors.muted,
          ),
          const SizedBox(height: 10),
          Text(
            'No stories in this topic yet',
            style: AppText.body(14, color: AppColors.muted),
          ),
        ],
      ),
    );
  }

  Widget _buildNewsletterCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      height: 158,
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(24),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            Positioned(
              right: -36,
              top: -46,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.accent.withValues(alpha: 0.70),
                ),
              ),
            ),
            Positioned(
              right: 34,
              bottom: -54,
              child: Container(
                width: 116,
                height: 116,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gold.withValues(alpha: 0.30),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'THE DAILY BRIEF',
                    style: AppText.label(
                      10,
                      color: AppColors.gold,
                      weight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    'The five stories that\nmatter, every morning.',
                    style: AppText.heading(
                      19,
                      color: Colors.white,
                      height: 1.3,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          const SnackBar(
                            content: Text(
                              'You are subscribed to The Daily Brief 🎉',
                            ),
                          ),
                        );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        'Subscribe free',
                        style: AppText.label(
                          11.5,
                          color: AppColors.navy,
                          weight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  const _FeaturedCard({required this.article, required this.onTap});

  final NewsArticle article;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
            BoxShadow(
              color: AppColors.ink.withValues(alpha: 0.16),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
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
                      Colors.black.withValues(alpha: 0.10),
                      Colors.black.withValues(alpha: 0.22),
                      Colors.black.withValues(alpha: 0.82),
                    ],
                    stops: const [0, 0.45, 1],
                  ),
                ),
              ),
              Positioned(
                top: 16,
                left: 16,
                right: 16,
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
                        color: Colors.black.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.25),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.auto_awesome,
                            size: 11,
                            color: AppColors.gold,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Featured',
                            style: AppText.label(
                              9.5,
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
              Positioned(
                left: 18,
                right: 18,
                bottom: 18,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${article.source.toUpperCase()}  ·  ${article.dateLabel.toUpperCase()}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.label(
                        9.5,
                        color: Colors.white.withValues(alpha: 0.78),
                        weight: FontWeight.w800,
                        letterSpacing: 0.7,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      article.title,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.heading(
                        21,
                        color: Colors.white,
                        height: 1.24,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 13),
                    Row(
                      children: [
                        AuthorAvatar(article: article, inverted: true),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            article.author,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.label(
                              11,
                              color: Colors.white,
                              weight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          '${article.readMinutes} min read',
                          style: AppText.label(
                            10.5,
                            color: Colors.white.withValues(alpha: 0.72),
                            weight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
