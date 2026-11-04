import 'package:flutter/material.dart';

import '../site_controller.dart';
import '../theme.dart';
import '../widgets/common.dart';

const _steps = [
  ('chat', '01.', 'Consultation', 'We understand your story, style, occasion and inspiration.'),
  ('moodboard', '02.', 'Moodboard & Concept', 'We curate design concepts, gemstones and styling options.'),
  ('pencil', '03.', 'CAD / Sketch Design', 'Your selected design is refined with detailed sketches or 3D renders.'),
  ('diamond', '04.', 'Artisan Crafting', 'Our skilled artisans bring your design to life with precision and care.'),
];

class _Detail {
  const _Detail(this.kicker, this.title, this.lead, this.facts);
  final String kicker, title, lead;
  final List<(String, String)> facts;
}

const _details = [
  _Detail('Step one', 'Consultation',
      'A relaxed conversation, in the studio or on a video call. We get to know you before we draw a single line.', [
    ('What happens', 'We talk about your occasion, outfits, personal style, budget comfort and the story you want the piece to carry.'),
    ('Please bring', "Outfit photos or fabric swatches, pictures you like, and any family jewellery you'd like to reuse."),
    ('Time', 'About 45–60 minutes.'),
    ('You leave with', 'A clear direction and an idea of the timeline for your piece.'),
  ]),
  _Detail('Step two', 'Moodboard & Concept', 'We turn your conversation into a visual direction you can see and react to.', [
    ('What happens', 'We curate inspiration, design concepts, gemstone and metal options, and how each piece pairs with your outfits.'),
    ('You do', "Tell us what you love and what you don't. Your feedback shapes the final concept."),
    ('Time', 'Usually within a week of your consultation.'),
    ('You receive', 'A personal moodboard and a chosen concept to develop.'),
  ]),
  _Detail('Step three', 'CAD / Sketch Design', 'Your concept becomes a precise design — hand sketches, 3D renders, or both.', [
    ('What happens', 'We detail every element: proportions, stone placement, finish and how it sits when worn.'),
    ('You do', "Review the drawings and ask for changes. We refine until you're completely happy."),
    ('Important', 'Nothing is crafted until you approve the final design.'),
    ('You receive', 'Final approved drawings and a confirmed delivery date.'),
  ]),
  _Detail('Step four', 'Artisan Crafting', 'Skilled artisans bring your approved design to life by hand.', [
    ('What happens', 'Stone setting, metalwork, polishing and finishing — with quality checks at every stage.'),
    ('You do', 'Nothing but wait. We share progress updates along the way.'),
    ('Time', 'Usually 3–8 weeks, depending on the piece.'),
    ('You receive', 'Your finished piece, ready for its final fitting.'),
  ]),
];

const _before = _Detail('', 'Book your consultation',
    'It takes about two minutes. Use the form at the bottom of this page or message us on WhatsApp.', [
  ('You do', "Share your name, phone number, a preferred date and the service you're interested in."),
  ('We do', 'Confirm your slot personally on WhatsApp.'),
]);

const _after = _Detail('', 'Fitting, handover & care',
    'We fit and adjust your piece, then hand it over with care guidance so it lasts for generations.', [
  ('You receive', 'Your jewellery, care instructions and styling tips for the day.'),
  ('Always', 'You can come back to us for cleaning, adjustments or your next piece.'),
]);

