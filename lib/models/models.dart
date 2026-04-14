import 'package:flutter/material.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// Models — Clean data layer for the Wedding & Event Booking platform
/// ─────────────────────────────────────────────────────────────────────────────

// ── Package tier enum ─────────────────────────────────────────────────────────
enum PackageTier { basic, gold, diamond, royalSignature }

extension PackageTierExt on PackageTier {
  String get name => switch (this) {
    PackageTier.basic         => 'Basic',
    PackageTier.gold          => 'Gold',
    PackageTier.diamond       => 'Diamond',
    PackageTier.royalSignature=> 'Royal Signature',
  };
  String get badge => switch (this) {
    PackageTier.basic         => '',
    PackageTier.gold          => 'Most Popular',
    PackageTier.diamond       => 'Premium',
    PackageTier.royalSignature=> 'Ultra Luxury',
  };
  bool get isHighlighted => this == PackageTier.gold;
}

// ── Package model ────────────────────────────────────────────────────────────
class EventPackage {
  final PackageTier tier;
  final String price;         // e.g. "₹2,50,000"
  final int priceRaw;         // raw rupees for calculations
  final List<String> features;
  final String imageUrl;      // hero image for package card
  final String accentEmoji;   // unique emoji per package

  const EventPackage({
    required this.tier,
    required this.price,
    required this.priceRaw,
    required this.features,
    required this.imageUrl,
    required this.accentEmoji,
  });
}

// ── Subcategory model ────────────────────────────────────────────────────────
class SubCategory {
  final String id;
  final String name;
  final String emoji;
  final String parentCategory;
  final String imageUrl;          // subcategory card image

  const SubCategory({
    required this.id,
    required this.name,
    required this.emoji,
    required this.parentCategory,
    required this.imageUrl,
  });
}

// ── Main category model ──────────────────────────────────────────────────────
class EventCategory {
  final String id;
  final String name;
  final String emoji;
  final String heroImageUrl;      // category hero banner
  final List<SubCategory> subcategories;
  final List<EventPackage> packages;

  const EventCategory({
    required this.id,
    required this.name,
    required this.emoji,
    required this.heroImageUrl,
    required this.subcategories,
    required this.packages,
  });
}

// ── Booking model ─────────────────────────────────────────────────────────────
class BookingDetails {
  final String categoryId;
  final String subcategoryId;
  final EventPackage package;
  final String clientName;
  final String phone;
  final String email;
  final DateTime eventDate;
  final TimeOfDay eventTime;
  final String venue;
  final int guestCount;
  final String specialRequests;

  const BookingDetails({
    required this.categoryId,
    required this.subcategoryId,
    required this.package,
    required this.clientName,
    required this.phone,
    required this.email,
    required this.eventDate,
    required this.eventTime,
    required this.venue,
    required this.guestCount,
    required this.specialRequests,
  });

  String get bookingId {
    final now = DateTime.now();
    return 'WEB-${now.year}-${(now.millisecondsSinceEpoch % 90000 + 10000)}';
  }

  int get taxAmount => (package.priceRaw * 0.18).round();
  int get totalAmount => package.priceRaw + taxAmount;

  String formatRupees(int amount) {
    // Format in Indian numbering: 2,50,000
    final s = amount.toString();
    if (s.length <= 3) return '₹$s';
    final last3 = s.substring(s.length - 3);
    final rest = s.substring(0, s.length - 3);
    final formatted = rest.replaceAllMapped(
      RegExp(r'(\d{1,2})(?=(\d{2})+$)'),
      (m) => '${m[1]},',
    );
    return '₹$formatted,$last3';
  }
}
