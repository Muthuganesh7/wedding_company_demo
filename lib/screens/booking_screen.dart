import 'package:flutter/material.dart';
import 'dart:math';
import '../theme/app_theme.dart';
import '../models/models.dart';
import '../widgets/animated_widgets.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// BookingScreen — 3-step booking form with smooth step transitions
/// Step 1: Contact details  |  Step 2: Event details  |  Step 3: Review + Pay
/// ─────────────────────────────────────────────────────────────────────────────

class BookingScreen extends StatefulWidget {
  final EventPackage package;
  final EventCategory category;

  const BookingScreen({super.key, required this.package, required this.category});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int _currentStep = 0;   // 0, 1, 2
  final _pageCtrl = PageController();

  // Form state
  final _nameCtrl    = TextEditingController();
  final _phoneCtrl   = TextEditingController();
  final _emailCtrl   = TextEditingController();
  final _venueCtrl   = TextEditingController();
  final _notesCtrl   = TextEditingController();
  DateTime? _eventDate;
  TimeOfDay? _eventTime;
  int _guests = 200;

  @override
  void dispose() {
    _pageCtrl.dispose();
    _nameCtrl.dispose(); _phoneCtrl.dispose(); _emailCtrl.dispose();
    _venueCtrl.dispose(); _notesCtrl.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < 2) {
      setState(() => _currentStep++);
      _pageCtrl.animateToPage(
        _currentStep,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _confirmBooking() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => BookingSuccessScreen(
          package: widget.package,
          category: widget.category,
        ),
      ),
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    final steps = ['Contact', 'Event', 'Review'];
    return Scaffold(
      backgroundColor: AppTheme.darkBase,
      appBar: AppBar(
        title: const Text('Reserve Your Date'),
        leading: GestureDetector(
          onTap: () => _currentStep > 0
            ? setState(() { _currentStep--; _pageCtrl.previousPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOutCubic); })
            : Navigator.pop(context),
          child: const Padding(
            padding: EdgeInsets.all(8),
            child: Icon(Icons.arrow_back_ios, color: AppTheme.gold, size: 20),
          ),
        ),
      ),
      body: Column(
        children: [
          // ── Package summary bar ───────────────────────────────────────
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: AppTheme.glass,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.border, width: 0.5),
            ),
            child: Row(
              children: [
                Text(widget.package.accentEmoji, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${widget.package.tier.name} · ${widget.category.name}',
                      style: const TextStyle(fontFamily: 'Jost', fontSize: 13),
                    ),
                    Text(widget.package.price, style: const TextStyle(
                      fontFamily: 'Jost', fontSize: 11, color: AppTheme.textGold,
                    )),
                  ],
                ),
              ],
            ),
          ),

          // ── Step indicator ────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: List.generate(steps.length * 2 - 1, (i) {
                if (i.isOdd) {
                  // Connecting line
                  final stepIdx = i ~/ 2;
                  return Expanded(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      height: 0.5,
                      color: stepIdx < _currentStep ? AppTheme.gold : AppTheme.border,
                    ),
                  );
                }
                // Step dot
                final idx = i ~/ 2;
                final isDone   = idx < _currentStep;
                final isActive = idx == _currentStep;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 36, height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: isDone || isActive ? AppTheme.goldGradient : null,
                    color: isDone || isActive ? null : Colors.transparent,
                    border: isDone || isActive
                      ? null
                      : Border.all(color: AppTheme.border, width: 0.5),
                    boxShadow: isActive ? [
                      BoxShadow(color: AppTheme.gold.withOpacity(0.3), blurRadius: 12),
                    ] : [],
                  ),
                  child: Center(
                    child: isDone
                      ? const Icon(Icons.check, color: Colors.black, size: 16)
                      : Text(
                          '${idx + 1}',
                          style: TextStyle(
                            fontFamily: 'Jost',
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: isActive ? Colors.black : AppTheme.textMuted,
                          ),
                        ),
                  ),
                );
              }),
            ),
          ),

          // Step labels
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: steps.asMap().entries.map((e) => Text(
                e.value,
                style: TextStyle(
                  fontFamily: 'Jost',
                  fontSize: 10,
                  color: e.key == _currentStep ? AppTheme.gold : AppTheme.textMuted,
                  letterSpacing: 0.3,
                ),
              )).toList(),
            ),
          ),
          const SizedBox(height: 16),

          // ── Paged form content ────────────────────────────────────────
          Expanded(
            child: PageView(
              controller: _pageCtrl,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _Step1ContactForm(
                  nameCtrl: _nameCtrl, phoneCtrl: _phoneCtrl, emailCtrl: _emailCtrl,
                  onNext: _nextStep,
                ),
                _Step2EventDetails(
                  venueCtrl: _venueCtrl,
                  guests: _guests,
                  eventDate: _eventDate,
                  eventTime: _eventTime,
                  onGuestsChanged: (v) => setState(() => _guests = v),
                  onDatePicked: (d) => setState(() => _eventDate = d),
                  onTimePicked: (t) => setState(() => _eventTime = t),
                  onNext: _nextStep,
                ),
                _Step3Review(
                  package: widget.package,
                  category: widget.category,
                  notesCtrl: _notesCtrl,
                  onConfirm: _confirmBooking,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Step 1: Contact Details ───────────────────────────────────────────────────
class _Step1ContactForm extends StatelessWidget {
  final TextEditingController nameCtrl, phoneCtrl, emailCtrl;
  final VoidCallback onNext;

  const _Step1ContactForm({
    required this.nameCtrl, required this.phoneCtrl,
    required this.emailCtrl, required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _FormField(label: 'Full Name', controller: nameCtrl, hint: 'Enter your full name', icon: '👤'),
          _FormField(label: 'Phone Number', controller: phoneCtrl, hint: '+91 XXXXX XXXXX', icon: '📱', keyboardType: TextInputType.phone),
          _FormField(label: 'Email Address', controller: emailCtrl, hint: 'your@email.com', icon: '✉️', keyboardType: TextInputType.emailAddress),
          const SizedBox(height: 16),
          GradientButton(label: 'Continue  →', onPressed: onNext),
        ],
      ),
    );
  }
}

// ── Step 2: Event Details ─────────────────────────────────────────────────────
class _Step2EventDetails extends StatelessWidget {
  final TextEditingController venueCtrl;
  final int guests;
  final DateTime? eventDate;
  final TimeOfDay? eventTime;
  final ValueChanged<int> onGuestsChanged;
  final ValueChanged<DateTime> onDatePicked;
  final ValueChanged<TimeOfDay> onTimePicked;
  final VoidCallback onNext;

  const _Step2EventDetails({
    required this.venueCtrl, required this.guests, required this.eventDate,
    required this.eventTime, required this.onGuestsChanged,
    required this.onDatePicked, required this.onTimePicked, required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Event date picker
          const Text('EVENT DATE', style: TextStyle(fontFamily: 'Jost', fontSize: 11, color: AppTheme.textGold, letterSpacing: 0.5)),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () async {
              final d = await showDatePicker(
                context: context,
                initialDate: DateTime.now().add(const Duration(days: 30)),
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 730)),
                builder: (ctx, child) => Theme(
                  data: ThemeData.dark().copyWith(colorScheme: const ColorScheme.dark(primary: AppTheme.gold)),
                  child: child!,
                ),
              );
              if (d != null) onDatePicked(d);
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.glass,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.border, width: 0.5),
              ),
              child: Row(
                children: [
                  const Text('📅  ', style: TextStyle(fontSize: 16)),
                  Text(
                    eventDate == null
                      ? 'Select event date'
                      : '${eventDate!.day}/${eventDate!.month}/${eventDate!.year}',
                    style: TextStyle(
                      fontFamily: 'Jost', fontSize: 14,
                      color: eventDate == null ? AppTheme.textMuted : AppTheme.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Venue
          _FormField(label: 'VENUE / LOCATION', controller: venueCtrl, hint: 'City or venue name', icon: '📍'),

          // Guest counter
          const Text('NUMBER OF GUESTS', style: TextStyle(fontFamily: 'Jost', fontSize: 11, color: AppTheme.textGold, letterSpacing: 0.5)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: AppTheme.glass,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.border, width: 0.5),
            ),
            child: Row(
              children: [
                _CounterBtn(icon: '−', onTap: () => onGuestsChanged(max(50, guests - 50))),
                Expanded(
                  child: Text(
                    '$guests guests',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontFamily: 'Jost', fontSize: 18, fontWeight: FontWeight.w300),
                  ),
                ),
                _CounterBtn(icon: '+', onTap: () => onGuestsChanged(min(2000, guests + 50))),
              ],
            ),
          ),
          const SizedBox(height: 20),
          GradientButton(label: 'Continue  →', onPressed: onNext),
        ],
      ),
    );
  }
}