class ProcessSection extends StatelessWidget {
  const ProcessSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = Bp.isMobile(context);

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
          Positioned(left: -60, top: 10, child: Floral(size: mobile ? 150 : 240, opacity: mobile ? .45 : .75, rotate: .17)),
          Positioned(right: -50, top: 0, child: Floral(size: mobile ? 150 : 240, opacity: mobile ? .45 : .75, mirror: true, rotate: .09)),
          Padding(
            padding: EdgeInsets.symmetric(vertical: mobile ? 84 : 115),
            child: Contained(
              child: Column(
                children: [
                  const SectionHead(
                    title: 'How It Works',
                    eyebrow: 'Our creative process — from first conversation to finished heirloom',
                  ),
                  if (mobile) const _VerticalSteps() else const _HorizontalSteps(),
                  SizedBox(height: mobile ? 64 : 90),
                  const _Journey(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  Overview markers (tap to jump to the detail card)
// ---------------------------------------------------------------------------

class _HorizontalSteps extends StatelessWidget {
  const _HorizontalSteps();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final inset = c.maxWidth * .125;
      return Stack(
        children: [
          Positioned(
            top: 34,
            left: inset,
            right: inset,
            child: const Reveal(slide: false, child: SizedBox(height: 1, child: DashedLine())),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < _steps.length; i++)
                Expanded(
                  child: Reveal(
                    delay: Duration(milliseconds: i * 120),
                    child: _Step(index: i, vertical: false),
                  ),
                ),
            ],
          ),
        ],
      );
    });
  }
}

class _VerticalSteps extends StatelessWidget {
  const _VerticalSteps();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: Stack(
          children: [
            const Positioned(left: 34, top: 34, bottom: 34, child: SizedBox(width: 1, child: DashedLine(vertical: true))),
            Column(
              children: [
                for (var i = 0; i < _steps.length; i++) Reveal(child: _Step(index: i, vertical: true)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.index, required this.vertical});
  final int index;
  final bool vertical;

  @override
  Widget build(BuildContext context) {
    final (icon, no, title, desc) = _steps[index];

    return Semantics(
      link: true,
      label: '$title — see details',
      child: HoverBuilder(
        onTap: () => site.scrollToKey(site.stepKeys[index]),
        builder: (context, hover) {
          final circle = AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: kEase,
            width: 68,
            height: 68,
            transform: Matrix4.translationValues(0, hover ? -4 : 0, 0),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: hover ? AppColors.crimson : AppColors.blushSoft,
              boxShadow: const [BoxShadow(color: AppColors.ivory, spreadRadius: 10)],
            ),
            child: Center(child: Svg(icon, size: 28, color: hover ? AppColors.ivory : AppColors.crimson)),
          );

          final headingStyle = serif(21).copyWith(
            decoration: hover ? TextDecoration.underline : TextDecoration.none,
            decorationThickness: 1,
            decorationColor: AppColors.crimson,
          );
          final heading = Text('$no $title', textAlign: vertical ? TextAlign.start : TextAlign.center, style: headingStyle);
          final text = Text(
            desc,
            textAlign: vertical ? TextAlign.start : TextAlign.center,
            style: sans(14, color: AppColors.inkSoft),
          );

          if (vertical) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 34),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  circle,
                  const SizedBox(width: 22),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [const SizedBox(height: 10), heading, const SizedBox(height: 6), text],
                    ),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                circle,
                const SizedBox(height: 24),
                heading,
                const SizedBox(height: 8),
                ConstrainedBox(constraints: const BoxConstraints(maxWidth: 230), child: text),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  Full journey: every step explained
// ---------------------------------------------------------------------------

class _Journey extends StatelessWidget {
  const _Journey();

  @override
  Widget build(BuildContext context) {
    final mobile = Bp.isMobile(context);
    final markerW = mobile ? 44.0 : 80.0;
    final gap = mobile ? 12.0 : 28.0;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 920),
      child: Column(
        children: [
          Reveal(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 44),
              child: Text(
                'Here is exactly what happens at each step — what we do, what you do, and what you receive.',
                textAlign: TextAlign.center,
                style: serif(22, italic: true, weight: FontWeight.w400, height: 1.4),
              ),
            ),
          ),
          Stack(
            children: [
              Positioned(
                left: markerW / 2,
                top: 40,
                bottom: 40,
                child: Container(width: 1, color: fade(AppColors.goldMuted, .55)),
              ),
              Column(
                children: [
                  Reveal(child: _JourneyCard(detail: _before, marker: 'Before', bookend: true, markerW: markerW, gap: gap)),
                  for (var i = 0; i < _details.length; i++)
                    Reveal(
                      key: site.stepKeys[i],
                      child: _JourneyCard(detail: _details[i], marker: '0${i + 1}', markerW: markerW, gap: gap),
                    ),
                  Reveal(child: _JourneyCard(detail: _after, marker: 'After', bookend: true, markerW: markerW, gap: gap)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 50),
          Reveal(
            child: Column(
              children: [
                Text('Ready to begin with step one?', style: serif(24)),
                const SizedBox(height: 18),
                PillButton(label: 'Book a Private Consultation', onTap: () => site.scrollTo(SiteSection.consultation)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _JourneyCard extends StatelessWidget {
  const _JourneyCard({
    required this.detail,
    required this.marker,
    required this.markerW,
    required this.gap,
    this.bookend = false,
  });

  final _Detail detail;
  final String marker;
  final double markerW, gap;
  final bool bookend;

  @override
  Widget build(BuildContext context) {
    final mobile = Bp.isMobile(context);
    final dot = mobile ? 42.0 : 58.0;

    final markerWidget = Container(
      width: dot,
      height: dot,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bookend ? AppColors.ivory : AppColors.crimson,
        border: bookend ? Border.all(color: AppColors.goldMuted) : null,
        boxShadow: [BoxShadow(color: AppColors.cream, spreadRadius: mobile ? 6 : 8)],
      ),
      child: bookend
          ? Text(marker.toUpperCase(),
              style: sans(mobile ? 9 : 10.5, color: AppColors.crimson, weight: FontWeight.w500, spacing: mobile ? .5 : .8))
          : Text(marker, style: serif(mobile ? 17 : 22, color: AppColors.ivory, italic: true, height: 1)),
    );

    Widget fact((String, String) f) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(f.$1.toUpperCase(), style: sans(11, color: AppColors.crimson, weight: FontWeight.w600, spacing: 2.2)),
            const SizedBox(height: 4),
            Text(f.$2, style: sans(14, color: AppColors.inkSoft)),
          ],
        );

    final facts = mobile
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final f in detail.facts) Padding(padding: const EdgeInsets.only(bottom: 12), child: fact(f)),
            ],
          )
        : Column(
            children: [
              for (var r = 0; r < detail.facts.length; r += 2)
                Padding(
                  padding: EdgeInsets.only(bottom: r + 2 < detail.facts.length ? 16 : 0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: fact(detail.facts[r])),
                      const SizedBox(width: 28),
                      Expanded(child: r + 1 < detail.facts.length ? fact(detail.facts[r + 1]) : const SizedBox()),
                    ],
                  ),
                ),
            ],
          );

    final card = HoverBuilder(
      builder: (context, hover) => AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        width: double.infinity,
        padding: mobile ? const EdgeInsets.fromLTRB(18, 22, 18, 22) : const EdgeInsets.fromLTRB(32, 28, 32, 28),
        decoration: BoxDecoration(
          color: bookend ? fade(Colors.white, 0) : Colors.white,
          borderRadius: BorderRadius.circular(4),
          border: bookend ? null : Border.all(color: const Color(0x66C6A05A)),
          boxShadow: [
            BoxShadow(
              color: hover && !bookend ? const Color(0x735A0D11) : const Color(0x005A0D11),
              blurRadius: 50,
              spreadRadius: -34,
              offset: const Offset(0, 24),
            ),
          ],
        ),
        foregroundDecoration: bookend ? const _DashedBorderDecoration() : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (detail.kicker.isNotEmpty) ...[
              Text(detail.kicker.toUpperCase(),
                  style: sans(11, color: AppColors.goldMuted, spacing: 2.6, weight: FontWeight.w500)),
              const SizedBox(height: 4),
            ],
            Text(detail.title, style: serif(mobile ? 24 : 28, height: 1.15)),
            const SizedBox(height: 8),
            Text(detail.lead, style: sans(15.5)),
            const SizedBox(height: 18),
            if (!bookend) ...[
              const Divider(height: 1, thickness: 1, color: AppColors.line),
              const SizedBox(height: 18),
            ],
            facts,
          ],
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 26),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: markerW,
            child: Padding(padding: EdgeInsets.only(top: mobile ? 18 : 22), child: Center(child: markerWidget)),
          ),
          SizedBox(width: gap),
          Expanded(child: card),
        ],
      ),
    );
  }
}

/// Dashed outline for the Before / After cards.
class _DashedBorderDecoration extends Decoration {
  const _DashedBorderDecoration();

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) => _DashedBorderPainter();
}

class _DashedBorderPainter extends BoxPainter {
  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final size = configuration.size;
    if (size == null) return;
    final rect = (offset & size).deflate(.5);
    final paint = Paint()
      ..color = const Color(0x8CC6A05A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final path = Path()..addRRect(RRect.fromRectAndRadius(rect, const Radius.circular(4)));
    for (final metric in path.computeMetrics()) {
      for (double d = 0; d < metric.length; d += 9) {
        canvas.drawPath(metric.extractPath(d, d + 5), paint);
      }
    }
  }
}
