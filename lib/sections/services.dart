import 'package:flutter/material.dart';

import '../site_controller.dart';
import '../theme.dart';
import '../widgets/common.dart';

class ServiceInfo {
  const ServiceInfo({
    required this.numeral,
    required this.eyebrow,
    required this.title,
    required this.short,
    required this.long,
    required this.points,
    required this.image,
    required this.formValue,
    required this.bestFor,
    required this.time,
    required this.steps,
    required this.chooseIf,
    required this.whatWeDo,
    required this.bring,
    required this.bookLabel,
  });
  final String numeral, eyebrow, title, short, long, image, formValue;
  final String bestFor, time, chooseIf, whatWeDo, bring, bookLabel;
  final List<String> points, steps;
}

const services = [
  ServiceInfo(
    numeral: 'I.',
    eyebrow: 'Service I',
    title: 'Bridal Trousseau Styling',
    short: 'Complete bridal jewellery curation to match your personality, outfits and wedding story — from mehendi to reception.',
    long: 'Your wedding is a series of moments, each with its own outfit and mood. We map every function and design or curate '
        'jewellery that carries one story from the first ritual to the last dance.',
    points: ['Function-by-function jewellery plan', 'Outfit and neckline matching', 'Bespoke bridal set design', 'Coordinated pieces for family members'],
    image: 'assets/images/service-bridal.jpg',
    formValue: 'Bridal Trousseau Styling',
    bestFor: 'Brides planning jewellery for every wedding function',
    time: 'Start 3–4 months before the wedding',
    steps: ['Share your function list, outfits and dates', 'We plan a look for each function', 'Approve the moodboard and designs', 'Artisans craft; final fitting before the wedding'],
    chooseIf: "You're getting married and want every function's jewellery planned as one story.",
    whatWeDo: 'Map each function and outfit, then design or curate a complete coordinated set.',
    bring: 'Outfit photos or swatches, your function list and the wedding dates.',
    bookLabel: 'Book bridal styling',
  ),
  ServiceInfo(
    numeral: 'II.',
    eyebrow: 'Service II',
    title: 'Heirloom Revamping & Redesign',
    short: 'Give new life to your family jewellery with modern, meaningful and wearable designs — keeping the memory, changing the form.',
    long: "The stones your grandmother wore deserve to be worn again. We study the metal, gems and sentiment behind each piece "
        "and redesign it into something you'll reach for.",
    points: ['Assessment of stones and metal', 'Redesign concepts that honour the original', 'Resetting, restringing and refinishing', 'Splitting one heirloom across siblings'],
    image: 'assets/images/service-heirloom.jpg',
    formValue: 'Heirloom Revamping & Redesign',
    bestFor: 'Families with jewellery that sits unworn in the locker',
    time: 'Around 4–8 weeks after design approval',
    steps: ['Bring the jewellery (or clear photos) and its story', 'We assess the stones and metal', 'Approve a redesign that keeps what matters', 'Artisans rework it into your new piece'],
    chooseIf: "You have family jewellery you love but don't wear, or want to divide among family.",
    whatWeDo: 'Study your stones and metal, then redesign them into a modern, wearable piece.',
    bring: 'The jewellery itself (or clear photos) and the story behind it.',
    bookLabel: 'Book heirloom revamp',
  ),
  ServiceInfo(
    numeral: 'III.',
    eyebrow: 'Service III',
    title: 'Curated Silver & Fine Gemstone Studio',
    short: 'A handpicked collection of silver, polki, uncut diamonds and fine gemstones for every occasion beyond the wedding.',
    long: 'For the occasions between the big ones. A handpicked edit of silver, polki, uncut diamonds and fine gemstones, '
        'styled to your wardrobe and the way you live.',
    points: ['Everyday and festive silver', 'Polki and uncut diamond pieces', 'Precious and semi-precious gemstones', 'Gifting consultations'],
    image: 'assets/images/service-gemstone.jpg',
    formValue: 'Silver & Fine Gemstones',
    bestFor: 'Festivals, gifts, anniversaries and everyday elegance',
    time: 'Ready pieces quickly; custom pieces 3–6 weeks',
    steps: ['Tell us the occasion and your style', 'Browse our curated pieces with us', 'Choose one, or customise it', 'Collect it, or we craft your custom version'],
    chooseIf: 'You want a special piece for a festival, gift, anniversary or everyday wear.',
    whatWeDo: 'Help you choose from our curated pieces, or customise one to your style.',
    bring: 'The occasion, and any pictures of styles you like.',
    bookLabel: 'Book gemstone studio',
  ),
];

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = Bp.isMobile(context);
    final wide = Bp.w(context) >= 1320;

    Widget cards;
    if (wide) {
      cards = Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < services.length; i++) ...[
            if (i > 0) const SizedBox(width: 26),
            Expanded(
              child: Reveal(
                delay: Duration(milliseconds: i * 120),
                child: _ServiceCard(services[i], horizontal: true),
              ),
            ),
          ],
        ],
      );
    } else {
      cards = Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              for (final s in services)
                Padding(
                  padding: const EdgeInsets.only(bottom: 26),
                  child: Reveal(child: _ServiceCard(s, horizontal: !mobile)),
                ),
            ],
          ),
        ),
      );
    }

    return Container(
      color: AppColors.ivory,
      padding: EdgeInsets.only(top: mobile ? 84 : 120, bottom: mobile ? 58 : 110),
      child: Contained(
        child: Column(
          children: [
            const SectionHead(title: 'Our Services', eyebrow: 'Curated for your most precious moments'),
            cards,
            SizedBox(height: mobile ? 38 : 64),
            const Reveal(child: ChooseServiceTable()),
          ],
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard(this.s, {required this.horizontal});
  final ServiceInfo s;
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    return HoverBuilder(
      onTap: () => showServiceModal(context, s),
      builder: (context, hover) {
        final image = ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: AnimatedScale(
            scale: hover ? 1.07 : 1,
            duration: const Duration(milliseconds: 1200),
            curve: kEase,
            child: Image.asset(s.image, fit: BoxFit.cover, width: double.infinity, height: double.infinity),
          ),
        );

        final body = Padding(
          padding: horizontal ? const EdgeInsets.fromLTRB(22, 22, 12, 18) : const EdgeInsets.fromLTRB(10, 22, 10, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(s.numeral, style: serif(16, color: AppColors.goldMuted, italic: true)),
              const SizedBox(height: 6),
              Text(s.title, style: serif(25, height: 1.12)),
              const SizedBox(height: 14),
              Text(s.short, style: sans(13.5, color: AppColors.inkSoft)),
              const SizedBox(height: 18),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('EXPLORE', style: sans(11.5, weight: FontWeight.w500, color: AppColors.crimson, spacing: 2.3)),
                  const SizedBox(width: 10),
                  AnimatedSlide(
                    offset: Offset(hover ? .35 : 0, 0),
                    duration: const Duration(milliseconds: 350),
                    child: const ArrowIcon(),
                  ),
                ],
              ),
            ],
          ),
        );

        return AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          curve: kEase,
          transform: Matrix4.translationValues(0, hover ? -6 : 0, 0),
          padding: const EdgeInsets.all(10),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: hover ? AppColors.goldMuted : const Color(0x73C6A05A)),
            boxShadow: [
              BoxShadow(
                color: hover ? const Color(0x735A0D11) : const Color(0x005A0D11),
                blurRadius: 60,
                spreadRadius: -36,
                offset: const Offset(0, 30),
              ),
            ],
          ),
          child: Stack(
            children: [
              const Positioned(right: -36, bottom: -40, child: Floral(size: 130, opacity: .7, mirror: true)),
              if (horizontal)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 44, child: AspectRatio(aspectRatio: 3 / 4.2, child: image)),
                    Expanded(flex: 56, child: body),
                  ],
                )
              else
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [AspectRatio(aspectRatio: 4 / 3.4, child: image), body],
                ),
            ],
          ),
        );
      },
    );
  }
}

