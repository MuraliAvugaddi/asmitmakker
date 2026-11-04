import 'package:flutter/material.dart';

import '../site_controller.dart';
import '../theme.dart';
import '../widgets/common.dart';

const navItems = <(String, SiteSection)>[
  ('About', SiteSection.about),
  ('Services', SiteSection.services),
  ('How it Works', SiteSection.process),
  ('Portfolio', SiteSection.portfolio),
  ('Testimonials', SiteSection.testimonials),
  ('FAQ', SiteSection.faq),
  ('Contact', SiteSection.consultation),
];

/// Full nav links need ~1180px; below that the menu button is used.
bool useBurgerMenu(BuildContext context) => Bp.w(context) < 1180;

class SiteHeader extends StatelessWidget {
  const SiteHeader({super.key, required this.scrolled});
  final bool scrolled;

  @override
  Widget build(BuildContext context) {
    final tablet = Bp.isTablet(context);
    final burger = useBurgerMenu(context);
    final height = scrolled ? 72.0 : (tablet ? 76.0 : 92.0);

    return ValueListenableBuilder<bool>(
      valueListenable: site.menuOpen,
      builder: (context, open, _) {
        final solid = scrolled || open;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: kEase,
          height: height,
          decoration: BoxDecoration(
            color: open
                ? AppColors.ivory
                : solid
                    ? fade(AppColors.ivory, .97)
                    : fade(AppColors.ivory, 0),
            border: Border(
              bottom: BorderSide(color: scrolled && !open ? AppColors.line : fade(AppColors.line, 0)),
            ),
            boxShadow: [
              BoxShadow(
                color: scrolled && !open ? const Color(0x14701217) : const Color(0x00701217),
                blurRadius: 18,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Contained(
            child: Row(
              children: [
                _Brand(small: scrolled, tablet: tablet),
                const SizedBox(width: 24),
                if (!burger)
                  // scaleDown: the menu shrinks slightly instead of ever overflowing.
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const _NavLinks(),
                            SizedBox(width: Bp.w(context) >= 1320 ? 36 : 24),
                            PillButton(
                              label: 'Book a Consultation',
                              size: PillSize.small,
                              onTap: () => site.scrollTo(SiteSection.consultation),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                else ...[
                  const Spacer(),
                  _Burger(open: open),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand({required this.small, required this.tablet});
  final bool small;
  final bool tablet;

  @override
  Widget build(BuildContext context) {
    // Height budget for logo + tagline; always smaller than the header.
    final boxH = small ? 60.0 : (tablet ? 64.0 : 80.0);
    return Semantics(
      label: 'Asmit Makkar – Jewels Speak, home',
      button: true,
      child: GestureDetector(
        onTap: () => site.scrollTo(SiteSection.home),
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: kEase,
            height: boxH,
            child: FittedBox(
              fit: BoxFit.contain,
              alignment: Alignment.centerLeft,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Fixed size so the layout never jumps while the image loads.
                  SizedBox(
                    width: 120,
                    height: 80,
                    child: Image.asset('assets/images/logo-mark.png', fit: BoxFit.contain, gaplessPlayback: true),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 3.6, top: 1),
                    child: Text('JEWELS SPEAK', style: serif(10, spacing: 3.8, height: 1.1)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLinks extends StatelessWidget {
  const _NavLinks();

  @override
  Widget build(BuildContext context) {
    final gap = Bp.w(context) >= 1320 ? 30.0 : 22.0;
    return ValueListenableBuilder<SiteSection>(
      valueListenable: site.active,
      builder: (context, active, _) => Row(
        children: [
          for (var i = 0; i < navItems.length; i++) ...[
            if (i > 0) SizedBox(width: gap),
            _NavLink(
              label: navItems[i].$1,
              active: active == navItems[i].$2,
              onTap: () => site.scrollTo(navItems[i].$2),
            ),
          ],
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({required this.label, required this.active, required this.onTap, this.size = 16.5});
  final String label;
  final bool active;
  final VoidCallback onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      selected: active,
      child: HoverBuilder(
        onTap: onTap,
        builder: (context, hover) {
          final on = active || hover;
          return AnimatedUnderline(
            visible: on,
            thickness: 1.5,
            gap: 4,
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 300),
              style: serif(size, color: on ? AppColors.crimson : AppColors.ink, height: 1.3),
              child: Text(label, maxLines: 1, softWrap: false),
            ),
          );
        },
      ),
    );
  }
}

class _Burger extends StatelessWidget {
  const _Burger({required this.open});
  final bool open;

  @override
  Widget build(BuildContext context) {
    Widget bar(double top, double turns) => AnimatedPositioned(
          duration: const Duration(milliseconds: 400),
          curve: kEase,
          left: 10,
          right: 10,
          top: top,
          child: AnimatedRotation(
            turns: turns,
            duration: const Duration(milliseconds: 400),
            curve: kEase,
            child: Container(height: 1.5, color: AppColors.crimson),
          ),
        );

    return Semantics(
      button: true,
      label: open ? 'Close menu' : 'Open menu',
      child: GestureDetector(
        onTap: () => site.menuOpen.value = !open,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Stack(
              children: [
                bar(open ? 21 : 17, open ? .125 : 0),
                bar(open ? 21 : 26, open ? -.125 : 0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Full-screen menu for tablet / mobile.
class MobileMenu extends StatelessWidget {
  const MobileMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: site.menuOpen,
      builder: (context, open, _) => Positioned.fill(
        child: IgnorePointer(
          ignoring: !open,
          child: AnimatedOpacity(
            opacity: open ? 1 : 0,
            duration: const Duration(milliseconds: 450),
            curve: kEase,
            child: Container(
              color: AppColors.ivory,
              child: Stack(
                children: [
                  const Positioned(right: -60, bottom: -40, child: Floral(size: 300, opacity: .5, mirror: true)),
                  Center(
                    child: ValueListenableBuilder<SiteSection>(
                      valueListenable: site.active,
                      builder: (context, active, _) => SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(24, 96, 24, 40),
                        child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (var i = 0; i < navItems.length; i++)
                            AnimatedSlide(
                              offset: Offset(0, open ? 0 : .4),
                              duration: Duration(milliseconds: 500 + i * 60),
                              curve: kEase,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 6),
                                child: _NavLink(
                                  label: navItems[i].$1,
                                  size: 32,
                                  active: active == navItems[i].$2,
                                  onTap: () => site.scrollTo(navItems[i].$2),
                                ),
                              ),
                            ),
                          const SizedBox(height: 34),
                          PillButton(
                            label: 'Book a Consultation',
                            onTap: () => site.scrollTo(SiteSection.consultation),
                          ),
                        ],
                      ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
