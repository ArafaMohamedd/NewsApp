import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum NewsCategory { all, health, technology, finance, arts, sports }

extension NewsCategoryX on NewsCategory {
  String get label {
    switch (this) {
      case NewsCategory.all:
        return 'All';
      case NewsCategory.health:
        return 'Health';
      case NewsCategory.technology:
        return 'Technology';
      case NewsCategory.finance:
        return 'Finance';
      case NewsCategory.arts:
        return 'Arts';
      case NewsCategory.sports:
        return 'Sports';
    }
  }

  IconData get icon {
    switch (this) {
      case NewsCategory.all:
        return Icons.grid_view_rounded;
      case NewsCategory.health:
        return Icons.favorite_rounded;
      case NewsCategory.technology:
        return Icons.memory_rounded;
      case NewsCategory.finance:
        return Icons.show_chart_rounded;
      case NewsCategory.arts:
        return Icons.palette_rounded;
      case NewsCategory.sports:
        return Icons.sports_basketball_rounded;
    }
  }

  Color get color {
    switch (this) {
      case NewsCategory.all:
        return AppColors.accent;
      case NewsCategory.health:
        return const Color(0xFF2E9E6B);
      case NewsCategory.technology:
        return const Color(0xFF4A6CF7);
      case NewsCategory.finance:
        return const Color(0xFFF09A3E);
      case NewsCategory.arts:
        return const Color(0xFFA855F7);
      case NewsCategory.sports:
        return const Color(0xFFE5403A);
    }
  }
}

class NewsArticle {
  const NewsArticle({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.body,
    required this.author,
    required this.source,
    required this.category,
    required this.image,
    required this.publishedAt,
    required this.dateLabel,
    required this.readMinutes,
    required this.views,
    required this.tags,
    this.isFeatured = false,
    this.isBreaking = false,
  });

  final String id;
  final String title;
  final String excerpt;
  final List<String> body;
  final String author;
  final String source;
  final NewsCategory category;
  final String image;
  final DateTime publishedAt;
  final String dateLabel;
  final int readMinutes;
  final int views;
  final List<String> tags;
  final bool isFeatured;
  final bool isBreaking;

  String get viewLabel {
    if (views >= 1000000) {
      return '${(views / 1000000).toStringAsFixed(1)}M';
    }
    if (views >= 1000) {
      return '${(views / 1000).toStringAsFixed(0)}K';
    }
    return '$views';
  }

  String get authorInitials {
    final parts = author.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'N';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
        .toUpperCase();
  }

  static List<NewsArticle> get featured =>
      newsArticles.where((article) => article.isFeatured).toList();

  static List<NewsArticle> get breaking =>
      newsArticles.where((article) => article.isBreaking).toList();
}

