import '../models/models.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// AppData — Static data source for all event categories and packages.
///
/// All images use loremflickr.com which:
///  • Is 100% reliable (15+ year service)
///  • Returns real, thematic photographs from keyword search
///  • lock=N makes each URL deterministic (same image every time)
///  • Works with CachedNetworkImage via HTTP redirect
/// ─────────────────────────────────────────────────────────────────────────────

// Reliable keyword-based image URL — unique per lock number
String _flick(String keywords, {int w = 800, int h = 500, required int lock}) =>
    'https://loremflickr.com/$w/$h/$keywords?lock=$lock';

class AppData {
  static final List<EventCategory> categories = [

    // ── MARRIAGE ──────────────────────────────────────────────────────────────
    EventCategory(
      id: 'marriage',
      name: 'Marriage',
      emoji: '💍',
      heroImageUrl: _flick('wedding,flowers,bride', w: 1200, h: 600, lock: 301),
      subcategories: [
        SubCategory(
          id: 'engagement',
          name: 'Engagement',
          emoji: '💍',
          parentCategory: 'marriage',
          imageUrl: _flick('engagement,ring,couple', lock: 10),
        ),
        SubCategory(
          id: 'mehendi',
          name: 'Mehendi',
          emoji: '🌿',
          parentCategory: 'marriage',
          imageUrl: _flick('mehndi,henna,hands', lock: 11),
        ),
        SubCategory(
          id: 'haldi',
          name: 'Haldi',
          emoji: '🌼',
          parentCategory: 'marriage',
          imageUrl: _flick('turmeric,flowers,traditional', lock: 12),
        ),
        SubCategory(
          id: 'sangeet',
          name: 'Sangeet',
          emoji: '🎶',
          parentCategory: 'marriage',
          imageUrl: _flick('dance,celebration,lights', lock: 13),
        ),
        SubCategory(
          id: 'wedding',
          name: 'Wedding',
          emoji: '💒',
          parentCategory: 'marriage',
          imageUrl: _flick('wedding,bride,ceremony', lock: 14),
        ),
        SubCategory(
          id: 'reception',
          name: 'Reception',
          emoji: '🥂',
          parentCategory: 'marriage',
          imageUrl: _flick('wedding,reception,ballroom', lock: 15),
        ),
      ],
      packages: [
        EventPackage(
          tier: PackageTier.basic,
          price: '₹75,000',
          priceRaw: 75000,
          accentEmoji: '🌸',
          imageUrl: _flick('wedding,floral,decoration', w: 800, h: 600, lock: 20),
          features: [
            'Elegant Floral Arch Decoration',
            'Photography — 4 Hours Coverage',
            'Professional Sound System',
            'Welcome Garlands & Stage Setup',
            'Dedicated Event Coordinator',
          ],
        ),
        EventPackage(
          tier: PackageTier.gold,
          price: '₹2,50,000',
          priceRaw: 250000,
          accentEmoji: '💫',
          imageUrl: _flick('wedding,couple,romantic', w: 800, h: 600, lock: 21),
          features: [
            'Premium Floral Chandelier Setup',
            'Photography + HD Videography',
            'Professional DJ + Live Band',
            'Catering for 200 Guests',
            'Bridal Suite — 2 Nights',
            'Dedicated Event Manager',
            'Custom Printed Invitations',
            'Grand Fireworks Display',
            'Photo Album + USB Drive',
          ],
        ),
        EventPackage(
          tier: PackageTier.diamond,
          price: '₹5,00,000',
          priceRaw: 500000,
          accentEmoji: '💎',
          imageUrl: _flick('luxury,wedding,crystal', w: 800, h: 600, lock: 22),
          features: [
            'Luxury Crystal Chandelier Décor',
            '4K Cinematic Photography & Video',
            'International DJ + Orchestra',
            'Premium Catering for 500 Guests',
            'Bridal Spa & Heritage Suite',
            '2 Dedicated Event Managers',
            'Digital Invites + Gift Hampers',
            'Professional Fireworks Show',
            'Honeymoon Package Included',
            'Same-Day Video Edit',
          ],
        ),
        EventPackage(
          tier: PackageTier.royalSignature,
          price: '₹12,00,000',
          priceRaw: 1200000,
          accentEmoji: '👑',
          imageUrl: _flick('grand,wedding,palace', w: 800, h: 600, lock: 23),
          features: [
            'Bespoke Theme Architecture & Design',
            'Aerial Drone + 8K Photography',
            'Celebrity Entertainment Act',
            'Unlimited 5-Star Catering',
            'Royal Heritage Bridal Suite',
            'Dedicated Team of 10+ Staff',
            'Luxury Vehicle Fleet',
            'International Venue Options',
            'Lifetime Heritage Memory Book',
            'Personal Event Stylist',
            'Post-Wedding Brunch Included',
          ],
        ),
      ],
    ),

    // ── BIRTHDAY ──────────────────────────────────────────────────────────────
    EventCategory(
      id: 'birthday',
      name: 'Birthday',
      emoji: '🎂',
      heroImageUrl: _flick('birthday,cake,celebration', w: 1200, h: 600, lock: 2),
      subcategories: [
        SubCategory(
          id: 'kids-bday',
          name: 'Kids Birthday',
          emoji: '🎈',
          parentCategory: 'birthday',
          imageUrl: _flick('kids,birthday,balloon', lock: 30),
        ),
        SubCategory(
          id: 'theme-bday',
          name: 'Theme Birthday',
          emoji: '🎭',
          parentCategory: 'birthday',
          imageUrl: _flick('theme,party,decoration', lock: 31),
        ),
        SubCategory(
          id: 'adults-party',
          name: 'Adults Party',
          emoji: '🥂',
          parentCategory: 'birthday',
          imageUrl: _flick('party,celebration,adults', lock: 32),
        ),
        SubCategory(
          id: 'surprise',
          name: 'Surprise Party',
          emoji: '🎉',
          parentCategory: 'birthday',
          imageUrl: _flick('surprise,party,confetti', lock: 33),
        ),
      ],
      packages: [
        EventPackage(
          tier: PackageTier.basic,
          price: '₹25,000',
          priceRaw: 25000,
          accentEmoji: '🎈',
          imageUrl: _flick('birthday,balloon,decoration', w: 800, h: 600, lock: 40),
          features: [
            'Balloon Arch & Theme Decoration',
            'Custom Birthday Cake',
            'Basic Photography — 2 Hours',
            'Return Gifts for 20 Guests',
            'Snacks, Juices & Cake Cutting',
          ],
        ),
        EventPackage(
          tier: PackageTier.gold,
          price: '₹75,000',
          priceRaw: 75000,
          accentEmoji: '🎊',
          imageUrl: _flick('birthday,party,cake', w: 800, h: 600, lock: 41),
          features: [
            'Full Theme Decoration Setup',
            'Custom 2-Tier Designer Cake',
            'Photography + Video Coverage',
            'DJ Music & Party Games',
            'Catering for 50 Guests',
            'Personalised Return Gift Boxes',
            'Bouncy Castle / Fun Zone',
          ],
        ),
        EventPackage(
          tier: PackageTier.diamond,
          price: '₹1,50,000',
          priceRaw: 150000,
          accentEmoji: '✨',
          imageUrl: _flick('birthday,luxury,party', w: 800, h: 600, lock: 42),
          features: [
            'Luxury Cinematic Theme Setup',
            'Custom 3-Tier Designer Cake',
            '4K Drone Video Coverage',
            'Live Entertainment Act',
            'Catering for 100 Guests',
            'Premium Return Gift Hampers',
            'Character Appearances',
            'Photo Booth Station',
          ],
        ),
        EventPackage(
          tier: PackageTier.royalSignature,
          price: '₹4,00,000',
          priceRaw: 400000,
          accentEmoji: '🏰',
          imageUrl: _flick('birthday,grand,celebration', w: 800, h: 600, lock: 43),
          features: [
            'Palace-Themed Extravaganza Venue',
            'Celebrity Baker + Custom Cake',
            'Aerial Drone Photography',
            'International Entertainer',
            'Unlimited Gourmet Catering',
            'Luxury Gift Hampers per Guest',
            'Full-Day Event Management',
            'Personalised Memory Film',
          ],
        ),
      ],
    ),

    // ── BABY EVENTS ───────────────────────────────────────────────────────────
    EventCategory(
      id: 'baby',
      name: 'Baby Events',
      emoji: '🍼',
      heroImageUrl: _flick('baby,newborn,cute', w: 1200, h: 600, lock: 3),
      subcategories: [
        SubCategory(
          id: 'baby-shower',
          name: 'Baby Shower',
          emoji: '👶',
          parentCategory: 'baby',
          imageUrl: _flick('baby,shower,party', lock: 50),
        ),
        SubCategory(
          id: 'naming',
          name: 'Naming Ceremony',
          emoji: '📿',
          parentCategory: 'baby',
          imageUrl: _flick('baby,naming,ceremony', lock: 51),
        ),
        SubCategory(
          id: 'first-birthday',
          name: 'First Birthday',
          emoji: '🎂',
          parentCategory: 'baby',
          imageUrl: _flick('baby,birthday,smash,cake', lock: 52),
        ),
        SubCategory(
          id: 'ear-piercing',
          name: 'Ear Piercing',
          emoji: '✨',
          parentCategory: 'baby',
          imageUrl: _flick('baby,cute,accessories', lock: 53),
        ),
      ],
      packages: [
        EventPackage(
          tier: PackageTier.basic,
          price: '₹20,000',
          priceRaw: 20000,
          accentEmoji: '🌸',
          imageUrl: _flick('baby,shower,decoration', w: 800, h: 600, lock: 60),
          features: [
            'Soft Pastel Balloon Decoration',
            'Cake Cutting Setup',
            'Basic Photography — 2 Hours',
            'Light Refreshments',
            'Digital Invitation Cards',
          ],
        ),
        EventPackage(
          tier: PackageTier.gold,
          price: '₹60,000',
          priceRaw: 60000,
          accentEmoji: '🍭',
          imageUrl: _flick('baby,celebration,stars', w: 800, h: 600, lock: 61),
          features: [
            'Dreamy Cloud & Stars Baby Theme',
            'Custom 2D Designer Cake',
            'Photo + Video Full Coverage',
            'DJ with Baby Lullabies Playlist',
            'Catering for 80 Guests',
            'Luxury Baby Gift Hamper',
          ],
        ),
        EventPackage(
          tier: PackageTier.diamond,
          price: '₹1,20,000',
          priceRaw: 120000,
          accentEmoji: '🦋',
          imageUrl: _flick('baby,first,birthday,party', w: 800, h: 600, lock: 62),
          features: [
            'Luxury Cloud-Forest Baby Décor',
            '3-Tier Artisan Designer Cake',
            '4K Cinematic Baby Film',
            'Live Baby Lullaby Band',
            'Full Gourmet Catering',
            'Premium Return Gift Hampers',
            "Baby's First Year Photo Book",
          ],
        ),
        EventPackage(
          tier: PackageTier.royalSignature,
          price: '₹3,00,000',
          priceRaw: 300000,
          accentEmoji: '👑',
          imageUrl: _flick('royal,baby,luxury', w: 800, h: 600, lock: 63),
          features: [
            'Royal Palace Baby Theme Venue',
            'Celebrity Artisan Cake',
            'Aerial + 8K Drone Photography',
            'Professional Live Entertainment',
            'Unlimited Heritage Catering',
            'Luxury Gift Collection per Guest',
            'Heritage Memory Photo Album',
            'Baby Milestone Keepsake Set',
          ],
        ),
      ],
    ),

    // ── TRADITIONAL ───────────────────────────────────────────────────────────
    EventCategory(
      id: 'traditional',
      name: 'Traditional',
      emoji: '🪔',
      heroImageUrl: _flick('indian,traditional,festival', w: 1200, h: 600, lock: 4),
      subcategories: [
        SubCategory(
          id: 'age-attain',
          name: 'Age Attain Ceremony',
          emoji: '🌺',
          parentCategory: 'traditional',
          imageUrl: _flick('india,ritual,flowers', lock: 70),
        ),
        SubCategory(
          id: 'housewarming',
          name: 'Housewarming',
          emoji: '🏠',
          parentCategory: 'traditional',
          imageUrl: _flick('housewarming,home,ceremony', lock: 71),
        ),
        SubCategory(
          id: 'seemantham',
          name: 'Seemantham',
          emoji: '🪔',
          parentCategory: 'traditional',
          imageUrl: _flick('india,traditional,lamp', lock: 72),
        ),
        SubCategory(
          id: 'namakarana',
          name: 'Namakarana',
          emoji: '🌸',
          parentCategory: 'traditional',
          imageUrl: _flick('india,ceremony,blessing', lock: 73),
        ),
      ],
      packages: [
        EventPackage(
          tier: PackageTier.basic,
          price: '₹30,000',
          priceRaw: 30000,
          accentEmoji: '🌺',
          imageUrl: _flick('marigold,flowers,temple', w: 800, h: 600, lock: 80),
          features: [
            'Traditional Marigold Floral Décor',
            'Priest Arrangement',
            'Basic Photography — 3 Hours',
            'Catering for 50 Guests',
            'Traditional Music (Nadaswaram)',
          ],
        ),
        EventPackage(
          tier: PackageTier.gold,
          price: '₹90,000',
          priceRaw: 90000,
          accentEmoji: '🪔',
          imageUrl: _flick('temple,decor,india,lights', w: 800, h: 600, lock: 81),
          features: [
            'Premium Traditional Mandap Setup',
            '2 Senior Priests',
            'Photography + Videography',
            'Catering for 150 Guests',
            'Full Nadaswaram Orchestra',
            'Silk Saree Gift Sets',
          ],
        ),
        EventPackage(
          tier: PackageTier.diamond,
          price: '₹2,00,000',
          priceRaw: 200000,
          accentEmoji: '🏛️',
          imageUrl: _flick('heritage,temple,grand', w: 800, h: 600, lock: 82),
          features: [
            'Grand Heritage Mandap',
            'Chief Priest + Full Team',
            '4K Cinematic Coverage',
            'Catering for 300 Guests',
            'Full Classical Carnatic Orchestra',
            'Premium Silk Gift Collection',
            'Mehendi Artist Included',
          ],
        ),
        EventPackage(
          tier: PackageTier.royalSignature,
          price: '₹5,00,000',
          priceRaw: 500000,
          accentEmoji: '👑',
          imageUrl: _flick('royal,india,palace,ceremony', w: 800, h: 600, lock: 83),
          features: [
            'Royal Heritage Temple Theme',
            'Head Priest + Full Retinue',
            'Aerial + 8K Coverage',
            'Unlimited Traditional Catering',
            'Grand Carnatic Orchestra',
            'Luxury Heritage Gift Sets',
            'Complete Vedic Rituals',
            'Post-Ceremony Grand Celebration',
          ],
        ),
      ],
    ),

    // ── CORPORATE ─────────────────────────────────────────────────────────────
    EventCategory(
      id: 'corporate',
      name: 'Corporate Events',
      emoji: '🏢',
      heroImageUrl: _flick('corporate,event,business', w: 1200, h: 600, lock: 5),
      subcategories: [
        SubCategory(
          id: 'company-opening',
          name: 'Company Opening',
          emoji: '🎊',
          parentCategory: 'corporate',
          imageUrl: _flick('business,opening,celebration', lock: 90),
        ),
        SubCategory(
          id: 'product-launch',
          name: 'Product Launch',
          emoji: '🚀',
          parentCategory: 'corporate',
          imageUrl: _flick('product,launch,stage', lock: 91),
        ),
        SubCategory(
          id: 'annual-events',
          name: 'Annual Events',
          emoji: '🏆',
          parentCategory: 'corporate',
          imageUrl: _flick('awards,corporate,gala', lock: 92),
        ),
        SubCategory(
          id: 'conference',
          name: 'Conference',
          emoji: '🎤',
          parentCategory: 'corporate',
          imageUrl: _flick('conference,meeting,speaker', lock: 93),
        ),
      ],
      packages: [
        EventPackage(
          tier: PackageTier.basic,
          price: '₹1,00,000',
          priceRaw: 100000,
          accentEmoji: '💼',
          imageUrl: _flick('corporate,event,stage', w: 800, h: 600, lock: 100),
          features: [
            'Professional Stage & Podium Setup',
            'AV Equipment & Sound System',
            'Corporate Branded Backdrop',
            'Event Photography — 4 Hours',
            'Light Catering for 100 pax',
          ],
        ),
        EventPackage(
          tier: PackageTier.gold,
          price: '₹3,00,000',
          priceRaw: 300000,
          accentEmoji: '🚀',
          imageUrl: _flick('business,conference,hall', w: 800, h: 600, lock: 101),
          features: [
            'Premium Stage Architecture',
            'Full AV + LED Video Wall',
            'Corporate Brand Identity Setup',
            'Photo + Video Coverage',
            'Catering for 200 Guests',
            'Professional Event Emcee',
            'Press & PR Coverage',
          ],
        ),
        EventPackage(
          tier: PackageTier.diamond,
          price: '₹7,00,000',
          priceRaw: 700000,
          accentEmoji: '🎯',
          imageUrl: _flick('corporate,gala,luxury,dinner', w: 800, h: 600, lock: 102),
          features: [
            'Grand Stage Architecture Design',
            '8K LED Curved Video Wall',
            'Complete Brand Experience',
            '4K Cinematic Coverage',
            'Catering for 500 Guests',
            'Celebrity Emcee Host',
            'International Live Streaming',
            'Full Media Package',
          ],
        ),
        EventPackage(
          tier: PackageTier.royalSignature,
          price: '₹20,00,000',
          priceRaw: 2000000,
          accentEmoji: '🌐',
          imageUrl: _flick('business,luxury,grand,event', w: 800, h: 600, lock: 103),
          features: [
            'Architectural Stage Design',
            'Holographic Display Technology',
            'Complete Brand Ecosystem',
            'International Film Crew',
            'Unlimited 5-Star Catering',
            'Celebrity Host (A-List)',
            'Global Live Stream + Press',
            'All-Channel Media Package',
            'VIP Guest Management',
            'Post-Event Analytics Report',
          ],
        ),
      ],
    ),
  ];

  /// Convenience method to get category by id
  static EventCategory? getCategoryById(String id) {
    try {
      return categories.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }
}
