import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/common.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final w = Bp.w(context);
    final tablet = Bp.isTablet(context);
    final mobile = Bp.isMobile(context);
    final sidePad = math.max(24.0, (w - kMaxWidth) / 2);
    final gutter = mobile ? 18.0 : 24.0;

    final content = Padding(
      padding: tablet
          ? EdgeInsets.fromLTRB(gutter, 90, gutter, 60)
          : EdgeInsets.fromLTRB(sidePad, 96, 56, 96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(child: SectionTitle('More Than a ', italic: 'Jewellery Store')),
          const SizedBox(height: 10),
          Reveal(child: Text('A personal design journey', style: serif(22, italic: true, weight: FontWeight.w400))),
          const SizedBox(height: 28),
          Reveal(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Text.rich(
                TextSpan(children: [
                  TextSpan(text: 'W', style: serif(58, height: .9)),
                  TextSpan(
                    text: "e don't sell from a showcase. Every commission starts with you — your story, your outfits, "
                        "the people you'll be celebrating with — and ends with a piece no one else will ever wear.",
                    style: sans(17, color: AppColors.inkSoft, height: 1.7),
                  ),
                ]),
              ),
            ),
          ),
          const SizedBox(height: 40),
          const Reveal(child: _Compare()),
        ],
      ),
    );

    final image = Reveal(
      slide: false,
      child: _AboutImage(
        height: tablet ? (mobile ? 360 : 460) : 720,
        radius: tablet ? (mobile ? 120 : 180) : 260,
        compact: mobile,
      ),
    );

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.blushSoft, AppColors.cream],
          stops: [0, .55],
        ),
      ),
      child: tablet
          ? Column(
              children: [
                Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 808), child: content)),
                Padding(padding: EdgeInsets.fromLTRB(gutter, 0, gutter, mobile ? 70 : 90), child: image),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 115, child: content),
                Expanded(
                  flex: 100,
                  child: Padding(padding: EdgeInsets.fromLTRB(0, 96, sidePad, 96), child: image),
                ),
              ],
            ),
    );
  }
}

class _Compare extends StatelessWidget {
  const _Compare();

  static const _traditional = [
    'Ready-made designs',
    'Limited customisation',
    'Same collection for everyone',
    'Focus on selling',
    'No personal styling',
    'Trends over your story',
  ];
  static const _bespoke = [
    'Completely personalised designs',
    'Moodboards & concept curation',
    'Designs that reflect your personality',
    'Focus on your story and occasion',
    'Complete styling guidance',
    'Heirloom value, timeless creations',
  ];

  @override
  Widget build(BuildContext context) {
    const left = _CompareCard(title: 'Traditional Jeweller', items: _traditional, muted: true);
    const right = _CompareCard(title: 'Bespoke Design Studio\n(Asmit Makkar)', items: _bespoke, muted: false);

    if (Bp.isMobile(context)) {
      return const Column(children: [left, SizedBox(height: 20), right]);
    }
    return const Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [Expanded(child: left), SizedBox(width: 20), Expanded(child: right)],
    );
  }
}

class _CompareCard extends StatelessWidget {
  const _CompareCard({required this.title, required this.items, required this.muted});
  final String title;
  final List<String> items;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 30),
      decoration: BoxDecoration(
        color: muted ? const Color(0x80FFFFFF) : const Color(0x61E8C2B8),
        borderRadius: BorderRadius.circular(4),
        border: muted ? null : Border.all(color: const Color(0x1F701217)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: serif(22, color: muted ? AppColors.ink : AppColors.crimson, height: 1.2)),
          const SizedBox(height: 16),
          const Divider(height: 1, thickness: 1, color: AppColors.line),
          const SizedBox(height: 12),
          for (final item in items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 7),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 18,
                    height: 18,
                    margin: const EdgeInsets.only(top: 2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: muted ? const Color(0xFFB9B1AD) : AppColors.crimson,
                    ),
                    child: Icon(muted ? Icons.close_rounded : Icons.check_rounded, size: 12, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(item, style: sans(14, color: muted ? AppColors.inkSoft : AppColors.ink, height: 1.55)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _AboutImage extends StatelessWidget {
  const _AboutImage({required this.height, required this.radius, required this.compact});
  final double height;
  final double radius;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final br = BorderRadius.only(
      topLeft: Radius.circular(radius),
      topRight: const Radius.circular(4),
      bottomLeft: const Radius.circular(4),
      bottomRight: const Radius.circular(4),
    );
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: br,
        boxShadow: const [BoxShadow(color: Color(0x803C0E0A), blurRadius: 80, spreadRadius: -40, offset: Offset(0, 40))],
      ),
      child: ClipRRect(
        borderRadius: br,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/design-sketch.jpg',
              fit: BoxFit.cover,
              alignment: const Alignment(.24, .2),
              semanticLabel: 'Designer sketching a bespoke necklace beside polki jewellery and rubies',
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [Color(0xA61E0E08), Color(0x001E0E08)],
                  stops: [0, .5],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: fade(AppColors.ivory, .45)),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(radius - 10),
                    topRight: const Radius.circular(2),
                    bottomLeft: const Radius.circular(2),
                    bottomRight: const Radius.circular(2),
                  ),
                ),
              ),
            ),
            Positioned(
              top: compact ? 28 : 48,
              right: compact ? 24 : 48,
              child: SideWords(
                const ['Your story', 'Our design', 'A timeless piece'],
                color: AppColors.ivory,
                size: compact ? 13 : 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