final List<NewsArticle> newsArticles = <NewsArticle>[
  NewsArticle(
    id: 'variant',
    title:
        'WHO classifies triple-mutant Covid variant from India as global health risk',
    excerpt:
        'A World Health Organization official said the highly contagious variant is now a “variant of concern,” signalling that it spreads more easily between people.',
    body: <String>[
      'A World Health Organization official said Monday it is reclassifying the highly contagious triple-mutant Covid variant spreading in India as a “variant of concern,” indicating that it has become a global health risk.',
      'The decision means the variant, known as B.1.617, joins a short list of other variants that the agency tracks closely because they spread more easily, cause more severe disease or reduce the protection offered by vaccines.',
      'Health officials urged countries to strengthen genomic surveillance and to keep public health measures in place while vaccination campaigns continue. “We need to stay ahead of this virus,” the official added.',
    ],
    author: 'Berkeley Lovelace Jr.',
    source: 'CNN Health',
    category: NewsCategory.health,
    image: 'assets/g.png',
    publishedAt: DateTime(2026, 12, 3, 8, 45),
    dateLabel: 'Today · 08:45',
    readMinutes: 4,
    views: 48200,
    tags: <String>['Covid-19', 'WHO', 'Global health'],
    isFeatured: true,
    isBreaking: true,
  ),
  NewsArticle(
    id: 'ai-search',
    title: 'AI assistants are quietly changing how we search the web',
    excerpt:
        'A new generation of assistants answers questions directly instead of sending us through a list of blue links. Publishers are paying attention.',
    body: <String>[
      'For more than two decades, searching the web meant typing a few words and scanning a page of links. That routine is starting to disappear.',
      'AI-powered assistants now summarise information, compare products and answer follow-up questions in a conversation. The shift is convenient for users, but it raises difficult questions about traffic, attribution and trust.',
      'Several publishers are experimenting with new formats that reward original reporting, while search companies say they will continue to link to sources. What is clear is that the way we look for information will never be quite the same.',
    ],
    author: 'James Vincent',
    source: 'The Verge',
    category: NewsCategory.technology,
    image: 'assets/img.png',
    publishedAt: DateTime(2026, 12, 3, 7, 30),
    dateLabel: 'Today · 07:30',
    readMinutes: 6,
    views: 31800,
    tags: <String>['Artificial intelligence', 'Search', 'Internet'],
    isFeatured: true,
  ),
  NewsArticle(
    id: 'markets',
    title: 'Markets rally as inflation cools for a third straight month',
    excerpt:
        'Investors welcomed fresh data showing price growth easing faster than expected, lifting shares across Asia and Europe.',
    body: <String>[
      'Global stocks climbed on Wednesday after new figures showed inflation cooling for a third consecutive month, giving investors hope that central banks may soon slow the pace of interest-rate increases.',
      'Technology and consumer shares led the gains, while government bond yields slipped. The dollar weakened against a basket of major currencies.',
      'Analysts cautioned that one month of data is not a trend, but said the direction of travel is encouraging. “The worst of the inflation shock appears to be behind us,” one strategist said.',
    ],
    author: 'Reuters Staff',
    source: 'Reuters',
    category: NewsCategory.finance,
    image: 'assets/r.jpeg',
    publishedAt: DateTime(2026, 12, 2, 19, 10),
    dateLabel: 'Yesterday · 19:10',
    readMinutes: 3,
    views: 22100,
    tags: <String>['Markets', 'Inflation', 'Economy'],
  ),
  NewsArticle(
    id: 'sports-final',
    title: 'Underdogs stun the champions in a final nobody saw coming',
    excerpt:
        'A late goal sealed one of the most surprising upsets in the competition’s history and sent the travelling fans into raptures.',
    body: <String>[
      'They were written off before kick-off. Ninety minutes later, the underdogs were lifting the trophy after a performance built on discipline, courage and one unforgettable finish.',
      'The champions dominated possession but could not break down a compact defence. With eight minutes left, a quick counter-attack produced the only goal of the game.',
      '“Nobody believed in us except the people in this dressing room,” the winning captain said. “This is for every fan who travelled here and never stopped singing.”',
    ],
    author: 'Sam Borden',
    source: 'ESPN',
    category: NewsCategory.sports,
    image: 'assets/t.png',
    publishedAt: DateTime(2026, 12, 2, 16, 0),
    dateLabel: 'Yesterday · 16:00',
    readMinutes: 4,
    views: 27600,
    tags: <String>['Football', 'Final', 'Upset'],
  ),
  NewsArticle(
    id: 'crypto',
    title:
        'Crypto investors should be prepared to lose all their money, BOE governor says',
    excerpt:
        'The Bank of England governor warned that digital currencies have no intrinsic value, comparing the boom to previous speculative bubbles.',
    body: <String>[
      'LONDON — Cryptocurrencies “have no intrinsic value” and people who invest in them should be prepared to lose all their money, Bank of England Governor Andrew Bailey said.',
      'Digital currencies like bitcoin, ether and even dogecoin have been on a tear this year, reminding some investors of the 2017 crypto bubble in which bitcoin blasted toward \$20,000, only to sink as low as \$3,122 a year later.',
      'Asked at a press conference Thursday about the rising value of cryptocurrencies, Bailey said: “They have no intrinsic value. That doesn’t mean to say people don’t put value on them, because they can have extrinsic value. But they have no intrinsic value.”',
    ],
    author: 'Ryan Browne',
    source: 'CNN Business',
    category: NewsCategory.finance,
    image: 'assets/m.png',
    publishedAt: DateTime(2026, 12, 2, 12, 15),
    dateLabel: '2 Dec 2026',
    readMinutes: 5,
    views: 12400,
    tags: <String>['Crypto', 'Bank of England', 'Investing'],
    isFeatured: true,
  ),
  NewsArticle(
    id: 'battery',
    title: 'Your phone’s battery is lying to you — here’s why',
    excerpt:
        'That 100% reading is not the whole story. Battery engineers explain what your phone is really doing while it charges.',
    body: <String>[
      'Most of us treat the battery percentage like a fuel gauge, but it is closer to an educated guess. Phones estimate remaining charge by measuring voltage, temperature and current over time.',
      'The result is a number that can jump, stall or drop suddenly. Cold weather, heavy apps and old cells all make the estimate less reliable.',
      'Manufacturers also reserve part of the battery’s capacity to protect it from wear. So the “100%” on your screen is not necessarily the physical limit of the cell — and that is a good thing.',
    ],
    author: 'Wired Staff',
    source: 'Wired',
    category: NewsCategory.technology,
    image: 'assets/m.png',
    publishedAt: DateTime(2026, 12, 1, 18, 40),
    dateLabel: '1 Dec 2026',
    readMinutes: 7,
    views: 15800,
    tags: <String>['Batteries', 'Smartphones', 'Explainer'],
  ),
  NewsArticle(
    id: 'lupus',
    title: '5 things to know about the ‘conundrum’ of lupus',
    excerpt:
        'Lupus can affect almost any part of the body, which makes it difficult to diagnose. Here is what experts want patients to know.',
    body: <String>[
      'Lupus is a chronic autoimmune disease in which the body’s immune system attacks healthy tissue. It can affect the skin, joints, kidneys, blood and brain.',
      'Because symptoms come and go, and can look like many other conditions, diagnosis often takes years. Doctors say a detailed history and repeated tests are essential.',
      'Treatment has improved dramatically over the past decade. With early diagnosis and the right care, most people with lupus can live full and active lives.',
    ],
    author: 'Matt Villano',
    source: 'CNN Health',
    category: NewsCategory.health,
    image: 'assets/r.jpeg',
    publishedAt: DateTime(2026, 12, 1, 11, 20),
    dateLabel: '1 Dec 2026',
    readMinutes: 6,
    views: 9400,
    tags: <String>['Lupus', 'Autoimmune', 'Health'],
  ),
  NewsArticle(
    id: 'wedding',
    title:
        'What to do if you’re planning or attending a wedding during the pandemic',
    excerpt:
        'Weddings are back — but they look different. Planners and health experts share how to celebrate safely.',
    body: <String>[
      'They had the artsy, rustic venue, the tailored dress and a guest list including about 150 of their closest friends and family. But the pandemic had other plans, forcing Carly Chalmers and Mitchell Gauvin to make a difficult decision about their wedding.',
      'Many couples are choosing smaller ceremonies, outdoor venues and live streams for guests who cannot travel. Planners say flexibility is now the most important part of the process.',
      'Health experts recommend checking local guidance, encouraging vaccination and keeping guest lists flexible. “The goal is to celebrate without putting anyone at risk,” one adviser said.',
    ],
    author: 'Kristen Rogers',
    source: 'CNN',
    category: NewsCategory.arts,
    image: 'assets/t.png',
    publishedAt: DateTime(2026, 11, 30, 15, 5),
    dateLabel: '30 Nov 2026',
    readMinutes: 5,
    views: 7600,
    tags: <String>['Weddings', 'Lifestyle', 'Planning'],
  ),
  NewsArticle(
    id: 'galleries',
    title: 'The tiny galleries redefining the city’s art scene',
    excerpt:
        'Tucked between coffee shops and record stores, a new wave of independent spaces is putting local artists first.',
    body: <String>[
      'The rooms are small, the openings are packed and the artwork is often made within a few miles of the front door. Independent galleries are having a moment.',
      'Unlike larger institutions, these spaces can take risks on emerging artists and respond quickly to the conversation around them. Many double as studios, bookshops or community hubs.',
      'Collectors have noticed. So have visitors looking for something more intimate than a blockbuster exhibition. “You can talk to the artist,” one curator said. “That changes everything.”',
    ],
    author: 'Nadia Khomami',
    source: 'The Guardian',
    category: NewsCategory.arts,
    image: 'assets/w.jpeg',
    publishedAt: DateTime(2026, 11, 29, 9, 50),
    dateLabel: '29 Nov 2026',
    readMinutes: 4,
    views: 6200,
    tags: <String>['Art', 'Culture', 'Local'],
  ),
  NewsArticle(
    id: 'anxiety',
    title: '4 ways families can ease anxiety together',
    excerpt:
        'Small daily routines can make a big difference. Therapists share simple exercises that work for children and adults.',
    body: <String>[
      'Anxiety is not a personal failing, and it rarely disappears on its own. The good news is that families can build habits that make difficult moments easier to manage.',
      'Start with naming the feeling. A shared vocabulary helps children explain what is happening in their bodies and gives parents a chance to respond calmly.',
      'Movement, predictable routines and time away from screens are all backed by evidence. So is listening without rushing to fix the problem. “Connection is the first intervention,” one therapist said.',
    ],
    author: 'Zain Korsgaard',
    source: 'CNN Health',
    category: NewsCategory.health,
    image: 'assets/w.jpeg',
    publishedAt: DateTime(2026, 11, 28, 14, 25),
    dateLabel: '28 Nov 2026',
    readMinutes: 5,
    views: 5300,
    tags: <String>['Mental health', 'Family', 'Wellbeing'],
  ),
  NewsArticle(
    id: 'sleep',
    title: 'Why a good night’s sleep is the best productivity hack',
    excerpt:
        'No app, supplement or morning routine can replace the basics. Here is what happens when you finally get enough sleep.',
    body: <String>[
      'Sleep is not downtime. While you rest, the brain consolidates memories, clears metabolic waste and regulates the hormones that control appetite and mood.',
      'Short sleep affects attention, decision-making and emotional control. It also makes it harder to learn new skills, which is why cramming on too little sleep rarely works.',
      'The fix is unglamorous: a consistent schedule, a dark room and fewer late-night screens. “There is no shortcut to recovery sleep,” researchers say.',
    ],
    author: 'Dr. Sarah Berry',
    source: 'BBC Future',
    category: NewsCategory.health,
    image: 'assets/img.png',
    publishedAt: DateTime(2026, 11, 27, 8, 10),
    dateLabel: '27 Nov 2026',
    readMinutes: 6,
    views: 8800,
    tags: <String>['Sleep', 'Productivity', 'Science'],
  ),
  NewsArticle(
    id: 'rookie',
    title: 'The rookie who rewrote the record books',
    excerpt:
        'Nobody expected a teenager to lead the league in scoring. Her teammates say the secret is simple: she never stops working.',
    body: <String>[
      'At the start of the season, she was a name on a training camp roster. By the end, she was the youngest player ever to lead the league in scoring.',
      'Coaches point to her reading of the game, her footwork and an almost obsessive willingness to practise the same move until it becomes automatic.',
      'Her teammates describe something harder to measure. “She makes everyone around her better,” one veteran said. “That is the part you cannot teach.”',
    ],
    author: 'Mina Kimes',
    source: 'ESPN',
    category: NewsCategory.sports,
    image: 'assets/g.png',
    publishedAt: DateTime(2026, 11, 26, 20, 0),
    dateLabel: '26 Nov 2026',
    readMinutes: 4,
    views: 19100,
    tags: <String>['Basketball', 'Records', 'Profile'],
  ),
];
