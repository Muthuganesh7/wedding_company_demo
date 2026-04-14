import 'package:flutter/material.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// Custom Page Transitions — Luxury fade + slide animations
/// Used with Navigator.push(context, LuxuryPageRoute(...))
/// ─────────────────────────────────────────────────────────────────────────────

class LuxuryPageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  LuxuryPageRoute({required this.page})
    : super(
        pageBuilder: (ctx, anim, secondaryAnim) => page,
        transitionDuration: const Duration(milliseconds: 500),
        reverseTransitionDuration: const Duration(milliseconds: 400),
        transitionsBuilder: (ctx, animation, secondaryAnimation, child) {
          // ── Fade + vertical slide (bottom to top, subtle offset) ──
          final slideAnim = Tween<Offset>(
            begin: const Offset(0, 0.06),   // slide up 6% of screen height
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          ));

          final fadeAnim = CurvedAnimation(
            parent: animation,
            curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
          );

          // Fade out the previous screen slightly (parallax feel)
          final exitFade = Tween<double>(begin: 1.0, end: 0.85).animate(
            CurvedAnimation(parent: secondaryAnimation, curve: Curves.easeInOut),
          );

          return FadeTransition(
            opacity: exitFade,
            child: SlideTransition(
              position: slideAnim,
              child: FadeTransition(opacity: fadeAnim, child: child),
            ),
          );
        },
      );
}

/// Horizontal slide transition — used for category → subcategory
class SlidePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;
  final bool fromRight;

  SlidePageRoute({required this.page, this.fromRight = true})
    : super(
        pageBuilder: (ctx, anim, secondaryAnim) => page,
        transitionDuration: const Duration(milliseconds: 450),
        reverseTransitionDuration: const Duration(milliseconds: 350),
        transitionsBuilder: (ctx, animation, secondaryAnimation, child) {
          final begin = Offset(fromRight ? 1.0 : -1.0, 0);
          final slideAnim = Tween<Offset>(begin: begin, end: Offset.zero)
            .animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutQuart,
            ));

          final fadeAnim = CurvedAnimation(
            parent: animation,
            curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
          );

          return SlideTransition(
            position: slideAnim,
            child: FadeTransition(opacity: fadeAnim, child: child),
          );
        },
      );
}

/// Scale + fade — used for dialog-like screens (package detail)
class ScalePageRoute<T> extends PageRouteBuilder<T> {
  final Widget page;

  ScalePageRoute({required this.page})
    : super(
        pageBuilder: (ctx, anim, secondaryAnim) => page,
        transitionDuration: const Duration(milliseconds: 500),
        reverseTransitionDuration: const Duration(milliseconds: 350),
        transitionsBuilder: (ctx, animation, secondaryAnimation, child) {
          final scaleAnim = Tween<double>(begin: 0.92, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          );
          final fadeAnim = CurvedAnimation(
            parent: animation,
            curve: const Interval(0.0, 0.7, curve: Curves.easeOut),
          );

          return ScaleTransition(
            scale: scaleAnim,
            child: FadeTransition(opacity: fadeAnim, child: child),
          );
        },
      );
}
