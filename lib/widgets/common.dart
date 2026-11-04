import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../theme.dart';

/// Centres content at the site's max width with side gutters.
class Contained extends StatelessWidget {
  const Contained({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final pad = Bp.isMobile(context) ? 18.0 : 24.0;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: kMaxWidth + pad * 2),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: pad),
          child: child,
        ),
      ),
    );
  }
}

/// Fades + lifts its child the first time it scrolls into view.
class Reveal extends StatefulWidget {
  const Reveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.slide = true,
  });

  final Widget child;
  final Duration delay;
  final bool slide;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  final Key _key = UniqueKey();
  bool _visible = false;
  Timer? _timer;

  void _onVisibility(VisibilityInfo info) {
    if (_visible || _timer != null || info.visibleFraction < 0.06) return;
    _timer = Timer(widget.delay, () {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: _key,
      onVisibilityChanged: _onVisibility,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: _visible ? 1 : 0),
        duration: const Duration(milliseconds: 900),
        curve: kEase,
        child: widget.child,
        builder: (context, v, child) => Opacity(
          opacity: v,
          child: Transform.translate(
            offset: Offset(0, widget.slide ? (1 - v) * 28 : 0),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Gives a builder its hover state; optional tap handler.
class HoverBuilder extends StatefulWidget {
  const HoverBuilder({super.key, required this.builder, this.onTap});
  final Widget Function(BuildContext context, bool hovered) builder;
  final VoidCallback? onTap;

  @override
  State<HoverBuilder> createState() => _HoverBuilderState();
}

class _HoverBuilderState extends State<HoverBuilder> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: widget.builder(context, _hover),
      ),
    );
  }
}

/// Tinted SVG from assets/svg.
class Svg extends StatelessWidget {
  const Svg(this.name, {super.key, this.size = 24, this.color = AppColors.crimson});
  final String name;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/svg/$name.svg',
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}

/// Hand-drawn line floral, optionally mirrored and rotated.
class Floral extends StatelessWidget {
  const Floral({
    super.key,
    this.name = 'sprig',
    required this.size,
    this.color = AppColors.blush,
    this.opacity = .75,
    this.mirror = false,
    this.rotate = 0,
  });
  final String name;
  final double size;
  final Color color;
  final double opacity;
  final bool mirror;
  final double rotate; // radians

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Opacity(
        opacity: opacity,
        child: Transform(
          alignment: Alignment.center,
          transform: Matrix4.diagonal3Values(mirror ? -1.0 : 1.0, 1.0, 1.0)..rotateZ(rotate),
          child: Svg(name, size: size, color: color),
        ),
      ),
    );
  }
}

class Eyebrow extends StatelessWidget {
  const Eyebrow(this.text, {super.key, this.color = AppColors.inkSoft, this.center = false});
  final String text;
  final Color color;
  final bool center;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      textAlign: center ? TextAlign.center : TextAlign.start,
      style: serif(14, color: color, spacing: 4.4, height: 1.6),
    );
  }
}

class GoldRule extends StatelessWidget {
  const GoldRule({super.key, this.color = AppColors.gold});
  final Color color;
  @override
  Widget build(BuildContext context) => Container(width: 44, height: 1.5, color: color);
}

/// Crimson serif title with an optional italic tail.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.italic, this.center = false, this.color = AppColors.crimson});
  final String title;
  final String? italic;
  final bool center;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final size = (Bp.w(context) * 0.042).clamp(34.0, 52.0);
    return Text.rich(
      TextSpan(children: [
        TextSpan(text: title, style: serif(size, color: color, height: 1.08)),
        if (italic != null)
          TextSpan(
            text: italic,
            style: serif(size, color: color, italic: true, weight: FontWeight.w400, height: 1.08),
          ),
      ]),
      textAlign: center ? TextAlign.center : TextAlign.start,
    );
  }
}

