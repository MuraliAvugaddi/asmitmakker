import 'dart:async';

import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/common.dart';

/// ---------------------------------------------------------------
///  REPLACE these with REAL client reviews (with permission)
///  before the site goes live.
/// ---------------------------------------------------------------
const _reviews = [
  (
    '[Client review] — a line about how the first consultation felt, and what it meant to wear a piece designed around her story.',
    'Client Name',
    'Bride · City, Year',
  ),
  (
    '[Client review] — a line about the heirloom that was redesigned, and how the family reacted when they saw it.',
    'Client Name',
    'Heirloom Revamp · City, Year',
  ),
  (
    '[Client review] — a line about the moodboard and CAD process, and the care taken over every detail.',
    'Client Name',
    'Bridal Trousseau · City, Year',
  ),
];

class TestimonialsSection extends StatefulWidget {
  const TestimonialsSection({super.key});

  @override
  State<TestimonialsSection> createState() => _TestimonialsSectionState();
}

class _TestimonialsSectionState extends State<TestimonialsSection> {
  int _i = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _restart();
  }

  void _restart() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 6500), (_) => _go(_i + 1, user: false));
  }

  void _go(int n, {bool user = true}) {
    setState(() => _i = (n + _reviews.length) % _reviews.length);
    if (user) _restart();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mobile = Bp.isMobile(context);
    final (quote, name, meta) = _reviews[_i];
    final quoteSize = (Bp.w(context) * .026).clamp(22.0, 30.0);

    return Container(
      color: AppColors.ivory,
      padding: EdgeInsets.symmetric(vertical: mobile ? 84 : 110),
      child: Contained(
        child: Column(
          children: [
            const SectionHead(title: 'From Our ', italic: 'Brides', eyebrow: 'Kind words', eyebrowFirst: true),
            Reveal(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: GestureDetector(
                  onHorizontalDragEnd: (d) {
                    final v = d.primaryVelocity ?? 0;
                    if (v.abs() > 200) _go(_i + (v < 0 ? 1 : -1));
                  },
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.topCenter,
                    children: [
                      Positioned(
                        top: -8,
                        child: Text('“', style: serif(200, color: fade(AppColors.blush, .6), height: .8)),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 56),
                        child: Column(
                          children: [
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 700),
                              switchInCurve: kEase,
                              switchOutCurve: kEase,
                              transitionBuilder: (child, anim) => FadeTransition(
                                opacity: anim,
                                child: SlideTransition(
                                  position: Tween(begin: const Offset(0, .06), end: Offset.zero).animate(anim),
                                  child: child,
                                ),
                              ),
                              child: Column(
                                key: ValueKey(_i),
                                children: [
                                  Text(
                                    quote,
                                    textAlign: TextAlign.center,
                                    style: serif(quoteSize, color: AppColors.ink, italic: true, weight: FontWeight.w400, height: 1.45),
                                  ),
                                  const SizedBox(height: 28),
                                  Text(name, style: serif(20, weight: FontWeight.w600)),
                                  const SizedBox(height: 2),
                                  Text(meta.toUpperCase(), style: sans(12, color: AppColors.inkSoft, spacing: 2.4)),
                                ],
                              ),
                            ),
                            const SizedBox(height: 40),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _RoundButton(direction: AxisDirection.left, label: 'Previous review', onTap: () => _go(_i - 1)),
                                const SizedBox(width: 22),
                                for (var k = 0; k < _reviews.length; k++)
                                  GestureDetector(
                                    onTap: () => _go(k),
                                    child: MouseRegion(
                                      cursor: SystemMouseCursors.click,
                                      child: AnimatedContainer(
                                        duration: const Duration(milliseconds: 300),
                                        curve: kEase,
                                        margin: const EdgeInsets.symmetric(horizontal: 5),
                                        width: k == _i ? 26 : 8,
                                        height: 8,
                                        decoration: BoxDecoration(
                                          color: k == _i ? AppColors.crimson : AppColors.line,
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                      ),
                                    ),
                                  ),
                                const SizedBox(width: 22),
                                _RoundButton(direction: AxisDirection.right, label: 'Next review', onTap: () => _go(_i + 1)),
                              ],
                            ),
                          ],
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
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.direction, required this.label, required this.onTap});
  final AxisDirection direction;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: HoverBuilder(
        onTap: onTap,
        builder: (context, hover) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: hover ? AppColors.crimson : fade(AppColors.crimson, 0),
            border: Border.all(color: hover ? AppColors.crimson : AppColors.line),
          ),
          child: Center(child: ArrowIcon(direction: direction, color: hover ? AppColors.ivory : AppColors.crimson)),
        ),
      ),
    );
  }
}
