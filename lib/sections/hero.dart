import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../site_controller.dart';
import '../theme.dart';
import '../widgets/common.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tablet = Bp.isTablet(context);
    final mobile = Bp.isMobile(context);
    final headerH = tablet ? 76.0 : 92.0;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.ivory, AppColors.cream],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(.7, -.4),
                  radius: .9,
                  colors: [Color(0x59E8C2B8), Color(0x00E8C2B8)],
                ),
              ),
            ),
          ),
          Positioned(
            right: mobile ? -80 : -60,
            top: mobile ? 60 : 80,
            child: Floral(size: mobile ? 220 : 360, opacity: .5, mirror: true, rotate: -.17),
          ),
          Padding(
            padding: EdgeInsets.only(top: headerH + (mobile ? 24 : 40), bottom: mobile ? 56 : 72),
            child: Contained(
              child: tablet
                  ? const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [_HeroCopy(), SizedBox(height: 40), _HeroMedia()],
                    )
                  : const Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(flex: 102, child: _HeroCopy()),
                        SizedBox(width: 48),
                        Expanded(flex: 100, child: _HeroMedia()),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy();

  @override
  Widget build(BuildContext context) {
    final w = Bp.w(context);
    final mobile = Bp.isMobile(context);
    final titleSize = mobile ? (w * .125).clamp(44.0, 64.0) : (w * .074).clamp(54.0, 104.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Reveal(child: Eyebrow('Bespoke Jewellery Design Studio')),
        const SizedBox(height: 18),
        Reveal(
          delay: const Duration(milliseconds: 100),
          child: Text.rich(
            TextSpan(children: [
              TextSpan(
                text: 'Jewels that\ntell your ',
                style: serif(titleSize, height: .98, spacing: -titleSize * .02),
              ),
              TextSpan(
                text: 'story',
                style: serif(titleSize, italic: true, weight: FontWeight.w400, height: .98),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 28),
        Reveal(
          delay: const Duration(milliseconds: 200),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Text.rich(
              TextSpan(children: [
                TextSpan(
                  text: 'Personalised designs. Meaningful craftsmanship. From bridal dreams to heirloom revivals, '
                      'we create jewellery that speaks ',
                  style: sans(mobile ? 16.5 : 18, height: 1.7),
                ),
                TextSpan(text: 'you', style: serif(mobile ? 19 : 21, italic: true, height: 1.2)),
                TextSpan(text: '.', style: sans(mobile ? 16.5 : 18, height: 1.7)),
              ]),
            ),
          ),
        ),
        const SizedBox(height: 36),
        Reveal(
          delay: const Duration(milliseconds: 300),
          child: Wrap(
            spacing: 30,
            runSpacing: 22,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              PillButton(
                label: 'Book a Private Consultation',
                size: PillSize.large,
                expand: mobile,
                onTap: () => site.scrollTo(SiteSection.consultation),
              ),
              UnderlineLink('New here? See how it works', onTap: () => site.scrollTo(SiteSection.process)),
            ],
          ),
        ),
        SizedBox(height: mobile ? 38 : 52),
        const Reveal(delay: Duration(milliseconds: 400), child: _HeroFeatures()),
      ],
    );
  }
}

class _HeroFeatures extends StatelessWidget {
  const _HeroFeatures();

  static const _items = [
    ('diamond', 'Bespoke\nDesigns'),
    ('styling', 'Personal\nStyling'),
    ('heart', 'Heirloom\nRevamp'),
    ('sparkle', 'Fine\nCraftsmanship'),
  ];

  @override
  Widget build(BuildContext context) {
    final mobile = Bp.isMobile(context);
    final itemW = mobile ? (Bp.w(context) - 36 - 18) / 2 : null;
    return Container(
      constraints: const BoxConstraints(maxWidth: 540),
      padding: const EdgeInsets.only(top: 28),
      decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.line))),
      child: Wrap(
        spacing: mobile ? 18 : 30,
        runSpacing: 18,
        children: [
          for (final (icon, label) in _items)
            SizedBox(
              width: itemW,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Svg(icon, size: 26),
                  const SizedBox(width: 10),
                  Text(label, style: sans(13, color: AppColors.inkSoft, height: 1.3)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _HeroMedia extends StatelessWidget {
  const _HeroMedia();

  @override
  Widget build(BuildContext context) {
    final tablet = Bp.isTablet(context);
    final mobile = Bp.isMobile(context);
    final showSide = Bp.isWide(context);

    return LayoutBuilder(builder: (context, c) {
      const sideSpace = 124.0;
      final frameW = math.min(tablet ? c.maxWidth : c.maxWidth - sideSpace, 500.0);
      final frameH = frameW * 1.15;
      final frameLeft = tablet ? (c.maxWidth - frameW) / 2 : c.maxWidth - sideSpace - frameW;

      return Reveal(
        slide: false,
        child: SizedBox(
          width: c.maxWidth,
          height: frameH,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(left: frameLeft, top: 0, width: frameW, height: frameH, child: _ArchFrame(width: frameW)),
              if (showSide)
                const Positioned(
                  right: 0,
                  top: 0,
                  bottom: 0,
                  child: Center(child: SideWords(['Bespoke', 'Bridal', 'Timeless'])),
                ),
              Positioned(
                left: math.max(mobile ? -6.0 : 0.0, frameLeft - 40),
                bottom: mobile ? 26 : 48,
                child: _FloatingBadge(compact: mobile),
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _ArchFrame extends StatelessWidget {
  const _ArchFrame({required this.width});
  final double width;

  @override
  Widget build(BuildContext context) {
    final r = width * .44;
    final radius = BorderRadius.only(
      topLeft: Radius.circular(r),
      topRight: Radius.circular(r),
      bottomLeft: const Radius.circular(6),
      bottomRight: const Radius.circular(6),
    );
    return Container(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: const [
          BoxShadow(color: Color(0x735A0D11), blurRadius: 80, spreadRadius: -40, offset: Offset(0, 40)),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 1.08, end: 1.0),
              duration: const Duration(milliseconds: 1800),
              curve: kEase,
              builder: (context, s, child) => Transform.scale(scale: s, child: child),
              child: Image.asset(
                'assets/images/hero-bride.jpg',
                fit: BoxFit.cover,
                alignment: const Alignment(-.4, -.6),
                semanticLabel: 'Bride wearing a bespoke polki and diamond necklace set',
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: fade(AppColors.ivory, .55)),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(r - 10),
                    topRight: Radius.circular(r - 10),
                    bottomLeft: const Radius.circular(2),
                    bottomRight: const Radius.circular(2),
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

class _FloatingBadge extends StatefulWidget {
  const _FloatingBadge({required this.compact});
  final bool compact;

  @override
  State<_FloatingBadge> createState() => _FloatingBadgeState();
}

class _FloatingBadgeState extends State<_FloatingBadge> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 3))
    ..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final compact = widget.compact;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, -8 * Curves.easeInOut.transform(_c.value)),
        child: child,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: compact ? 16 : 22, vertical: compact ? 12 : 18),
        decoration: BoxDecoration(
          color: AppColors.ivory,
          border: Border.all(color: AppColors.line),
          boxShadow: const [
            BoxShadow(color: Color(0x595A0D11), blurRadius: 40, spreadRadius: -24, offset: Offset(0, 20)),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('01', style: serif(compact ? 30 : 40, color: AppColors.goldMuted, italic: true, height: 1)),
            const SizedBox(width: 14),
            Text(
              'Every piece\nbegins with a\nconversation',
              style: serif(compact ? 13 : 15, height: 1.25),
            ),
          ],
        ),
      ),
    );
  }
}
