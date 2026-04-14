import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/animated_widgets.dart';
import '../animations/page_transitions.dart';
import 'packages_screen.dart';
import 'detail_screen.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// CategoryScreen — Subcategory selector with parallax hero + package listing
/// Tapping a subcategory → PackagesScreen (filter context)
/// Tapping a package card → DetailScreen directly (no more loop!)
/// ─────────────────────────────────────────────────────────────────────────────

class CategoryScreen extends StatefulWidget {
  final EventCategory category;
  const CategoryScreen({super.key, required this.category});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _entryCtrl;
  late Animation<double> _heroScale;
  final ScrollController _scrollCtrl = ScrollController();
  double _scrollOffset = 0;

  @override
  void initState() {
    super.initState();
    _entryCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();

    _scrollCtrl.addListener(() {
      setState(() => _scrollOffset = _scrollCtrl.offset);
    });

    _heroScale = Tween<double>(begin: 1.1, end: 1.0).animate(
      CurvedAnimation(parent: _entryCtrl, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _entryCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _goToPackages(SubCategory sub) {
    Navigator.push(
      context,
      SlidePageRoute(
        page: PackagesScreen(
          category: widget.category,
          subcategoryName: sub.name,
        ),
      ),
    );
  }

  void _goToDetail(EventPackage pkg) {
    Navigator.push(
      context,
      ScalePageRoute(page: DetailScreen(package: pkg, category: widget.category)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cat = widget.category;
    return Scaffold(
      backgroundColor: AppTheme.darkBase,
      body: CustomScrollView(
        controller: _scrollCtrl,
        slivers: [
          // ── Parallax Hero SliverAppBar ────────────────────────────────────
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: AppTheme.darkBase,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Colors.black38, shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back_ios, color: AppTheme.gold, size: 18),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                cat.name,
                style: const TextStyle(
                  fontFamily: 'Cormorant Garamond',
                  fontSize: 20, fontWeight: FontWeight.w400,
                ),
              ),
              background: AnimatedBuilder(
                animation: _heroScale,
                builder: (ctx, child) => Transform.scale(
                  scale: _heroScale.value,
                  alignment: Alignment.center,
                  child: child,
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Hero photo with parallax — extra height prevents empty edge on scroll
                    ClipRect(
                      child: SizedBox(
                        height: 360,           // taller than the appbar to absorb parallax shift
                        width: double.infinity,
                        child: Transform.translate(
                          offset: Offset(0, -_scrollOffset * 0.3),
                          child: CachedNetworkImage(
                            imageUrl: cat.heroImageUrl,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: 360,
                            errorWidget: (_, __, ___) => Container(
                              decoration: BoxDecoration(
                                gradient: AppTheme.categoryGradient(cat.id),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Dark overlay
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xDD000000), Colors.transparent],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                    // Emoji + occasion count badge
                    Positioned(
                      top: 60, right: 20,
                      child: FadeTransition(
                        opacity: _entryCtrl,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.black38,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppTheme.border, width: 0.5),
                          ),
                          child: Row(
                            children: [
                              Text(cat.emoji, style: const TextStyle(fontSize: 22)),
                              const SizedBox(width: 8),
                              Text(
                                '${cat.subcategories.length} Occasions',
                                style: const TextStyle(
                                  fontFamily: 'Jost', fontSize: 11,
                                  color: AppTheme.textGold, letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Subcategory Horizontal Scroll ─────────────────────────────────
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                  child: Text('Choose Occasion', style: Theme.of(context).textTheme.headlineMedium),
                ),
                SizedBox(
                  height: 170,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: cat.subcategories.length,
                    itemBuilder: (ctx, i) {
                      final sub = cat.subcategories[i];
                      return StaggeredFadeIn(
                        index: i,
                        delayStep: 0.07,
                        child: GestureDetector(
                          onTap: () => _goToPackages(sub),
                          child: _SubcatCard(sub: sub, gradient: AppTheme.categoryGradient(cat.id)),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // ── All Packages — clicking goes DIRECTLY to Detail (no loop) ─────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
              child: Row(
                children: [
                  Text('Our Packages', style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppTheme.glass,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppTheme.border, width: 0.5),
                    ),
                    child: Text(
                      '${cat.packages.length} Plans',
                      style: const TextStyle(fontFamily: 'Jost', fontSize: 11, color: AppTheme.textGold),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) {
                  final pkg = cat.packages[i];
                  return StaggeredFadeIn(
                    index: i,
                    child: _PackageCard(
                      package: pkg,
                      category: cat,
                      onTap: () => _goToDetail(pkg),
                    ),
                  );
                },
                childCount: cat.packages.length,
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}

// ── Subcategory Card — real photo background ───────────────────────────────────
class _SubcatCard extends StatefulWidget {
  final SubCategory sub;
  final LinearGradient gradient;
  const _SubcatCard({required this.sub, required this.gradient});

  @override
  State<_SubcatCard> createState() => _SubcatCardState();
}

class _SubcatCardState extends State<_SubcatCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 150));
    _scale = Tween<double>(begin: 1.0, end: 0.94).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) => _ctrl.reverse(),
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (ctx, child) => Transform.scale(scale: _scale.value, child: child),
        child: Container(
          width: 130,
          margin: const EdgeInsets.only(right: 12),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: AppTheme.darkLayer2,
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: widget.sub.imageUrl,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => Container(
                  decoration: BoxDecoration(gradient: widget.gradient),
                ),
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xCC000000), Color(0x22000000)],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),
              Positioned(
                bottom: 12, left: 12, right: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.sub.emoji, style: const TextStyle(fontSize: 24)),
                    const SizedBox(height: 4),
                    Text(
                      widget.sub.name,
                      maxLines: 2,
                      style: const TextStyle(
                        fontFamily: 'Jost', fontSize: 12,
                        fontWeight: FontWeight.w500, color: Colors.white,
                        shadows: [Shadow(color: Colors.black54, blurRadius: 4)],
                      ),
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

// ── Package Card — image hero + feature chips + direct DetailScreen nav ─────────
class _PackageCard extends StatelessWidget {
  final EventPackage package;
  final EventCategory category;
  final VoidCallback onTap;

  const _PackageCard({
    required this.package, required this.category, required this.onTap,
  });

  Color get _tierAccent => switch (package.tier) {
    PackageTier.basic          => const Color(0xFF90A4AE),
    PackageTier.gold           => AppTheme.gold,
    PackageTier.diamond        => const Color(0xFF80DEEA),
    PackageTier.royalSignature => const Color(0xFFCE93D8),
  };

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppTheme.darkLayer2,
          border: Border.all(
            color: package.tier.isHighlighted ? AppTheme.gold : AppTheme.border,
            width: package.tier.isHighlighted ? 1.0 : 0.5,
          ),
          boxShadow: package.tier.isHighlighted
            ? [BoxShadow(color: AppTheme.gold.withOpacity(0.14), blurRadius: 20, spreadRadius: 1)]
            : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Hero image with overlay badges ──────────────────────────────
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: SizedBox(
                height: 180,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CachedNetworkImage(
                      imageUrl: package.imageUrl,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => Container(
                        decoration: BoxDecoration(gradient: AppTheme.categoryGradient(category.id)),
                      ),
                      errorWidget: (_, __, ___) => Container(
                        decoration: BoxDecoration(gradient: AppTheme.categoryGradient(category.id)),
                      ),
                    ),
                    // Gradient overlay
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xCC000000), Colors.transparent],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                      ),
                    ),
                    // Tier badge — top left
                    Positioned(
                      top: 12, left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: _tierAccent.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: _tierAccent.withOpacity(0.5), width: 0.8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(package.accentEmoji, style: const TextStyle(fontSize: 12)),
                            const SizedBox(width: 5),
                            Text(
                              package.tier.name.toUpperCase(),
                              style: TextStyle(
                                fontFamily: 'Jost', fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: _tierAccent, letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Most Popular badge — top right
                    if (package.tier.isHighlighted)
                      Positioned(
                        top: 12, right: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            gradient: AppTheme.goldGradient,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text('⭐  Most Popular', style: TextStyle(
                            fontFamily: 'Jost', fontSize: 10,
                            fontWeight: FontWeight.w600, color: Colors.black,
                          )),
                        ),
                      ),
                    // Price badge — bottom right
                    Positioned(
                      bottom: 12, right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(package.price,
                          style: const TextStyle(
                            fontFamily: 'Jost', fontSize: 17,
                            fontWeight: FontWeight.w300, color: AppTheme.gold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Details area ────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${package.tier.name} Package',
                    style: const TextStyle(
                      fontFamily: 'Cormorant Garamond', fontSize: 22,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'per event  ·  all inclusive',
                    style: TextStyle(fontFamily: 'Jost', fontSize: 11, color: AppTheme.textMuted),
                  ),
                  const SizedBox(height: 12),
                  // Feature chips (top 3)
                  Wrap(
                    spacing: 6, runSpacing: 6,
                    children: package.features.take(3).map((f) =>
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.glass,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppTheme.border, width: 0.5),
                        ),
                        child: Text('✦  $f',
                          style: const TextStyle(fontFamily: 'Jost', fontSize: 11, color: AppTheme.textPrimary),
                        ),
                      ),
                    ).toList(),
                  ),
                  if (package.features.length > 3)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        '+${package.features.length - 3} more inclusions',
                        style: const TextStyle(fontFamily: 'Jost', fontSize: 11, color: AppTheme.textGold),
                      ),
                    ),
                  const SizedBox(height: 14),
                  GradientButton(
                    label: package.tier == PackageTier.royalSignature
                      ? '👑  Book Royal Experience'
                      : '✦  View Details & Book',
                    onPressed: onTap,
                    outlined: !package.tier.isHighlighted,
                    leadingEmoji: package.tier.isHighlighted ? '✦' : null,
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