Future<void> showServiceModal(BuildContext context, ServiceInfo s) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close',
    barrierColor: const Color(0x8C2B0A0C),
    transitionDuration: const Duration(milliseconds: 380),
    pageBuilder: (context, a1, a2) => _ServiceDialog(s),
    transitionBuilder: (context, anim, a2, child) => FadeTransition(
      opacity: anim,
      child: SlideTransition(
        position: Tween(begin: const Offset(0, .03), end: Offset.zero).animate(CurvedAnimation(parent: anim, curve: kEase)),
        child: child,
      ),
    ),
  );
}

class _ServiceDialog extends StatelessWidget {
  const _ServiceDialog(this.s);
  final ServiceInfo s;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final mobile = size.width < 720;

    final body = Padding(
      padding: EdgeInsets.symmetric(horizontal: mobile ? 24 : 40, vertical: mobile ? 32 : 44),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Eyebrow(s.eyebrow),
          const SizedBox(height: 4),
          Text(s.title, style: serif(mobile ? 28 : 34, height: 1.1)),
          const SizedBox(height: 14),
          Text(s.long, style: sans(15, color: AppColors.inkSoft)),
          const SizedBox(height: 18),
          _ModalMeta(bestFor: s.bestFor, time: s.time, stacked: mobile),
          const SizedBox(height: 22),
          Text("What's included", style: serif(19, weight: FontWeight.w600)),
          const SizedBox(height: 6),
          for (final p in s.points)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 7),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.line))),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 3, right: 10),
                    child: Text('✦', style: TextStyle(color: AppColors.goldMuted, fontSize: 11)),
                  ),
                  Expanded(child: Text(p, style: sans(14.5))),
                ],
              ),
            ),
          const SizedBox(height: 20),
          Text('How it works for this service', style: serif(19, weight: FontWeight.w600)),
          const SizedBox(height: 6),
          for (var i = 0; i < s.steps.length; i++)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 7),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.line))),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    margin: const EdgeInsets.only(right: 12, top: 1),
                    decoration: const BoxDecoration(color: AppColors.crimson, shape: BoxShape.circle),
                    alignment: Alignment.center,
                    child: Text('${i + 1}', style: sans(12, color: AppColors.ivory, height: 1)),
                  ),
                  Expanded(child: Text(s.steps[i], style: sans(14.5))),
                ],
              ),
            ),
          const SizedBox(height: 28),
          PillButton(
            label: 'Book this consultation',
            onTap: () {
              site.selectedService.value = s.formValue;
              Navigator.of(context).pop();
              site.scrollTo(SiteSection.consultation);
            },
          ),
        ],
      ),
    );

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Material(
          color: AppColors.ivory,
          borderRadius: BorderRadius.circular(4),
          clipBehavior: Clip.antiAlias,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 900, maxHeight: size.height * .9),
            child: Stack(
              children: [
                SingleChildScrollView(
                  child: mobile
                      ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(height: 240, width: double.infinity, child: Image.asset(s.image, fit: BoxFit.cover)),
                            body,
                          ],
                        )
                      : LayoutBuilder(builder: (context, c) {
                          final imgW = c.maxWidth * 10 / 22;
                          return Stack(
                            children: [
                              ConstrainedBox(
                                constraints: const BoxConstraints(minHeight: 420),
                                child: Padding(padding: EdgeInsets.only(left: imgW), child: body),
                              ),
                              Positioned(left: 0, top: 0, bottom: 0, width: imgW, child: Image.asset(s.image, fit: BoxFit.cover)),
                            ],
                          );
                        }),
                ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(Icons.close, color: mobile ? AppColors.ivory : AppColors.crimson),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


class _ModalMeta extends StatelessWidget {
  const _ModalMeta({required this.bestFor, required this.time, required this.stacked});
  final String bestFor, time;
  final bool stacked;

  @override
  Widget build(BuildContext context) {
    Widget box(String label, String value) => Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(3)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label.toUpperCase(), style: sans(10.5, color: AppColors.crimson, spacing: 1.9, weight: FontWeight.w500)),
              const SizedBox(height: 4),
              Text(value, style: sans(13.5, height: 1.45)),
            ],
          ),
        );
    if (stacked) {
      return Column(children: [box('Best for', bestFor), const SizedBox(height: 12), box('Usual timeline', time)]);
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: box('Best for', bestFor)),
        const SizedBox(width: 12),
        Expanded(child: box('Usual timeline', time)),
      ],
    );
  }
}

