# Celebra — Premium Wedding & Event Booking Platform

A production-level Flutter application with luxury UI/UX design, rich animations,
and a complete booking flow for weddings, birthdays, baby events, traditional ceremonies,
and corporate events.

---

## Project Structure

```
lib/
├── main.dart                          # App entry point + MaterialApp config
├── theme/
│   └── app_theme.dart                 # Complete luxury theme (colors, typography, components)
├── models/
│   └── models.dart                    # EventCategory, EventPackage, BookingDetails, PackageTier
├── data/
│   └── app_data.dart                  # All static data (categories, packages, pricing)
├── animations/
│   └── page_transitions.dart          # LuxuryPageRoute, SlidePageRoute, ScalePageRoute
├── widgets/
│   └── animated_widgets.dart          # GlassCard, GradientButton, ShimmerText,
│                                      # StaggeredFadeIn, CategoryCard, FeatureListItem,
│                                      # TierBadge, PulsingFAB
└── screens/
    ├── home_screen.dart               # Hero carousel + category grid + featured packages
    ├── category_screen.dart           # Parallax hero + subcategory horizontal scroll
    ├── packages_screen.dart           # Animated package card list with tiers
    ├── detail_screen.dart             # Full detail + Hero animation + Book Now CTA
    └── booking_screen.dart            # 3-step booking form + success screen + confetti
```

---

## Quick Start

```bash
# 1. Create Flutter project and copy these files
flutter create wedding_booking_app
cd wedding_booking_app

# 2. Replace lib/ with the provided files
# 3. Install dependencies
flutter pub get

# 4. Run
flutter run
```

---

## Design System

### Color Palette
| Name         | Hex       | Usage                          |
|-------------|-----------|--------------------------------|
| Gold         | #D4AF37   | Primary accent, CTAs, prices   |
| Gold Light   | #F0D060   | Shimmer gradients              |
| Gold Dark    | #C9A227   | Button shadows                 |
| Purple       | #4A2C6E   | Secondary accent               |
| Purple Light | #7B4FA6   | Tags, highlights               |
| Rose         | #C2185B   | Birthday/party category        |
| Dark Base    | #0A0A0F   | App background                 |
| Dark Layer 2 | #12121C   | Card backgrounds               |
| Glass        | 6% white  | Card surfaces                  |
| Border       | 25% gold  | Card borders                   |

### Typography
- **Display/Headings**: Cormorant Garamond (elegant serif, luxury feel)
- **Body/UI**: Jost (clean geometric sans-serif)

---

## Animation Inventory

### 1. Page Transitions (`page_transitions.dart`)
```dart
// Fade + slide up (standard navigation)
Navigator.push(context, LuxuryPageRoute(page: NextScreen()));

// Horizontal slide (category → packages)
Navigator.push(context, SlidePageRoute(page: PackagesScreen(...)));

// Scale + fade (detail screens, dialog-like)
Navigator.push(context, ScalePageRoute(page: DetailScreen(...)));
```

### 2. Hero Carousel (`home_screen.dart`)
- PageView with auto-advance every 4 seconds
- `animateToPage` with `easeInOutCubic` curve
- Animated dot indicators with width transition (6px → 18px)

### 3. Staggered List Animations (`animated_widgets.dart` → `StaggeredFadeIn`)
```dart
// Wraps any widget with fade + slide-up, delayed by index
StaggeredFadeIn(
  index: i,           // controls the delay (i * 80ms)
  delayStep: 0.08,    // seconds per step
  child: MyCard(),
)
```

### 4. Glass Card Scale (`GlassCard`)
- `GestureDetector` with `onTapDown`/`onTapUp`
- Spring-back to 1.0 with `Curves.easeInOut` + longer reverse duration
- Gold border glow for highlighted (Most Popular) cards

### 5. Shimmer Text (`ShimmerText`)
- `AnimationController` repeating 3s cycle
- `ShaderMask` with animated `LinearGradient` position
- Used on key headings for luxury shimmer effect

### 6. Parallax Hero (`category_screen.dart`)
- `ScrollController` tracks offset
- `Transform.translate` shifts background image at 40% of scroll speed
- Combined with `SliverAppBar.expandedHeight` for natural collapse

### 7. Heartbeat Favorite (`detail_screen.dart`)
- `TweenSequence`: 1.0 → 1.4 → 1.0
- Triggers on tap, resets for re-tap
- Combined with emoji state toggle (🤍 ↔ ❤️)

### 8. Confetti Burst (`booking_screen.dart` → `_ConfettiParticle`)
- 20 particles with randomized position, size, color, rotation
- Each has staggered `Interval` delay on a shared `AnimationController`
- Combined translate Y + rotate + fade out

### 9. Subcat Card Tilt (`category_screen.dart` → `_SubcatCard`)
- 3D `Matrix4` perspective transform on tap
- `setEntry(3, 2, 0.001)` + `rotateZ` for subtle tilt
- Springs back on release

### 10. Step Indicator Animation (`booking_screen.dart`)
- `AnimatedContainer` on each dot: transparent → gold gradient
- Scale + glow shadow on active step
- Connecting lines animate color: border → gold

---

## Package Tiers

| Tier           | Emoji | Badge         | Highlighted |
|---------------|-------|---------------|-------------|
| Basic          | 🌸    | —             | No          |
| Gold           | 💎    | Most Popular  | ✅ Yes      |
| Diamond        | 💎    | Premium       | No          |
| Royal Signature| 🏰    | Ultra Luxury  | No          |

---

## 5 Event Categories

1. **Marriage** — Engagement, Mehendi, Haldi, Sangeet, Wedding, Reception
2. **Birthday** — Kids Birthday, Theme Birthday, Adults Party  
3. **Baby Events** — Baby Shower, Naming Ceremony, First Birthday, Ear Piercing
4. **Traditional** — Age Attain Ceremony, Housewarming, Seemantham
5. **Corporate** — Company Opening, Product Launch, Annual Events

---

## Adding Lottie Animations

Place `.json` Lottie files in `assets/lottie/`. Use:
```dart
import 'package:lottie/lottie.dart';

// Celebration animation on booking success
Lottie.asset('assets/lottie/celebration.json', width: 200, repeat: false)

// Loading animation
Lottie.asset('assets/lottie/loading.json', width: 80, repeat: true)
```

Recommended free Lottie files from lottiefiles.com:
- `celebration.json` — confetti burst
- `fireworks.json` — wedding celebration
- `loading_gold.json` — luxury loading spinner
- `heart.json` — favorite animation
- `checkmark.json` — booking confirmation

---

## Production Checklist

- [ ] Replace gradient backgrounds with real high-quality images
- [ ] Connect to Firebase/Supabase backend for bookings
- [ ] Add push notifications (FCM) for booking confirmations
- [ ] Integrate payment gateway (Razorpay recommended for India)
- [ ] Add image caching with `cached_network_image`
- [ ] Implement proper form validation
- [ ] Add analytics (Firebase Analytics)
- [ ] Test on iOS and Android devices
- [ ] Optimize image assets for performance

---

*Built with Flutter 3.x · Material 3 · Cormorant Garamond + Jost typography*
*Luxury design system inspired by top-tier hospitality brands*