// ── Step 3: Review & Confirm ──────────────────────────────────────────────────
class _Step3Review extends StatelessWidget {
  final EventPackage package;
  final EventCategory category;
  final TextEditingController notesCtrl;
  final VoidCallback onConfirm;

  const _Step3Review({
    required this.package, required this.category,
    required this.notesCtrl, required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    final tax = (package.priceRaw * 0.18).round();
    final total = package.priceRaw + tax;

    String formatINR(int v) {
      final s = v.toString();
      if (s.length <= 3) return '₹$s';
      return '₹${s.replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},')}';
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Summary card
          GlassCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('BOOKING SUMMARY', style: TextStyle(
                  fontFamily: 'Jost', fontSize: 11, color: AppTheme.textMuted, letterSpacing: 0.5,
                )),
                const SizedBox(height: 12),
                Text('${package.tier.name} Package · ${category.name}', style: const TextStyle(
                  fontFamily: 'Cormorant Garamond', fontSize: 22,
                )),
                const SizedBox(height: 4),
                Text(package.price, style: const TextStyle(
                  fontFamily: 'Jost', fontSize: 26,
                  fontWeight: FontWeight.w300, color: AppTheme.gold,
                )),
                const Divider(color: AppTheme.border, thickness: 0.5, height: 20),
                _SummaryRow('Base Package', package.price),
                _SummaryRow('Service Tax (18%)', formatINR(tax)),
                const Divider(color: AppTheme.border, thickness: 0.5, height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total', style: TextStyle(
                      fontFamily: 'Jost', fontSize: 14, color: AppTheme.textGold,
                    )),
                    Text(formatINR(total), style: const TextStyle(
                      fontFamily: 'Jost', fontSize: 18,
                      fontWeight: FontWeight.w500, color: AppTheme.gold,
                    )),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Special requests
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('SPECIAL REQUESTS', style: TextStyle(
              fontFamily: 'Jost', fontSize: 11, color: AppTheme.textGold, letterSpacing: 0.5,
            )),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: notesCtrl,
            maxLines: 3,
            style: const TextStyle(fontFamily: 'Jost', fontSize: 13, color: AppTheme.textPrimary),
            decoration: const InputDecoration(
              hintText: 'Any special arrangements or dietary requirements...',
            ),
          ),
          const SizedBox(height: 20),

          // Confirm button
          GradientButton(
            label: '✦  Confirm Booking',
            onPressed: onConfirm,
          ),
        ],
      ),
    );
  }
}

