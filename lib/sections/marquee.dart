import 'dart:async';

import 'package:flutter/material.dart';

import '../theme.dart';

/// Endless crimson ribbon of materials.
class MarqueeStrip extends StatefulWidget {
  const MarqueeStrip({super.key});

  @override
  State<MarqueeStrip> createState() => _MarqueeStripState();
}

class _MarqueeStripState extends State<MarqueeStrip> with SingleTickerProviderStateMixin {
  static const _words = ['Polki', 'Uncut Diamonds', 'Kundan', 'Heirloom Revivals', 'Bridal Trousseau', 'Fine Silver', 'Gemstones'];

  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 38))..repeat();
  final _firstCopy = GlobalKey();
  double _copyWidth = 0;
  Timer? _measureTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
    // Re-measure while web fonts settle so the loop never jumps.
    _measureTimer = Timer.periodic(const Duration(seconds: 2), (_) => _measure());
  }

  void _measure() {
    final ro = _firstCopy.currentContext?.findRenderObject();
    if (ro is RenderBox && ro.hasSize && (ro.size.width - _copyWidth).abs() > .5) {
      setState(() => _copyWidth = ro.size.width);
    }
  }

  @override
  void dispose() {
    _measureTimer?.cancel();
    _c.dispose();
    super.dispose();
  }

  Widget _copy({Key? key}) => Row(
        key: key,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final w in _words) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17),
              child: Text(w, style: serif(20, color: AppColors.ivory, italic: true, weight: FontWeight.w400, height: 1.2)),
            ),
            const Text('✦', style: TextStyle(color: AppColors.gold, fontSize: 11)),
          ],
        ],
      );

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        height: 56,
        color: AppColors.crimson,
        child: ClipRect(
          child: OverflowBox(
            alignment: Alignment.centerLeft,
            minWidth: 0,
            maxWidth: double.infinity,
            child: AnimatedBuilder(
              animation: _c,
              builder: (context, child) => Transform.translate(
                offset: Offset(-_copyWidth * _c.value, 0),
                child: child,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [_copy(key: _firstCopy), _copy(), _copy()],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
