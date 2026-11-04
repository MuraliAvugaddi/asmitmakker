import 'package:flutter/material.dart';

import '../site_controller.dart';
import '../theme.dart';
import '../widgets/common.dart';

const _startSteps = [
  ('Book a consultation', 'Fill the short form or message us on WhatsApp. Pick a date — in studio or on a video call.'),
  ('Design it together', 'We listen, build a moodboard and refine sketches or 3D renders until you love the design.'),
  ('Wear your heirloom', 'Our artisans handcraft your approved design, then we fit, finish and hand it over to you.'),
];

/// "New here? Start here" — the whole journey in three lines.
class StartSection extends StatelessWidget {
  const StartSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = Bp.isMobile(context);
    final stacked = Bp.w(context) < 1180;

    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Eyebrow('New here? Start here'),
        const SizedBox(height: 4),
        Text.rich(
          TextSpan(children: [
            TextSpan(text: 'Your piece in ', style: serif((Bp.w(context) * .032).clamp(30.0, 40.0), height: 1.1)),
            TextSpan(
              text: 'three simple steps',
              style: serif((Bp.w(context) * .032).clamp(30.0, 40.0), italic: true, weight: FontWeight.w400, height: 1.1),
            ),
          ]),
        ),
        const SizedBox(height: 14),
        Text(
          "You don't need a design in mind — just your occasion and a little of your story. We guide you through everything else.",
          style: sans(15, color: AppColors.inkSoft),
        ),
      ],
    );

    Widget step(int i, {required bool first}) {
      final (title, text) = _startSteps[i];
      final number = Container(
        width: 42,
        height: 42,
        decoration: const BoxDecoration(color: AppColors.crimson, shape: BoxShape.circle),
        alignment: Alignment.center,
        child: Text('${i + 1}', style: serif(22, color: AppColors.ivory, italic: true, height: 1)),
      );
      final body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: serif(22, height: 1.2)),
          const SizedBox(height: 6),
          Text(text, style: sans(14, color: AppColors.inkSoft)),
        ],
      );
      if (mobile) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 22),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [number, const SizedBox(width: 14), Expanded(child: body)],
          ),
        );
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!first) Container(width: 1, height: 150, color: AppColors.line),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: first ? 0 : 26, right: 26, top: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [number, const SizedBox(height: 14), body],
              ),
            ),
          ),
        ],
      );
    }

    final steps = mobile
        ? Column(children: [for (var i = 0; i < 3; i++) step(i, first: i == 0)])
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [for (var i = 0; i < 3; i++) Expanded(child: step(i, first: i == 0))],
          );

    final actions = Wrap(
      spacing: 28,
      runSpacing: 20,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        PillButton(label: 'Start with step 1', expand: mobile, onTap: () => site.scrollTo(SiteSection.consultation)),
        UnderlineLink('See the full journey', onTap: () => site.scrollTo(SiteSection.process)),
      ],
    );

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.ivory,
        border: Border(bottom: BorderSide(color: AppColors.line)),
      ),
      padding: EdgeInsets.symmetric(vertical: mobile ? 56 : 72),
      child: Contained(
        child: Reveal(
          child: stacked
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [intro, const SizedBox(height: 28), steps, SizedBox(height: mobile ? 4 : 28), actions],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 9, child: intro),
                    const SizedBox(width: 64),
                    Expanded(
                      flex: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [steps, const SizedBox(height: 28), actions],
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