/// Centered heading block: title, eyebrow line, gold rule.
class SectionHead extends StatelessWidget {
  const SectionHead({super.key, required this.title, this.italic, this.eyebrow, this.eyebrowFirst = false});
  final String title;
  final String? italic;
  final String? eyebrow;
  final bool eyebrowFirst;

  @override
  Widget build(BuildContext context) {
    final eb = eyebrow == null ? null : Eyebrow(eyebrow!, center: true);
    return Reveal(
      child: Padding(
        padding: EdgeInsets.only(bottom: Bp.isMobile(context) ? 40 : 56),
        child: Column(
          children: [
            if (eyebrowFirst && eb != null) ...[eb, const SizedBox(height: 10)],
            SectionTitle(title, italic: italic, center: true),
            if (!eyebrowFirst && eb != null) ...[const SizedBox(height: 14), eb],
            const SizedBox(height: 14),
            const GoldRule(),
          ],
        ),
      ),
    );
  }
}

/// Stacked uppercase words with a gold rule (the "Bespoke / Bridal / Timeless" detail).
class SideWords extends StatelessWidget {
  const SideWords(this.words, {super.key, this.color = AppColors.inkSoft, this.size = 14});
  final List<String> words;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final w in words)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(w.toUpperCase(), style: serif(size, color: color, spacing: size * .3, height: 1.4)),
          ),
        const SizedBox(height: 8),
        const GoldRule(),
      ],
    );
  }
}

/// Thin line arrow (→) drawn with a painter.
class ArrowIcon extends StatelessWidget {
  const ArrowIcon({super.key, this.color = AppColors.crimson, this.direction = AxisDirection.right, this.size = 15});
  final Color color;
  final AxisDirection direction;
  final double size;

  @override
  Widget build(BuildContext context) {
    final turns = switch (direction) {
      AxisDirection.right => 0,
      AxisDirection.down => 1,
      AxisDirection.left => 2,
      AxisDirection.up => 3,
    };
    return RotatedBox(
      quarterTurns: turns,
      child: CustomPaint(size: Size(size, size * .6), painter: _ArrowPainter(color)),
    );
  }
}

class _ArrowPainter extends CustomPainter {
  _ArrowPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 1.3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final y = s.height / 2;
    canvas.drawLine(Offset(0, y), Offset(s.width, y), p);
    final head = Path()
      ..moveTo(s.width - s.height * .55, 0)
      ..lineTo(s.width, y)
      ..lineTo(s.width - s.height * .55, s.height);
    canvas.drawPath(head, p);
  }

  @override
  bool shouldRepaint(_ArrowPainter old) => old.color != color;
}

enum PillVariant { primary, ivory, ghostLight }

enum PillSize { small, medium, large }

