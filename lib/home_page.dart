import 'package:flutter/material.dart';

import 'config.dart';
import 'sections/about.dart';
import 'sections/booking.dart';
import 'sections/faq.dart';
import 'sections/footer.dart';
import 'sections/header.dart';
import 'sections/hero.dart';
import 'sections/marquee.dart';
import 'sections/portfolio.dart';
import 'sections/process.dart';
import 'sections/services.dart';
import 'sections/start.dart';
import 'sections/testimonials.dart';
import 'site_controller.dart';
import 'theme.dart';
import 'widgets/common.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _scrolled = false;
  bool _showFab = false;

  @override
  void initState() {
    super.initState();
    site.scroll.addListener(_onScroll);
  }

  bool _precached = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_precached) return;
    _precached = true;
    for (final a in const [
      'assets/images/logo-mark.png',
      'assets/images/hero-bride.jpg',
      'assets/images/design-sketch.jpg',
      'assets/images/service-bridal.jpg',
      'assets/images/service-heirloom.jpg',
      'assets/images/service-gemstone.jpg',
      'assets/images/detail-necklace.jpg',
      'assets/images/logo-ivory.png',
    ]) {
      precacheImage(AssetImage(a), context);
    }
  }

  @override
  void dispose() {
    site.scroll.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    final o = site.scroll.offset;
    final scrolled = o > 30;
    final fab = o > 600;
    if (scrolled != _scrolled || fab != _showFab) {
      setState(() {
        _scrolled = scrolled;
        _showFab = fab;
      });
    }
    site.updateActive(MediaQuery.sizeOf(context).height);
    final max = site.scroll.position.maxScrollExtent;
    site.progress.value = max > 0 ? (o / max).clamp(0.0, 1.0) : 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: site.scroll,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HeroSection(key: site.keys[SiteSection.home]),
                const MarqueeStrip(),
                const StartSection(),
                AboutSection(key: site.keys[SiteSection.about]),
                ServicesSection(key: site.keys[SiteSection.services]),
                ProcessSection(key: site.keys[SiteSection.process]),
                PortfolioSection(key: site.keys[SiteSection.portfolio]),
                TestimonialsSection(key: site.keys[SiteSection.testimonials]),
                FaqSection(key: site.keys[SiteSection.faq]),
                BookingSection(key: site.keys[SiteSection.consultation]),
                const SiteFooter(),
              ],
            ),
          ),
          if (useBurgerMenu(context)) const MobileMenu(),
          Positioned(top: 0, left: 0, right: 0, child: SiteHeader(scrolled: _scrolled)),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: ValueListenableBuilder<double>(
                valueListenable: site.progress,
                builder: (context, v, _) => Transform(
                  alignment: Alignment.centerLeft,
                  transform: Matrix4.diagonal3Values(v < 0.0001 ? 0.0001 : v, 1.0, 1.0),
                  child: Container(height: 2, color: AppColors.gold),
                ),
              ),
            ),
          ),
          Positioned(
            right: 22,
            bottom: 22,
            child: AnimatedScale(
              scale: _showFab ? 1 : 0,
              duration: const Duration(milliseconds: 500),
              curve: kEase,
              child: const _WhatsAppFab(),
            ),
          ),
        ],
      ),
    );
  }
}

class _WhatsAppFab extends StatelessWidget {
  const _WhatsAppFab();

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Chat on WhatsApp',
      child: HoverBuilder(
        onTap: () => openUrl(SiteConfig.whatsappLink()),
        builder: (context, hover) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: hover ? AppColors.crimsonDeep : AppColors.crimson,
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(color: Color(0x995A0D11), blurRadius: 30, spreadRadius: -10, offset: Offset(0, 14)),
            ],
          ),
          child: const Center(child: Svg('whatsapp', size: 24, color: AppColors.ivory)),
        ),
      ),
    );
  }
}
