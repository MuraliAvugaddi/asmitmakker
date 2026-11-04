import 'package:flutter/material.dart';

import '../config.dart';
import '../site_controller.dart';
import '../theme.dart';
import '../widgets/common.dart';

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final tablet = Bp.isTablet(context);
    final mobile = Bp.isMobile(context);
    final w = Bp.w(context);

    final brand = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 170,
          height: 114,
          child: Image.asset('assets/images/logo-ivory.png', fit: BoxFit.contain, semanticLabel: 'Asmit Makkar'),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 30, top: 2, bottom: 18),
          child: Text('JEWELS SPEAK', style: serif(11, color: AppColors.blush, spacing: 4.2)),
        ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 300),
          child: Text(
            'A bespoke jewellery design studio for brides, families and keepers of stories.',
            style: sans(14, color: fade(AppColors.ivory, .8)),
          ),
        ),
      ],
    );

    final studio = _FooterColumn(title: 'Studio', links: [
      ('About', () => site.scrollTo(SiteSection.about)),
      ('How it Works', () => site.scrollTo(SiteSection.process)),
      ('Portfolio', () => site.scrollTo(SiteSection.portfolio)),
      ('FAQ', () => site.scrollTo(SiteSection.faq)),
    ]);
    final servicesCol = _FooterColumn(title: 'Services', links: [
      ('Bridal Trousseau', () => site.scrollTo(SiteSection.services)),
      ('Heirloom Revamp', () => site.scrollTo(SiteSection.services)),
      ('Silver & Gemstones', () => site.scrollTo(SiteSection.services)),
      ('Consultation', () => site.scrollTo(SiteSection.consultation)),
    ]);
    final follow = _FooterColumn(title: 'Follow', links: [
      ('Instagram', () => openUrl(SiteConfig.instagram)),
      ('WhatsApp', () => openUrl(SiteConfig.whatsappLink())),
    ], icons: const ['instagram', 'whatsapp']);

    Widget grid;
    if (tablet) {
      final colW = mobile ? (w - 36 - 32) / 2 : 200.0;
      grid = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          brand,
          const SizedBox(height: 40),
          Wrap(
            spacing: 32,
            runSpacing: 32,
            children: [
              SizedBox(width: colW, child: studio),
              SizedBox(width: colW, child: servicesCol),
              SizedBox(width: colW, child: follow),
            ],
          ),
        ],
      );
    } else {
      grid = Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 16, child: brand),
          const SizedBox(width: 40),
          Expanded(flex: 10, child: studio),
          Expanded(flex: 10, child: servicesCol),
          Expanded(flex: 10, child: follow),
        ],
      );
    }

    return Container(
      color: AppColors.crimsonDeep,
      child: Column(
        children: [
          Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [fade(AppColors.gold, 0), fade(AppColors.gold, .5), fade(AppColors.gold, 0)]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 80, bottom: 30),
            child: Contained(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  grid,
                  const SizedBox(height: 50),
                  Container(height: 1, color: fade(AppColors.ivory, .12)),
                  const SizedBox(height: 26),
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    runSpacing: 14,
                    spacing: 20,
                    children: [
                      Text(
                        '© ${DateTime.now().year} Asmit Makkar · Jewels Speak. All rights reserved.',
                        style: sans(13, color: fade(AppColors.ivory, .8)),
                      ),
                      HoverBuilder(
                        onTap: () => site.scrollTo(SiteSection.home),
                        builder: (context, hover) {
                          final c = hover ? AppColors.gold : fade(AppColors.ivory, .8);
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('Back to top', style: sans(13, color: c)),
                              const SizedBox(width: 10),
                              ArrowIcon(direction: AxisDirection.up, color: c, size: 13),
                            ],
                          );
                        },
                      ),
                    ],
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

class _FooterColumn extends StatelessWidget {
  const _FooterColumn({required this.title, required this.links, this.icons});
  final String title;
  final List<(String, VoidCallback)> links;
  final List<String>? icons;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title.toUpperCase(), style: serif(15, color: AppColors.gold, spacing: 3.9)),
        const SizedBox(height: 18),
        for (var i = 0; i < links.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: HoverBuilder(
              onTap: links[i].$2,
              builder: (context, hover) {
                final c = hover ? AppColors.ivory : fade(AppColors.ivory, .8);
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icons != null) ...[Svg(icons![i], size: 18, color: c), const SizedBox(width: 10)],
                    Flexible(child: Text(links[i].$1, style: sans(14.5, color: c, height: 1.4))),
                  ],
                );
              },
            ),
          ),
      ],
    );
  }
}
