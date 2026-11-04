import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/common.dart';

class _Work {
  const _Work(this.image, this.title, this.category, this.alt, {this.alignment = Alignment.center});
  final String image, title, category, alt;
  final Alignment alignment;
}

const _works = [
  _Work('assets/images/hero-bride.jpg', 'The Rani Haar Set', 'Bridal', 'Polki bridal necklace set with maang tikka',
      alignment: Alignment(-.2, 0)),
  _Work('assets/images/service-heirloom.jpg', "Grandmother's Jhumkas, Reimagined", 'Heirloom', 'Redesigned ruby and pearl heirloom jhumkas'),
  _Work('assets/images/service-gemstone.jpg', 'Ruby Teardrops', 'Gemstone', 'Ruby drop earrings with pearl clusters'),
  _Work('assets/images/design-sketch.jpg', 'From Sketch to Heirloom', 'Heirloom', 'Hand sketch of a bespoke necklace in progress'),
  _Work('assets/images/service-bridal.jpg', 'The Crimson Trousseau', 'Bridal', 'Bride in crimson with curated jewellery'),
  _Work('assets/images/detail-necklace.jpg', 'Polki Chandbalis', 'Gemstone', 'Close-up of polki chandbali earrings with pearl drops',
      alignment: Alignment(-.4, -.1)),
];

const _filters = ['All', 'Bridal', 'Heirloom', 'Gemstone'];

class PortfolioSection extends StatefulWidget {
  const PortfolioSection({super.key});

  @override
  State<PortfolioSection> createState() => _PortfolioSectionState();
}

class _PortfolioSectionState extends State<PortfolioSection> {
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final mobile = Bp.isMobile(context);
    final tablet = Bp.isTablet(context);

    final heading = Reveal(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Eyebrow('Selected commissions'),
          const SizedBox(height: 4),
          const SectionTitle('The ', italic: 'Portfolio'),
          SizedBox(height: tablet ? 20 : 0),
        ],
      ),
    );

    final filters = Reveal(
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          for (final f in _filters)
            _FilterPill(label: f, active: f == _filter, onTap: () => setState(() => _filter = f)),
        ],
      ),
    );

    return Container(
      color: AppColors.cream,
      padding: EdgeInsets.symmetric(vertical: mobile ? 84 : 110),
      child: Contained(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (tablet)
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [heading, filters])
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [heading, filters],
              ),
            const SizedBox(height: 40),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 450),
              switchInCurve: kEase,
              transitionBuilder: (child, anim) => FadeTransition(
                opacity: anim,
                child: ScaleTransition(scale: Tween(begin: .98, end: 1.0).animate(anim), child: child),
              ),
              child: KeyedSubtree(key: ValueKey('$_filter-$tablet-$mobile'), child: _grid(mobile, tablet)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _grid(bool mobile, bool tablet) {
    // Editorial mosaic for "All" on desktop: tall | 3 small / wide + small
    if (_filter == 'All' && !tablet) {
      const g = 16.0;
      return SizedBox(
        height: 260 * 2 + g,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: _Tile(_works[0])),
            const SizedBox(width: g),
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: _Tile(_works[1])),
                        const SizedBox(width: g),
                        Expanded(child: _Tile(_works[2])),
                        const SizedBox(width: g),
                        Expanded(child: _Tile(_works[4])),
                      ],
                    ),
                  ),
                  const SizedBox(height: g),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(flex: 2, child: _Tile(_works[3])),
                        const SizedBox(width: g),
                        Expanded(child: _Tile(_works[5])),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    final shown = _filter == 'All' ? _works : _works.where((w) => w.category == _filter).toList();
    final cols = tablet ? 2 : 3;
    final gap = mobile ? 10.0 : 16.0;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: shown.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols,
        mainAxisSpacing: gap,
        crossAxisSpacing: gap,
        childAspectRatio: mobile ? .85 : 1.15,
      ),
      itemBuilder: (context, i) => _Tile(shown[i], alwaysShowCaption: mobile),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({required this.label, required this.active, required this.onTap});
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: active,
      button: true,
      child: HoverBuilder(
        onTap: onTap,
        builder: (context, hover) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: kEase,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
          decoration: BoxDecoration(
            color: active ? AppColors.crimson : fade(AppColors.crimson, 0),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: active || hover ? AppColors.crimson : AppColors.line),
          ),
          child: Text(
            label,
            style: sans(13,
                spacing: 1,
                height: 1.3,
                color: active
                    ? AppColors.ivory
                    : hover
                        ? AppColors.crimson
                        : AppColors.inkSoft),
          ),
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile(this.work, {this.alwaysShowCaption = false});
  final _Work work;
  final bool alwaysShowCaption;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      onTap: () => _openLightbox(context, work),
      builder: (context, hover) {
        final show = hover || alwaysShowCaption;
        return ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: Stack(
            fit: StackFit.expand,
            children: [
              const ColoredBox(color: AppColors.cream2),
              AnimatedScale(
                scale: hover ? 1.06 : 1,
                duration: const Duration(milliseconds: 1200),
                curve: kEase,
                child: Image.asset(work.image, fit: BoxFit.cover, alignment: work.alignment, semanticLabel: work.alt),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: AnimatedOpacity(
                  opacity: show ? 1 : 0,
                  duration: const Duration(milliseconds: 500),
                  curve: kEase,
                  child: AnimatedSlide(
                    offset: Offset(0, show ? 0 : .12),
                    duration: const Duration(milliseconds: 500),
                    curve: kEase,
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.fromLTRB(alwaysShowCaption ? 14 : 20, 44, 20, alwaysShowCaption ? 12 : 18),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x0028080A), Color(0xBF28080A)],
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(work.category.toUpperCase(),
                              style: sans(10.5, color: AppColors.blush, spacing: 2.5, height: 1.4)),
                          const SizedBox(height: 4),
                          Text(work.title, style: serif(alwaysShowCaption ? 16 : 20, color: AppColors.ivory, height: 1.2)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

void _openLightbox(BuildContext context, _Work work) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close',
    barrierColor: const Color(0xEB190608),
    transitionDuration: const Duration(milliseconds: 350),
    transitionBuilder: (context, anim, a2, child) => FadeTransition(opacity: anim, child: child),
    pageBuilder: (context, a1, a2) {
      final size = MediaQuery.sizeOf(context);
      return Material(
        type: MaterialType.transparency,
        child: Stack(
          children: [
            Positioned.fill(child: GestureDetector(onTap: () => Navigator.of(context).pop())),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: math.min(900.0, size.width * .9), maxHeight: size.height * .76),
                      child: InteractiveViewer(child: Image.asset(work.image, fit: BoxFit.contain, semanticLabel: work.alt)),
                    ),
                    const SizedBox(height: 16),
                    Text(work.title, textAlign: TextAlign.center, style: serif(22, color: AppColors.ivory, italic: true)),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 14,
              right: 18,
              child: IconButton(
                tooltip: 'Close',
                iconSize: 32,
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close, color: AppColors.ivory),
              ),
            ),
          ],
        ),
      );
    },
  );
}