/// "Which service is right for you?" — comparison table (cards on small screens).
class ChooseServiceTable extends StatelessWidget {
  const ChooseServiceTable({super.key});

  static final _rows = <(String, String Function(ServiceInfo))>[
    ('Choose this if…', (s) => s.chooseIf),
    ('What we do', (s) => s.whatWeDo),
    ('What to bring', (s) => s.bring),
    ('Usual timeline', (s) => s.time),
  ];

  static const _shortNames = ['Bridal Trousseau', 'Heirloom Revamp', 'Silver & Gemstones'];
  static const _colNames = ['Bridal Trousseau Styling', 'Heirloom Revamping & Redesign', 'Silver & Fine Gemstone Studio'];

  void _book(BuildContext context, ServiceInfo s) {
    site.selectedService.value = s.formValue;
    site.scrollTo(SiteSection.consultation);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        shape: const StadiumBorder(),
        width: 360,
        content: Text('${s.title} selected — fill in your details',
            textAlign: TextAlign.center, style: sans(14, color: AppColors.ivory)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cards = Bp.w(context) < 860;
    final titleSize = (Bp.w(context) * .03).clamp(28.0, 38.0);

    final head = Padding(
      padding: const EdgeInsets.only(bottom: 36),
      child: Column(
        children: [
          Text.rich(
            TextSpan(children: [
              TextSpan(text: 'Which service is ', style: serif(titleSize, height: 1.1)),
              TextSpan(text: 'right for you?', style: serif(titleSize, italic: true, weight: FontWeight.w400, height: 1.1)),
            ]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Text(
              "Read across the row that matches your plan. Still unsure? Choose any — we'll guide you during the consultation.",
              textAlign: TextAlign.center,
              style: sans(15, color: AppColors.inkSoft),
            ),
          ),
        ],
      ),
    );

    if (cards) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          head,
          for (final (label, get) in _rows)
            Container(
              margin: const EdgeInsets.only(bottom: 14),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: const Color(0x66C6A05A)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    color: AppColors.crimson,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Text(label, style: serif(17, color: AppColors.ivory, weight: FontWeight.w600)),
                  ),
                  for (var i = 0; i < services.length; i++)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        border: i == 0 ? null : const Border(top: BorderSide(color: AppColors.line)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_shortNames[i].toUpperCase(),
                              style: sans(10.5, color: AppColors.goldMuted, spacing: 1.9, weight: FontWeight.w600)),
                          const SizedBox(height: 3),
                          Text(get(services[i]), style: sans(14, height: 1.55)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          for (final s in services)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: PillButton(label: s.bookLabel, expand: true, onTap: () => _book(context, s)),
            ),
        ],
      );
    }

