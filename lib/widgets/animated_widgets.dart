import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_theme.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// Reusable Widgets — Animated glass cards, gradient buttons, shimmer text,
/// staggered list items, ripple tiles, and more.
/// ─────────────────────────────────────────────────────────────────────────────

// ── 1. Glassmorphism Card ─────────────────────────────────────────────────────
// Frosted glass surface with gold border — the backbone of the UI.
// Tap triggers scale-down + scale-up spring animation.
class GlassCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets? padding;
  final double borderRadius;
  final bool highlighted;     // gold border glow for "Most Popular"

  const GlassCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.borderRadius = 20,
    this.highlighted = false,
  });

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      reverseDuration: const Duration(milliseconds: 300),
    );
    // Spring-back scale: press shrinks to 0.96, releases back to 1.0
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.onTap?.call();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnim,
        builder: (ctx, child) => Transform.scale(
          scale: _scaleAnim.value,
          child: child,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: widget.padding ?? const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: widget.highlighted
              ? const Color(0x10D4AF37)   // subtle gold tint
              : AppTheme.glass,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(
              color: widget.highlighted
                ? AppTheme.gold
                : AppTheme.border,
              width: widget.highlighted ? 1.0 : 0.5,
            ),
            // Elevation glow for highlighted cards
            boxShadow: widget.highlighted ? [
              BoxShadow(
                color: AppTheme.gold.withOpacity(0.15),
                blurRadius: 20,
                spreadRadius: 0,
              )
            ] : [],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

// ── 2. Gradient Button ────────────────────────────────────────────────────────
// Full-width gold gradient button with bounce-on-press animation
class GradientButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final String? leadingEmoji;
  final bool outlined;

  const GradientButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.leadingEmoji,
    this.outlined = false,
  });

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      reverseDuration: const Duration(milliseconds: 400),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onPressed(); },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scaleAnim,
        child: widget.outlined
          ? _outlinedButton()
          : _filledButton(),
      ),
    );
  }

  Widget _filledButton() => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 16),
    decoration: BoxDecoration(
      gradient: AppTheme.goldGradient,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: AppTheme.gold.withOpacity(0.3),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.leadingEmoji != null) ...[
          Text(widget.leadingEmoji!, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 8),
        ],
        Text(
          widget.label,
          style: const TextStyle(
            fontFamily: 'Cormorant Garamond',
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.black,
            letterSpacing: 1.0,
          ),
        ),
      ],
    ),
  );

  Widget _outlinedButton() => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 15),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: AppTheme.borderBold, width: 1),
    ),
    child: Center(
      child: Text(
        widget.label,
        style: const TextStyle(
          fontFamily: 'Jost',
          fontSize: 14,
          color: AppTheme.textGold,
          letterSpacing: 0.5,
        ),
      ),
    ),
  );
}

// ── 3. Shimmer Gold Text ──────────────────────────────────────────────────────
// Animated golden shimmer for section headings
class ShimmerText extends StatefulWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;

  const ShimmerText(
    this.text, {
    super.key,
    this.fontSize = 24,
    this.fontWeight = FontWeight.w300,
  });

  @override
  State<ShimmerText> createState() => _ShimmerTextState();
}

class _ShimmerTextState extends State<ShimmerText>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (ctx, _) => ShaderMask(
        shaderCallback: (bounds) => LinearGradient(
          colors: const [
            AppTheme.goldLight,
            Colors.white,
            AppTheme.gold,
            AppTheme.goldDark,
          ],
          stops: const [0.0, 0.4, 0.6, 1.0],
          // Animate the gradient position using the controller value
          begin: Alignment(_ctrl.value * 4 - 2, 0),
          end: Alignment(_ctrl.value * 4, 0),
          tileMode: TileMode.mirror,
        ).createShader(bounds),
        child: Text(
          widget.text,
          style: TextStyle(
            fontFamily: 'Cormorant Garamond',
            fontSize: widget.fontSize,
            fontWeight: widget.fontWeight,
            color: Colors.white,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
    );
  }
}

// ── 4. Staggered Fade-In List Item ────────────────────────────────────────────
// Wraps any child with a staggered fade-in + slide-up animation.
// Pass [index] for the delay offset.
class StaggeredFadeIn extends StatefulWidget {
  final Widget child;
  final int index;
  final double delayStep;  // seconds per index step (default 80ms)

  const StaggeredFadeIn({
    super.key,
    required this.child,
    required this.index,
    this.delayStep = 0.08,
  });

  @override
  State<StaggeredFadeIn> createState() => _StaggeredFadeInState();
}

