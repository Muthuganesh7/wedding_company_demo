import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_theme.dart';
import '../data/app_data.dart';
import '../models/models.dart';
import '../widgets/animated_widgets.dart';
import '../animations/page_transitions.dart';
import 'category_screen.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// HomeScreen — The luxury landing experience
/// Features: Auto-sliding hero carousel, animated category grid,
///           featured packages horizontal scroll, bottom navigation.
/// ─────────────────────────────────────────────────────────────────────────────

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentNavIndex = 0;
  int _currentSlide = 0;
  late PageController _carouselCtrl;

  // Hero carousel data — eventCategory carried directly for safe navigation
  final _heroSlides = [
    _HeroSlide(
      eventCategory: AppData.categories[0],
      imageUrl: AppData.categories[0].heroImageUrl,
      title: 'Dream Wedding\nPackages',
      subtitle: 'Crafted for your perfect day',
      badge: '✦ Featured Event',
    ),
    _HeroSlide(
      eventCategory: AppData.categories[1],
      imageUrl: AppData.categories[1].heroImageUrl,
      title: 'Birthday Moments\nUnforgettable',
      subtitle: 'Theme parties & celebrations',
      badge: '✦ Celebrate Life',
    ),
    _HeroSlide(
      eventCategory: AppData.categories[3],
      imageUrl: AppData.categories[3].heroImageUrl,
      title: 'Sacred Traditions\nHonoured',
      subtitle: 'Embrace your cultural heritage',
      badge: '✦ Sacred Ceremonies',
    ),
    _HeroSlide(
      eventCategory: AppData.categories[4],
      imageUrl: AppData.categories[4].heroImageUrl,
      title: 'Corporate Events\nReimagined',
      subtitle: 'Elevate your brand experience',
      badge: '✦ Business Elite',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _carouselCtrl = PageController();
    // Auto-advance carousel every 4 seconds
    _startCarouselTimer();
  }

  void _startCarouselTimer() {
    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;
      final next = (_currentSlide + 1) % _heroSlides.length;
      _carouselCtrl.animateToPage(
        next,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
      _startCarouselTimer();
    });
  }

  @override
  void dispose() {
    _carouselCtrl.dispose();
    super.dispose();
  }

  void _navigateToCategory(EventCategory cat) {
    Navigator.push(context, LuxuryPageRoute(page: CategoryScreen(category: cat)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBase,
      body: CustomScrollView(
        slivers: [
          // ── Hero Carousel ─────────────────────────────────────────────────
          SliverToBoxAdapter(child: _buildHeroCarousel()),

          // ── Section: Categories ───────────────────────────────────────────
          SliverToBoxAdapter(child: _buildSectionHeader('Celebrations', italic: true)),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) {
                  final cat = AppData.categories[i];
                  return CategoryCard(
                    name: cat.name,
                    emoji: cat.emoji,
                    imageUrl: cat.heroImageUrl,
                    gradient: AppTheme.categoryGradient(cat.id),
                    onTap: () => _navigateToCategory(cat),
                    animIndex: i,
                  );
                },
                childCount: AppData.categories.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.82,    // taller tiles to show photo better
              ),
            ),
          ),

          // ── Section: Featured Packages ────────────────────────────────────
          SliverToBoxAdapter(child: _buildSectionHeader('Featured Packages')),
          SliverToBoxAdapter(child: _buildFeaturedPackages()),

          // ── Bottom padding ────────────────────────────────────────────────
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ── Hero Carousel ───────────────────────────────────────────────────────────
  Widget _buildHeroCarousel() {
    return SizedBox(
      height: 340,
      child: Stack(
        children: [
          // PageView of slides
          PageView.builder(
            controller: _carouselCtrl,
            onPageChanged: (i) => setState(() => _currentSlide = i),
            itemCount: _heroSlides.length,
            itemBuilder: (ctx, i) => _buildHeroSlide(_heroSlides[i]),
          ),

          // Gradient overlay bottom
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              height: 80,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.darkBase, Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),
          ),

          // Dot indicators (bottom-right)
          Positioned(
            bottom: 16, right: 16,
            child: Row(
              children: List.generate(_heroSlides.length, (i) {
                final isActive = i == _currentSlide;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  margin: const EdgeInsets.only(left: 6),
                  width: isActive ? 18 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: isActive ? AppTheme.gold : Colors.white38,
                    borderRadius: BorderRadius.circular(3),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSlide(_HeroSlide slide) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Photo — non-interactive
        IgnorePointer(
          child: CachedNetworkImage(
            imageUrl: slide.imageUrl,
            fit: BoxFit.cover,
            errorWidget: (_, __, ___) => Container(
              decoration: BoxDecoration(
                gradient: AppTheme.categoryGradient(slide.category),
              ),
            ),
          ),
        ),

        // Colour tint — non-interactive
        IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.categoryGradient(slide.category).colors.last.withOpacity(0.4),
                  AppTheme.categoryGradient(slide.category).colors.first.withOpacity(0.2),
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
        ),

        // Dark scrim — non-interactive
        const IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xDD000000), Colors.transparent],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
        ),

        // Text labels — non-interactive
        Positioned(
          bottom: 100, left: 20, right: 20,
          child: IgnorePointer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.gold.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppTheme.gold.withOpacity(0.4), width: 0.5),
                  ),
                  child: Text(
                    slide.badge,
                    style: const TextStyle(
                      fontFamily: 'Jost', fontSize: 11,
                      color: AppTheme.textGold, letterSpacing: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  slide.title,
                  style: const TextStyle(
                    fontFamily: 'Cormorant Garamond',
                    fontSize: 34, fontWeight: FontWeight.w300,
                    color: Colors.white, height: 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  slide.subtitle,
                  style: const TextStyle(
                    fontFamily: 'Jost', fontSize: 13,
                    color: Color(0x99FFFFFF),
                  ),
                ),
              ],
            ),
          ),
        ),

        // "Explore Now" button — own Positioned, highest Z-order, fully interactive
        Positioned(
          bottom: 36, left: 20,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => _navigateToCategory(slide.eventCategory),
              borderRadius: BorderRadius.circular(24),
              splashColor: Colors.white24,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  gradient: AppTheme.goldGradient,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.gold.withOpacity(0.4),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Explore Now',
                      style: TextStyle(
                        fontFamily: 'Jost', fontSize: 14,
                        fontWeight: FontWeight.w700, color: Colors.black,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward_rounded, color: Colors.black, size: 17),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── Section header ──────────────────────────────────────────────────────────
  Widget _buildSectionHeader(String title, {bool italic = false}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          italic
            ? ShimmerText(title, fontSize: 22)
            : Text(title, style: Theme.of(context).textTheme.headlineMedium),
          Text('See All', style: Theme.of(context).textTheme.labelLarge),
        ],
      ),
    );
  }

  // ── Featured Packages horizontal scroll ─────────────────────────────────────
  Widget _buildFeaturedPackages() {
    final featured = [
      (cat: 'marriage', pkgIdx: 1, sub: 'Wedding'),
      (cat: 'marriage', pkgIdx: 2, sub: 'Reception'),
      (cat: 'birthday', pkgIdx: 0, sub: 'Kids Party'),
      (cat: 'corporate', pkgIdx: 3, sub: 'Corporate'),
    ];

    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: featured.length,
        itemBuilder: (ctx, i) {
          final f = featured[i];
          final cat = AppData.getCategoryById(f.cat)!;
          final pkg = cat.packages[f.pkgIdx];
          return StaggeredFadeIn(
            index: i,
            child: GestureDetector(
              onTap: () => _navigateToCategory(cat),
              child: Container(
                width: 160,
                margin: const EdgeInsets.only(right: 14),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.glass,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.border, width: 0.5),
                ),
                child: Stack(
                  children: [
                    if (pkg.tier.isHighlighted)
                      Positioned(
                        top: 0, right: 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            gradient: AppTheme.goldGradient,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text('Popular', style: TextStyle(
                            fontFamily: 'Jost', fontSize: 8,
                            color: Colors.black, fontWeight: FontWeight.w500,
                          )),
                        ),
                      ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(pkg.accentEmoji, style: const TextStyle(fontSize: 22)),
                        const SizedBox(height: 4),
                        Text(f.sub, style: const TextStyle(
                          fontFamily: 'Jost', fontSize: 10,
                          color: AppTheme.textGold, letterSpacing: 0.8,
                        )),
                        Text(pkg.tier.name, style: const TextStyle(
                          fontFamily: 'Cormorant Garamond', fontSize: 18,
                          color: AppTheme.textPrimary,
                        )),
                        const Spacer(),
                        Text(pkg.price, style: const TextStyle(
                          fontFamily: 'Jost', fontSize: 14,
                          fontWeight: FontWeight.w300, color: AppTheme.gold,
                        )),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ── Bottom Navigation ───────────────────────────────────────────────────────
  Widget _buildBottomNav() {
    final items = [
      ('🏠', 'Home'), ('🔍', 'Explore'), ('📋', 'Bookings'), ('👤', 'Profile'),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.darkBase.withOpacity(0.95),
        border: Border(top: BorderSide(color: AppTheme.border, width: 0.5)),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (i) {
            final isActive = i == _currentNavIndex;
            return GestureDetector(
              onTap: () => setState(() => _currentNavIndex = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: isActive ? AppTheme.gold.withOpacity(0.1) : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(items[i].$1, style: TextStyle(
                      fontSize: 20,
                      color: isActive ? null : const Color(0x73FFFFFF),
                    )),
                    const SizedBox(height: 2),
                    Text(items[i].$2, style: TextStyle(
                      fontFamily: 'Jost',
                      fontSize: 10,
                      color: isActive ? AppTheme.gold : AppTheme.textMuted,
                      letterSpacing: 0.3,
                    )),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _HeroSlide {
  final EventCategory eventCategory;   // direct reference — no nullable lookup
  final String imageUrl;
  final String title;
  final String subtitle;
  final String badge;

  // Convenience getter for gradient/colour theming
  String get category => eventCategory.id;

  const _HeroSlide({
    required this.eventCategory,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.badge,
  });
}