    final labelW = Bp.isWide(context) ? 180.0 : 140.0;
    final pad = Bp.isWide(context) ? const EdgeInsets.symmetric(horizontal: 22, vertical: 18) : const EdgeInsets.all(16);

    // Label cells fill the row height with a cream background;
    // content cells set the height, so text can never overflow.
    Widget label(String text) => TableCell(
          verticalAlignment: TableCellVerticalAlignment.fill,
          child: Container(
            color: AppColors.cream,
            padding: pad,
            child: Text(text, style: serif(17, weight: FontWeight.w600)),
          ),
        );
    Widget content(Widget child) => Padding(padding: pad, child: child);

    return Column(
      children: [
        head,
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: const Color(0x73C6A05A)),
          ),
          child: Table(
            columnWidths: {0: FixedColumnWidth(labelW)},
            defaultColumnWidth: const FlexColumnWidth(),
            defaultVerticalAlignment: TableCellVerticalAlignment.top,
            border: const TableBorder(
              horizontalInside: BorderSide(color: AppColors.line),
              verticalInside: BorderSide(color: AppColors.line),
            ),
            children: [
              TableRow(
                decoration: const BoxDecoration(color: AppColors.crimson),
                children: [
                  const SizedBox(),
                  for (final n in _colNames) content(Text(n, style: serif(20, color: AppColors.ivory, height: 1.2))),
                ],
              ),
              for (final (rowLabel, get) in _rows)
                TableRow(
                  children: [
                    label(rowLabel),
                    for (final s in services) content(Text(get(s), style: sans(14, height: 1.55))),
                  ],
                ),
              TableRow(
                decoration: const BoxDecoration(color: AppColors.cream),
                children: [
                  const SizedBox(),
                  for (final s in services)
                    content(
                      HoverBuilder(
                        onTap: () => _book(context, s),
                        builder: (context, hover) => Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(s.bookLabel.toUpperCase(),
                                  style: sans(11.5, color: AppColors.crimson, spacing: 2, weight: FontWeight.w500)),
                            ),
                            const SizedBox(width: 10),
                            AnimatedSlide(
                              offset: Offset(hover ? .35 : 0, 0),
                              duration: const Duration(milliseconds: 350),
                              child: const ArrowIcon(),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