class _StaggeredFadeInState extends State<StaggeredFadeIn>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fade  = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
      .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    // Delay based on index for stagger effect
    final delay = Duration(milliseconds: (widget.index * widget.delayStep * 1000).round());
    Future.delayed(delay, () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

// ── 5. Category Card (animated grid tile with real photo) ─────────────────────────
class CategoryCard extends StatefulWidget {
  final String name;
  final String emoji;
  final LinearGradient gradient;
  final String imageUrl;          // hero photo for the card
  final VoidCallback onTap;
  final int animIndex;

  const CategoryCard({
    super.key,
    required this.name,
    required this.emoji,
    required this.gradient,
    required this.imageUrl,
    required this.onTap,
    this.animIndex = 0,
  });

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressCtrl;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _pressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      reverseDuration: const Duration(milliseconds: 300),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.93).animate(
      CurvedAnimation(parent: _pressCtrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() { _pressCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return StaggeredFadeIn(
      index: widget.animIndex,
      child: GestureDetector(
        onTapDown: (_) => _pressCtrl.forward(),
        onTapUp: (_) { _pressCtrl.reverse(); widget.onTap(); },
        onTapCancel: () => _pressCtrl.reverse(),
        child: AnimatedBuilder(
          animation: _scaleAnim,
          builder: (_, child) => Transform.scale(
            scale: _scaleAnim.value,
            child: child,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Real photo background
                CachedNetworkImage(
                  imageUrl: widget.imageUrl,
                  fit: BoxFit.cover,
                  errorWidget: (_, __, ___) => Container(
                    decoration: BoxDecoration(gradient: widget.gradient),
                  ),
                ),

                // Branded colour tint overlay
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        widget.gradient.colors.last.withOpacity(0.55),
                        widget.gradient.colors.first.withOpacity(0.25),
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),

                // Dark scrim so text is always readable
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0x99000000), Colors.transparent],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),

                // Shimmer highlight on press
                AnimatedBuilder(
                  animation: _pressCtrl,
                  builder: (_, __) => Opacity(
                    opacity: _pressCtrl.value * 0.14,
                    child: const ColoredBox(color: Colors.white),
                  ),
                ),

                // Emoji + label at bottom centre
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(widget.emoji, style: const TextStyle(fontSize: 22)),
                        const SizedBox(height: 2),
                        Text(
                          widget.name,
                          style: const TextStyle(
                            fontFamily: 'Jost',
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            letterSpacing: 0.3,
                            shadows: [
                              Shadow(color: Colors.black87, blurRadius: 6),
                              Shadow(color: Colors.black54, blurRadius: 2),
                            ],
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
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

// ── 6. Feature List Item ──────────────────────────────────────────────────────
class FeatureListItem extends StatelessWidget {
  final String text;
  final int index;

  const FeatureListItem({super.key, required this.text, required this.index});

  @override
  Widget build(BuildContext context) {
    return StaggeredFadeIn(
      index: index,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppTheme.glass,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.border, width: 0.5),
        ),
        child: Row(
          children: [
            Container(
              width: 8, height: 8,
              decoration: const BoxDecoration(
                color: AppTheme.gold,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  fontFamily: 'Jost',
                  fontSize: 13,
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── 7. Package Tier Badge ──────────────────────────────────────────────────────
class TierBadge extends StatelessWidget {
  final String label;
  final bool golden;

  const TierBadge({super.key, required this.label, this.golden = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        gradient: golden ? AppTheme.goldGradient : null,
        color: golden ? null : AppTheme.glass2,
        borderRadius: BorderRadius.circular(12),
        border: golden ? null : Border.all(color: AppTheme.border, width: 0.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('⭐ ', style: TextStyle(fontSize: 10)),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Jost',
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: golden ? Colors.black : AppTheme.textGold,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

// ── 8. Floating Action Button (animated pulse) ───────────────────────────────
class PulsingFAB extends StatefulWidget {
  final VoidCallback onTap;
  final String emoji;

  const PulsingFAB({super.key, required this.onTap, required this.emoji});

  @override
  State<PulsingFAB> createState() => _PulsingFABState();
}

class _PulsingFABState extends State<PulsingFAB>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _pulse = Tween<double>(begin: 0.0, end: 12.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulse,
      builder: (ctx, child) => Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppTheme.gold.withOpacity(0.4),
              blurRadius: _pulse.value,
              spreadRadius: _pulse.value / 3,
            ),
          ],
        ),
        child: child,
      ),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          width: 56, height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppTheme.goldGradient,
          ),
          child: Center(
            child: Text(widget.emoji, style: const TextStyle(fontSize: 22)),
          ),
        ),
      ),
    );
  }
}
