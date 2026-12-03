import 'package:flutter/material.dart';

import '../data/news_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

class ArticleImage extends StatelessWidget {
  const ArticleImage({
    super.key,
    required this.asset,
    this.fit = BoxFit.cover,
  });

  final String asset;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: AppColors.accentSoft,
          alignment: Alignment.center,
          child: const Icon(
            Icons.image_outlined,
            color: AppColors.accent,
            size: 34,
          ),
        );
      },
    );
  }
}

class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.background = AppColors.surface,
    this.color = AppColors.ink,
    this.size = 20,
    this.showDot = false,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback onTap;
  final Color background;
  final Color color;
  final double size;
  final bool showDot;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final button = Material(
      color: background,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Icon(icon, size: size, color: color),
            ),
            if (showDot)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.6),
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    if (tooltip == null) return button;
    return Tooltip(message: tooltip!, child: button);
  }
}

class CategoryPill extends StatelessWidget {
  const CategoryPill({
    super.key,
    required this.category,
    this.inverted = false,
    this.compact = false,
  });

  final NewsCategory category;
  final bool inverted;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final background = inverted
        ? Colors.white.withValues(alpha: 0.18)
        : category.color.withValues(alpha: 0.10);
    final foreground = inverted ? Colors.white : category.color;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 9 : 11,
        vertical: compact ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(30),
        border: inverted
            ? Border.all(color: Colors.white.withValues(alpha: 0.22))
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(category.icon, size: compact ? 11 : 12, color: foreground),
          const SizedBox(width: 4),
          Text(
            category.label,
            style: AppText.label(
              compact ? 9.5 : 10.5,
              weight: FontWeight.w800,
              color: foreground,
              letterSpacing: 0.1,
            ),
          ),
        ],
      ),
    );
  }
}

class BookmarkButton extends StatelessWidget {
  const BookmarkButton({
    super.key,
    required this.article,
    this.color = AppColors.ink,
    this.background,
    this.iconSize = 20,
    this.padding = 6,
    this.showMessage = true,
  });

  final NewsArticle article;
  final Color color;
  final Color? background;
  final double iconSize;
  final double padding;
  final bool showMessage;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: FavoritesStore.instance,
      builder: (context, child) {
        final saved = FavoritesStore.instance.contains(article.id);
        return Material(
          color: background ?? Colors.transparent,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () {
              final added = FavoritesStore.instance.toggle(article.id);
              if (!showMessage) return;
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
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Icon(
                saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                color: saved ? AppColors.accent : color,
                size: iconSize,
              ),
            ),
          ),
        );
      },
    );
  }
}

class AuthorAvatar extends StatelessWidget {
  const AuthorAvatar({
    super.key,
    required this.article,
    this.radius = 15,
    this.inverted = false,
  });

  final NewsArticle article;
  final double radius;
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: radius * 2,
      height: radius * 2,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: inverted
            ? Colors.white.withValues(alpha: 0.20)
            : AppColors.accentSoft,
        shape: BoxShape.circle,
        border: inverted
            ? Border.all(color: Colors.white.withValues(alpha: 0.28))
            : null,
      ),
      child: Text(
        article.authorInitials,
        style: AppText.label(
          radius * 0.72,
          weight: FontWeight.w900,
          color: inverted ? Colors.white : AppColors.accent,
        ),
      ),
    );
  }
}

class ArticleTile extends StatelessWidget {
  const ArticleTile({
    super.key,
    required this.article,
    required this.onTap,
    this.margin = const EdgeInsets.only(bottom: 14),
    this.showBookmark = true,
    this.compact = false,
  });

  final NewsArticle article;
  final VoidCallback onTap;
  final EdgeInsetsGeometry margin;
  final bool showBookmark;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final imageSize = compact ? 78.0 : 96.0;

    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.045),
            blurRadius: 20,
            offset: const Offset(0, 9),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: SizedBox(
                    width: imageSize,
                    height: imageSize,
                    child: ArticleImage(asset: article.image),
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: SizedBox(
                    height: imageSize,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CategoryPill(
                              category: article.category,
                              compact: true,
                            ),
                            const Spacer(),
                            if (showBookmark)
                              BookmarkButton(
                                article: article,
                                iconSize: 17,
                                padding: 2,
                                showMessage: false,
                              ),
                          ],
                        ),
                        Text(
                          article.title,
                          maxLines: compact ? 2 : 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.heading(
                            compact ? 13.5 : 14.5,
                            weight: FontWeight.w700,
                            height: 1.28,
                            letterSpacing: -0.1,
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                article.author,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppText.label(
                                  compact ? 10 : 11,
                                  color: AppColors.muted,
                                  weight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Text(
                              '${article.readMinutes} min read',
                              style: AppText.label(
                                compact ? 10 : 11,
                                color: AppColors.muted,
                                weight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
    this.padding = const EdgeInsets.fromLTRB(20, 0, 20, 12),
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: AppText.heading(21, letterSpacing: -0.3),
            ),
          ),
          if (actionLabel != null)
            InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: onAction,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                child: Row(
                  children: [
                    Text(
                      actionLabel!,
                      style: AppText.label(
                        12,
                        color: AppColors.accent,
                        weight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(width: 2),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      size: 15,
                      color: AppColors.accent,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class CategorySelector extends StatelessWidget {
  const CategorySelector({
    super.key,
    required this.selected,
    required this.onSelected,
    this.categories,
    this.padding = const EdgeInsets.symmetric(horizontal: 20),
  });

  final NewsCategory selected;
  final ValueChanged<NewsCategory> onSelected;
  final List<NewsCategory>? categories;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final items = categories ?? NewsCategory.values;

    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: padding,
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = items[index];
          final isSelected = category == selected;

          return GestureDetector(
            onTap: () => onSelected(category),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.ink : AppColors.surface,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: isSelected ? AppColors.ink : AppColors.line,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    category.icon,
                    size: 13,
                    color: isSelected ? Colors.white : AppColors.muted,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    category.label,
                    style: AppText.label(
                      12,
                      color: isSelected ? Colors.white : AppColors.inkSoft,
                      weight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.expanded = true,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          label,
          style: AppText.body(
            15,
            weight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        if (icon != null) ...[
          const SizedBox(width: 8),
          Icon(icon, size: 18, color: Colors.white),
        ],
      ],
    );

    return SizedBox(
      width: expanded ? double.infinity : null,
      height: 52,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: child,
      ),
    );
  }
}
