import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/animated_widgets.dart';
import '../animations/page_transitions.dart';
import 'detail_screen.dart';

/// PackagesScreen — Animated package cards with glass UI and tier hierarchy
class PackagesScreen extends StatelessWidget {
  final EventCategory category;
  final String subcategoryName;

  const PackagesScreen({
    super.key,
    required this.category,
    required this.subcategoryName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBase,
      body: CustomScrollView(
        slivers: [
          // ── Hero ────────────────────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            backgroundColor: AppTheme.darkBase,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Padding(
                padding: EdgeInsets.all(8),
                child: Icon(Icons.arrow_back_ios, color: AppTheme.gold, size: 20),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                subcategoryName,
                style: const TextStyle(fontFamily: 'Cormorant Garamond', fontSize: 18),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: AppTheme.categoryGradient(category.id),
                    ),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xCC000000), Colors.transparent],
                        begin: Alignment.bottomCenter, end: Alignment.topCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 56, left: 20,
                    child: Text(
                      'Choose Your Package',
                      style: TextStyle(
                        fontFamily: 'Jost', fontSize: 11,
                        color: Colors.white.withOpacity(0.5), letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Package Cards ─────────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) {
                  final pkg = category.packages[i];
                  return StaggeredFadeIn(
                    index: i,
                    child: _PackageCard(
                      package: pkg,
                      category: category,
                      onTap: () => Navigator.push(
                        context,
                        ScalePageRoute(
                          page: DetailScreen(package: pkg, category: category),
                        ),
                      ),
                    ),
                  );
                },
                childCount: category.packages.length,
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }
}

// ── Package Card ──────────────────────────────────────────────────────────────
class _PackageCard extends StatelessWidget {
  final EventPackage package;
  final EventCategory category;
  final VoidCallback onTap;

  const _PackageCard({
    required this.package, required this.category, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isPopular = package.tier.isHighlighted;
    return GlassCard(
      onTap: onTap,
      highlighted: isPopular,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Popular badge
          if (isPopular)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TierBadge(label: '⭐  Most Popular', golden: true),
            )
          else if (package.tier.badge.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TierBadge(label: package.tier.badge),
            ),

          // Header row: tier info + price
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(package.accentEmoji, style: const TextStyle(fontSize: 28)),
                  const SizedBox(height: 4),
                  Text(
                    package.tier.name.toUpperCase(),
                    style: const TextStyle(
                      fontFamily: 'Jost', fontSize: 10,
                      color: AppTheme.textMuted, letterSpacing: 1.5,
                    ),
                  ),
                  Text(
                    '${package.tier.name} Package',
                    style: const TextStyle(
                      fontFamily: 'Cormorant Garamond', fontSize: 22,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(package.price, style: const TextStyle(
                    fontFamily: 'Jost', fontSize: 24,
                    fontWeight: FontWeight.w300, color: AppTheme.gold,
                  )),
                  const Text('per event', style: TextStyle(
                    fontFamily: 'Jost', fontSize: 11, color: AppTheme.textMuted,
                  )),
                ],
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Features (first 4)
          ...package.features.take(4).map((f) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                const Text('✦ ', style: TextStyle(color: AppTheme.gold, fontSize: 11)),
                Text(f, style: const TextStyle(
                  fontFamily: 'Jost', fontSize: 13, color: AppTheme.textPrimary,
                )),
              ],
            ),
          )),

          if (package.features.length > 4)
            Padding(
              padding: const EdgeInsets.only(top: 2, bottom: 10),
              child: Text(
                '+${package.features.length - 4} more inclusions',
                style: const TextStyle(
                  fontFamily: 'Jost', fontSize: 12, color: AppTheme.textGold,
                ),
              ),
            ),

          const SizedBox(height: 12),

          // CTA
          GradientButton(
            label: 'View Full Details',
            onPressed: onTap,
            outlined: !isPopular,
            leadingEmoji: isPopular ? '✦' : null,
          ),
        ],
      ),
    );
  }
}