/// Rounded pill button with hover fill and nudging arrow.
class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    required this.label,
    required this.onTap,
    this.variant = PillVariant.primary,
    this.size = PillSize.medium,
    this.expand = false,
    this.arrow = true,
    this.backArrow = false,
  });

  final String label;
  final VoidCallback onTap;
  final PillVariant variant;
  final PillSize size;
  final bool expand;
  final bool arrow;
  final bool backArrow;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color bgHover, Color fg, Color? border) = switch (variant) {
      PillVariant.primary => (AppColors.crimson, AppColors.crimsonDeep, AppColors.ivory, null),
      PillVariant.ivory => (AppColors.ivory, AppColors.blushSoft, AppColors.crimson, null),
      PillVariant.ghostLight => (const Color(0x00FDFBF7), fade(AppColors.ivory, .1), AppColors.ivory, fade(AppColors.ivory, .4)),
    };
    final (double fs, EdgeInsets pad) = switch (size) {
      PillSize.small => (15.0, const EdgeInsets.symmetric(horizontal: 22, vertical: 10)),
      PillSize.medium => (18.0, const EdgeInsets.symmetric(horizontal: 30, vertical: 14)),
      PillSize.large => (20.0, const EdgeInsets.symmetric(horizontal: 36, vertical: 17)),
    };

    return Semantics(
      button: true,
      label: label,
      child: HoverBuilder(
        onTap: onTap,
        builder: (context, hover) => AnimatedContainer(
          duration: const Duration(milliseconds: 380),
          curve: kEase,
          padding: pad,
          decoration: BoxDecoration(
            color: hover ? bgHover : bg,
            borderRadius: BorderRadius.circular(999),
            border: border == null ? null : Border.all(color: border),
            boxShadow: variant == PillVariant.primary
                ? const [BoxShadow(color: Color(0x66701217), blurRadius: 30, spreadRadius: -14, offset: Offset(0, 10))]
                : null,
          ),
          child: Row(
            mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (backArrow) ...[
                AnimatedSlide(
                  offset: Offset(hover ? -.3 : 0, 0),
                  duration: const Duration(milliseconds: 350),
                  child: ArrowIcon(color: fg, direction: AxisDirection.left),
                ),
                const SizedBox(width: 10),
              ],
              Flexible(child: Text(label, style: serif(fs, color: fg, height: 1.2), textAlign: TextAlign.center)),
              if (arrow && !backArrow) ...[
                const SizedBox(width: 10),
                AnimatedSlide(
                  offset: Offset(hover ? .3 : 0, 0),
                  duration: const Duration(milliseconds: 350),
                  child: ArrowIcon(color: fg),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Text with an animated underline drawn under it.
/// (Uses a scale transform, never a zero-width box, so layout can't break.)
class AnimatedUnderline extends StatelessWidget {
  const AnimatedUnderline({
    super.key,
    required this.child,
    required this.visible,
    this.color = AppColors.crimson,
    this.thickness = 1,
    this.gap = 3,
    this.growFromLeft = true,
  });

  final Widget child;
  final bool visible;
  final Color color;
  final double thickness;
  final double gap;
  final bool growFromLeft;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(padding: EdgeInsets.only(bottom: gap + thickness), child: child),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: thickness,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(end: visible ? 1 : 0),
            duration: const Duration(milliseconds: 400),
            curve: kEase,
            builder: (context, v, line) => Transform(
              alignment: growFromLeft ? Alignment.centerLeft : Alignment.centerRight,
              transform: Matrix4.diagonal3Values(math.max(v, 0.0001), 1.0, 1.0),
              child: line,
            ),
            child: ColoredBox(color: color),
          ),
        ),
      ],
    );
  }
}

/// Italic serif link whose underline retracts on hover.
class UnderlineLink extends StatelessWidget {
  const UnderlineLink(this.label, {super.key, required this.onTap, this.color = AppColors.crimson, this.size = 18});
  final String label;
  final VoidCallback onTap;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      onTap: onTap,
      builder: (context, hover) => AnimatedUnderline(
        visible: !hover,
        color: color,
        gap: 2,
        growFromLeft: false,
        child: Text(label, style: serif(size, color: color, italic: true, height: 1.3)),
      ),
    );
  }
}

/// Dashed gold connector line (horizontal or vertical).
class DashedLine extends StatelessWidget {
  const DashedLine({super.key, this.vertical = false, this.color = AppColors.goldMuted});
  final bool vertical;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: vertical ? const Size(1, double.infinity) : const Size(double.infinity, 1),
      painter: _DashPainter(vertical, color),
    );
  }
}

class _DashPainter extends CustomPainter {
  _DashPainter(this.vertical, this.color);
  final bool vertical;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 1;
    final len = vertical ? size.height : size.width;
    for (double d = 0; d < len; d += 8) {
      final e = math.min(d + 4, len);
      if (vertical) {
        canvas.drawLine(Offset(0, d), Offset(0, e), p);
      } else {
        canvas.drawLine(Offset(d, 0), Offset(e, 0), p);
      }
    }
  }

  @override
  bool shouldRepaint(_DashPainter old) => old.vertical != vertical || old.color != color;
}
