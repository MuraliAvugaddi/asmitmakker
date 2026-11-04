import 'package:flutter/material.dart';

import '../site_controller.dart';
import '../theme.dart';
import '../widgets/common.dart';

const _faqs = [
  (
    "I don't have a design in mind. Can I still book?",
    "Absolutely — most clients don't. Bring your occasion, your outfits and a few pictures you like. Creating the design with you is our job.",
  ),
  (
    'How early should a bride begin?',
    'Ideally three to four months before the wedding. That leaves comfortable time for moodboards, design revisions and '
        'unhurried craftsmanship. Shorter timelines are possible — just tell us your date when you book.',
  ),
  (
    'How much will my piece cost?',
    'It depends on the metal, the stones and how detailed the design is. We talk about your budget comfort in the '
        'consultation and share an estimate before anything is made, so there are no surprises.',
  ),
  (
    "What if I don't like the design?",
    "You'll see moodboards first, then sketches or 3D renders, and you can ask for changes at each stage. Crafting "
        'begins only after you approve the final design.',
  ),
  (
    'Can you redesign jewellery I already own?',
    "Yes. Bring your family pieces and we'll study the stones, metal and sentiment behind them, then propose designs "
        'that keep what matters and make them wearable today.',
  ),
  (
    'Is the consultation chargeable?',
    "Your first conversation is about understanding you. We'll explain how the design fee and pricing work during that "
        'session, with no obligation to proceed.',
  ),
  (
    'Do you consult online?',
    "We do. Video consultations work beautifully for moodboards and design reviews. We'll schedule an in-studio visit "
        'for final fittings where needed.',
  ),
  (
    'What happens after I fill the booking form?',
    'WhatsApp opens with your details already written. Tap send, and the studio confirms your consultation slot with you personally.',
  ),
];

class FaqSection extends StatelessWidget {
  const FaqSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tablet = Bp.isTablet(context);
    final mobile = Bp.isMobile(context);

    final head = Reveal(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Eyebrow('Before you visit'),
          const SizedBox(height: 4),
          const SectionTitle('Questions, ', italic: 'answered'),
          const SizedBox(height: 16),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.end,
            children: [
              Text('Something else on your mind?  ', style: sans(15, color: AppColors.inkSoft)),
              UnderlineLink('Ask us directly.', size: 17, onTap: () => site.scrollTo(SiteSection.consultation)),
            ],
          ),
        ],
      ),
    );

    final list = Reveal(
      child: Column(
        children: [for (var i = 0; i < _faqs.length; i++) _FaqItem(q: _faqs[i].$1, a: _faqs[i].$2, initiallyOpen: i == 0)],
      ),
    );

    return Container(
      color: AppColors.ivory,
      padding: EdgeInsets.only(top: 40, bottom: mobile ? 90 : 120),
      child: Contained(
        child: Container(
          padding: EdgeInsets.only(top: mobile ? 70 : 90),
          decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.line))),
          child: tablet
              ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [head, const SizedBox(height: 30), list])
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Expanded(flex: 8, child: head), const SizedBox(width: 64), Expanded(flex: 12, child: list)],
                ),
        ),
      ),
    );
  }
}

class _FaqItem extends StatefulWidget {
  const _FaqItem({required this.q, required this.a, this.initiallyOpen = false});
  final String q, a;
  final bool initiallyOpen;

  @override
  State<_FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<_FaqItem> {
  late bool _open = widget.initiallyOpen;

  @override
  Widget build(BuildContext context) {
    final mobile = Bp.isMobile(context);
    return Container(
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.line))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            button: true,
            expanded: _open,
            child: HoverBuilder(
              onTap: () => setState(() => _open = !_open),
              builder: (context, hover) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Row(
                  children: [
                    Expanded(child: Text(widget.q, style: serif(mobile ? 20 : 23, height: 1.3))),
                    const SizedBox(width: 16),
                    SizedBox(
                      width: 14,
                      height: 14,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(height: 1.3, color: AppColors.crimson),
                          AnimatedRotation(
                            turns: _open ? 0 : .25,
                            duration: const Duration(milliseconds: 400),
                            curve: kEase,
                            child: Container(height: 1.3, color: AppColors.crimson),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                  ],
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 400),
            curve: kEase,
            alignment: Alignment.topCenter,
            child: _open
                ? Padding(
                    padding: const EdgeInsets.only(right: 40, bottom: 26),
                    child: Text(widget.a, style: sans(15.5, color: AppColors.inkSoft)),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}