// ── Booking Success Screen ─────────────────────────────────────────────────────
class BookingSuccessScreen extends StatefulWidget {
  final EventPackage package;
  final EventCategory category;

  const BookingSuccessScreen({super.key, required this.package, required this.category});

  @override
  State<BookingSuccessScreen> createState() => _BookingSuccessScreenState();
}

class _BookingSuccessScreenState extends State<BookingSuccessScreen>
    with TickerProviderStateMixin {
  late AnimationController _bounceCtrl;
  late AnimationController _confettiCtrl;
  late Animation<double> _bounceAnim;
  late Animation<double> _fadeAnim;

  final _bookingId = 'WEB-${DateTime.now().year}-${(Random().nextInt(90000) + 10000)}';

  @override
  void initState() {
    super.initState();
    _bounceCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _confettiCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000));

    _bounceAnim = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.1), weight: 60),
      TweenSequenceItem(tween: Tween(begin: 1.1, end: 0.95), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 0.95, end: 1.0), weight: 20),
    ]).animate(CurvedAnimation(parent: _bounceCtrl, curve: Curves.easeOut));

    _fadeAnim = CurvedAnimation(parent: _bounceCtrl, curve: const Interval(0.3, 1.0));

    Future.delayed(const Duration(milliseconds: 300), () {
      _bounceCtrl.forward();
      _confettiCtrl.forward();
    });
  }

  @override
  void dispose() {
    _bounceCtrl.dispose();
    _confettiCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBase,
      body: Stack(
        children: [
          // Confetti particles
          ...List.generate(20, (i) => _ConfettiParticle(index: i, ctrl: _confettiCtrl)),
          // Main content
          Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Animated ring + emoji
                  ScaleTransition(
                    scale: _bounceAnim,
                    child: Container(
                      width: 110, height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppTheme.gold, width: 1.5),
                        boxShadow: [
                          BoxShadow(color: AppTheme.gold.withOpacity(0.3), blurRadius: 30),
                        ],
                      ),
                      child: const Center(
                        child: Text('🎉', style: TextStyle(fontSize: 48)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),

                  FadeTransition(
                    opacity: _fadeAnim,
                    child: Column(
                      children: [
                        ShimmerText('Booking Confirmed!', fontSize: 34),
                        const SizedBox(height: 12),
                        const Text(
                          'Your celebration is now reserved.\nOur team will contact you within 24 hours.',
                          style: TextStyle(fontFamily: 'Jost', fontSize: 15, color: AppTheme.textMuted, height: 1.6),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          decoration: BoxDecoration(
                            color: AppTheme.glass,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppTheme.border, width: 0.5),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('Booking ID: ', style: TextStyle(fontFamily: 'Jost', fontSize: 13, color: AppTheme.textMuted)),
                              Text(_bookingId, style: const TextStyle(fontFamily: 'Jost', fontSize: 13, color: AppTheme.gold, fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
                        GradientButton(
                          label: 'Back to Home',
                          onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
                        ),
                        const SizedBox(height: 12),
                        GradientButton(
                          label: 'View My Bookings',
                          onPressed: () {},
                          outlined: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Confetti Particle ─────────────────────────────────────────────────────────
class _ConfettiParticle extends StatelessWidget {
  final int index;
  final AnimationController ctrl;
  static final _colors = [AppTheme.gold, AppTheme.rose, AppTheme.purpleLight, AppTheme.goldLight, Colors.pink];
  static final _rng = Random();

  const _ConfettiParticle({required this.index, required this.ctrl});

  @override
  Widget build(BuildContext context) {
    final x = _rng.nextDouble() * MediaQuery.of(context).size.width;
    final startY = -20.0;
    final endY = MediaQuery.of(context).size.height + 20;
    final color = _colors[index % _colors.length];
    final size = 6.0 + _rng.nextDouble() * 6;
    final rotation = _rng.nextDouble() * 4 * pi;

    final delayFrac = (index / 20) * 0.5;
    final interval = Interval(delayFrac, min(delayFrac + 0.5, 1.0), curve: Curves.easeIn);

    final posAnim = Tween<double>(begin: startY, end: endY).animate(
      CurvedAnimation(parent: ctrl, curve: interval),
    );
    final rotAnim = Tween<double>(begin: 0, end: rotation).animate(ctrl);
    final fadeAnim = Tween<double>(begin: 1, end: 0).animate(
      CurvedAnimation(parent: ctrl, curve: Interval(0.7, 1.0)),
    );

    return AnimatedBuilder(
      animation: ctrl,
      builder: (ctx, _) => Positioned(
        left: x,
        top: posAnim.value,
        child: FadeTransition(
          opacity: fadeAnim,
          child: Transform.rotate(
            angle: rotAnim.value,
            child: Container(
              width: size, height: size,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(index.isEven ? size / 2 : 2),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Helper widgets ────────────────────────────────────────────────────────────
class _FormField extends StatelessWidget {
  final String label, hint, icon;
  final TextEditingController controller;
  final TextInputType? keyboardType;

  const _FormField({
    required this.label, required this.hint, required this.icon,
    required this.controller, this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(
            fontFamily: 'Jost', fontSize: 11, color: AppTheme.textGold, letterSpacing: 0.5,
          )),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            keyboardType: keyboardType,
            style: const TextStyle(fontFamily: 'Jost', fontSize: 14, color: AppTheme.textPrimary),
            decoration: InputDecoration(
              hintText: hint,
              prefixText: '$icon  ',
            ),
          ),
        ],
      ),
    );
  }
}

class _CounterBtn extends StatelessWidget {
  final String icon;
  final VoidCallback onTap;
  const _CounterBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36, height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppTheme.gold.withOpacity(0.15),
          border: Border.all(color: AppTheme.borderBold, width: 0.5),
        ),
        child: Center(
          child: Text(icon, style: const TextStyle(color: AppTheme.gold, fontSize: 18)),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label, value;
  const _SummaryRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontFamily: 'Jost', fontSize: 13, color: AppTheme.textMuted)),
          Text(value, style: const TextStyle(fontFamily: 'Jost', fontSize: 13, color: AppTheme.textPrimary)),
        ],
      ),
    );
  }
}
