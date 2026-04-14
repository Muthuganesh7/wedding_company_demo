import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/animated_widgets.dart';
import '../animations/page_transitions.dart';
import 'booking_screen.dart';

/// DetailScreen — Full package detail with Hero image, animated feature list,
/// favorite toggle, and the all-important Book Now CTA.
class DetailScreen extends StatefulWidget {
  final EventPackage package;
  final EventCategory category;

  const DetailScreen({super.key, required this.package, required this.category});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen>
    with SingleTickerProviderStateMixin {
  bool _isFavorited = false;
  bool _showAllFeatures = false;

  late AnimationController _favCtrl;
  late Animation<double> _favScale;

  @override
  void initState() {
    super.initState();
    _favCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _favScale = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.4), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.4, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _favCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() { _favCtrl.dispose(); super.dispose(); }

  void _toggleFav() {
    setState(() => _isFavorited = !_isFavorited);
    _favCtrl.forward(from: 0);
  }

  void _goToBooking() {
    Navigator.push(
      context,
      LuxuryPageRoute(
        page: BookingScreen(
          package: widget.package,
          category: widget.category,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pkg = widget.package;
    final cat = widget.category;
    final visibleFeatures = _showAllFeatures ? pkg.features : pkg.features.take(5).toList();

    return Scaffold(
      backgroundColor: AppTheme.darkBase,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // ── Hero AppBar with gradient background ───────────────────
              SliverAppBar(
                expandedHeight: 280,
                pinned: true,
                backgroundColor: AppTheme.darkBase,
                leading: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black38,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 18),
                  ),
                ),
                actions: [
                  // Animated Favorite button
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: GestureDetector(
                      onTap: _toggleFav,
                      child: ScaleTransition(
                        scale: _favScale,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.black38,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            _isFavorited ? '❤️' : '🤍',
                            style: const TextStyle(fontSize: 20),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Package hero photo
                      CachedNetworkImage(
                        imageUrl: pkg.imageUrl,
                        fit: BoxFit.cover,
                        errorWidget: (_, __, ___) => Container(
                          decoration: BoxDecoration(
                            gradient: AppTheme.categoryGradient(cat.id),
                          ),
                        ),
                      ),
                      // Atmospheric overlay
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xE6000000), Colors.transparent, Color(0x33000000)],
                            stops: [0.0, 0.4, 1.0],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ),
                      // Tier badge + title (bottom-left)
                      Positioned(
                        bottom: 20, left: 20, right: 60,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                              decoration: BoxDecoration(
                                gradient: AppTheme.goldGradient,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text(
                                '${pkg.accentEmoji}  ${pkg.tier.name} Package',
                                style: const TextStyle(
                                  fontFamily: 'Jost', fontSize: 12,
                                  fontWeight: FontWeight.w500, color: Colors.black,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              cat.name,
                              style: const TextStyle(
                                fontFamily: 'Cormorant Garamond',
                                fontSize: 36, fontWeight: FontWeight.w300,
                                color: Colors.white, height: 1.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── Content ───────────────────────────────────────────────
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Price row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                pkg.price,
                                style: const TextStyle(
                                  fontFamily: 'Jost', fontSize: 36,
                                  fontWeight: FontWeight.w300, color: AppTheme.gold,
                                ),
                              ),
                              const Text(
                                'All inclusive · Per event',
                                style: TextStyle(
                                  fontFamily: 'Jost', fontSize: 13,
                                  color: AppTheme.textMuted,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      // Tags row
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Wrap(
                          spacing: 8,
                          children: [
                            _Tag(label: cat.name, color: const Color(0x26D4AF37), textColor: AppTheme.textGold),
                            _Tag(label: pkg.tier.name, color: AppTheme.glass2, textColor: AppTheme.textPrimary),
                            const _Tag(label: 'All Inclusive', color: Color(0x664A2C6E), textColor: Color(0xFFC084FC)),
                          ],
                        ),
                      ),

                      // Divider
                      const Divider(color: AppTheme.border, thickness: 0.5),
                      const SizedBox(height: 16),

                      // What's Included
                      const Text(
                        "What's Included",
                        style: TextStyle(
                          fontFamily: 'Cormorant Garamond',
                          fontSize: 20, color: AppTheme.textGold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Feature list — staggered animation
                      ...visibleFeatures.asMap().entries.map((e) =>
                        FeatureListItem(text: e.value, index: e.key)
                      ),

                      // Show more/less toggle
                      if (pkg.features.length > 5)
                        GestureDetector(
                          onTap: () => setState(() => _showAllFeatures = !_showAllFeatures),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Text(
                                  _showAllFeatures
                                    ? 'Show Less'
                                    : '+ ${pkg.features.length - 5} more inclusions',
                                  style: const TextStyle(
                                    fontFamily: 'Jost', fontSize: 13,
                                    color: AppTheme.gold,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                AnimatedRotation(
                                  turns: _showAllFeatures ? 0.5 : 0,
                                  duration: const Duration(milliseconds: 300),
                                  child: const Icon(Icons.expand_more, color: AppTheme.gold, size: 18),
                                ),
                              ],
                            ),
                          ),
                        ),

                      // Bottom space for the sticky button
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // ── Sticky Book Now Button ──────────────────────────────────────
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.darkBase, AppTheme.darkBase.withOpacity(0)],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
              child: GradientButton(
                label: '✦  Book Now — Reserve Your Date',
                onPressed: _goToBooking,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Small tag chip
class _Tag extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;

  const _Tag({required this.label, required this.color, required this.textColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10, width: 0.5),
      ),
      child: Text(
        label,
        style: TextStyle(fontFamily: 'Jost', fontSize: 11, color: textColor, letterSpacing: 0.5),
      ),
    );
  }
}
