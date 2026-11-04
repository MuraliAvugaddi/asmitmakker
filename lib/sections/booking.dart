import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../config.dart';
import '../site_controller.dart';
import '../theme.dart';
import '../widgets/common.dart';

class BookingSection extends StatelessWidget {
  const BookingSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tablet = Bp.isTablet(context);
    final mobile = Bp.isMobile(context);
    final w = Bp.w(context);

    return Container(
      color: AppColors.crimson,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(-.6, 0),
                  radius: .9,
                  colors: [Color(0x0FFFFFFF), Color(0x00FFFFFF)],
                ),
              ),
            ),
          ),
          const Positioned(left: -110, top: -80, child: Floral(name: 'bloom', size: 380, opacity: .16)),
          const Positioned(right: -120, bottom: -140, child: Floral(name: 'bloom', size: 460, opacity: .16, rotate: .52)),
          Padding(
            padding: EdgeInsets.symmetric(vertical: mobile ? 80 : 100),
            child: Contained(
              child: tablet
                  ?  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _CtaCopy(),
                        SizedBox(height: 48),
                        ConstrainedBox(constraints: BoxConstraints(maxWidth: 560), child: BookingForm()),
                      ],
                    )
                  : const Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(child: _CtaCopy()),
                        SizedBox(width: 70),
                        SizedBox(width: 460, child: BookingForm()),
                      ],
                    ),
            ),
          ),
          if (w >= 1560)
            Positioned(
              right: 36,
              bottom: 44,
              child: SideWords(const ['Modern', 'Meaningful', 'Timeless'], color: fade(AppColors.ivory, .75), size: 13),
            ),
        ],
      ),
    );
  }
}

class _CtaCopy extends StatelessWidget {
  const _CtaCopy();

  @override
  Widget build(BuildContext context) {
    final titleSize = (Bp.w(context) * .046).clamp(40.0, 60.0);
    return Reveal(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Eyebrow("Let's create your heirloom", color: fade(AppColors.ivory, .78)),
          const SizedBox(height: 4),
          Text('Book a Private Consultation', style: serif(titleSize, color: AppColors.ivory, height: 1.05)),
          const SizedBox(height: 18),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Text(
              'A personalised session to discuss your ideas, explore designs and begin your bespoke jewellery journey.',
              style: sans(17, color: fade(AppColors.ivory, .85)),
            ),
          ),
          const SizedBox(height: 30),
          const _NextSteps(),
          const SizedBox(height: 30),
          _ContactRow(icon: 'phone', label: SiteConfig.phoneDisplay, onTap: () => openUrl('tel:+${SiteConfig.whatsapp}')),
          _ContactRow(icon: 'mail', label: SiteConfig.email, onTap: () => openUrl('mailto:${SiteConfig.email}')),
          const _ContactRow(icon: 'pin', label: 'By appointment only'),
        ],
      ),
    );
  }
}

class _NextSteps extends StatelessWidget {
  const _NextSteps();

  static const _items = [
    'WhatsApp opens with your details — just tap send.',
    'We confirm your consultation slot personally.',
    'You meet your designer, in studio or on video.',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 480),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0x0AFFFFFF),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: fade(AppColors.ivory, .25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('WHAT HAPPENS AFTER YOU BOOK', style: sans(11, color: AppColors.gold, spacing: 2.2)),
          const SizedBox(height: 12),
          for (var i = 0; i < _items.length; i++)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    margin: const EdgeInsets.only(right: 12, top: 1),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.gold)),
                    child: Text('${i + 1}', style: sans(12, color: AppColors.gold, height: 1)),
                  ),
                  Expanded(child: Text(_items[i], style: sans(14.5, color: fade(AppColors.ivory, .9), height: 1.5))),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({required this.icon, required this.label, this.onTap});
  final String icon, label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: HoverBuilder(
        onTap: onTap,
        builder: (context, hover) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Svg(icon, size: 18, color: AppColors.gold),
            const SizedBox(width: 14),
            Flexible(
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 250),
                style: sans(15, color: hover && onTap != null ? AppColors.gold : fade(AppColors.ivory, .9)),
                child: Text(label),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
//  Booking form — 2 steps, then opens WhatsApp with a pre-written message.
// ---------------------------------------------------------------------------

const _serviceOptions = [
  ('Bridal Trousseau Styling', 'Bridal Trousseau'),
  ('Heirloom Revamping & Redesign', 'Heirloom Revamp'),
  ('Silver & Fine Gemstones', 'Silver & Gemstones'),
];
const _modeOptions = [('In studio', 'In studio'), ('Video call', 'Video call')];

const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _months = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];

String _prettyDate(DateTime d) => '${_weekdays[d.weekday - 1]}, ${d.day} ${_months[d.month - 1]} ${d.year}';

class BookingForm extends StatefulWidget {
  const BookingForm({super.key});

  @override
  State<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<BookingForm> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _dateText = TextEditingController();
  final _message = TextEditingController();
  DateTime? _date;
  String _mode = 'In studio';
  int _step = 1;
  bool _nameErr = false, _phoneErr = false, _dateErr = false;

  DateTime get _tomorrow {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day + 1);
  }

  bool _validName() => _name.text.trim().length >= 2;
  bool _validPhone() => RegExp(r'^(\+?91)?[6-9]\d{9}$').hasMatch(_phone.text.replaceAll(RegExp(r'[\s-]'), ''));
  bool _validDate() => _date != null && !_date!.isBefore(_tomorrow);

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _dateText.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? _tomorrow,
      firstDate: _tomorrow,
      lastDate: DateTime.now().add(const Duration(days: 730)),
      helpText: 'Preferred consultation date',
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: AppColors.crimson,
            onPrimary: AppColors.ivory,
            surface: AppColors.ivory,
            onSurface: AppColors.ink,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        _date = picked;
        _dateText.text = _prettyDate(picked);
        _dateErr = false;
      });
    }
  }

  void _continue() {
    setState(() {
      _nameErr = !_validName();
      _phoneErr = !_validPhone();
      _dateErr = !_validDate();
      if (!_nameErr && !_phoneErr && !_dateErr) _step = 2;
    });
  }

  Future<void> _submit() async {
    final service = site.selectedService.value;
    final note = _message.text.trim();
    final msg = StringBuffer()
      ..writeln("Hello Asmit Makkar studio ✨")
      ..writeln("I'd like to book a private consultation.")
      ..writeln()
      ..writeln('Name: ${_name.text.trim()}')
      ..writeln('Phone: ${_phone.text.trim()}')
      ..writeln('Preferred date: ${_prettyDate(_date!)}')
      ..writeln('Service: $service')
      ..write('Mode: $_mode');
    if (note.isNotEmpty) msg.write('\nAbout my occasion: $note');

    await openUrl(SiteConfig.whatsappLink(msg.toString()));
    if (!mounted) return;
    setState(() => _step = 3);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        shape: const StadiumBorder(),
        width: 340,
        content: Text('Request prepared — tap send in WhatsApp', textAlign: TextAlign.center, style: sans(14, color: AppColors.ivory)),
      ),
    );
  }

  void _reset() {
    setState(() {
      _name.clear();
      _phone.clear();
      _dateText.clear();
      _message.clear();
      _date = null;
      _mode = 'In studio';
      _nameErr = _phoneErr = _dateErr = false;
      _step = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final mobile = Bp.isMobile(context);

    return Reveal(
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0x595A0D11),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: fade(AppColors.ivory, .35)),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: IgnorePointer(
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      border: Border.all(color: fade(AppColors.gold, .25)),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: mobile ? const EdgeInsets.fromLTRB(20, 28, 20, 22) : const EdgeInsets.fromLTRB(30, 34, 30, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Opacity(
                    opacity: _step == 3 ? 0 : 1,
                    child: Row(
                      children: [
                        Expanded(child: _bar(_step >= 1)),
                        const SizedBox(width: 6),
                        Expanded(child: _bar(_step >= 2)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 400),
                    curve: kEase,
                    alignment: Alignment.topCenter,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 450),
                      switchInCurve: kEase,
                      transitionBuilder: (child, anim) => FadeTransition(
                        opacity: anim,
                        child: SlideTransition(
                          position: Tween(begin: const Offset(0, .04), end: Offset.zero).animate(anim),
                          child: child,
                        ),
                      ),
                      layoutBuilder: (current, previous) => Stack(
                        alignment: Alignment.topCenter,
                        children: [...previous, if (current != null) current],
                      ),
                      child: KeyedSubtree(
                        key: ValueKey(_step),
                        child: switch (_step) {
                          1 => _stepOne(),
                          2 => _stepTwo(mobile),
                          _ => _done(),
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bar(bool on) => AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        height: 2,
        decoration: BoxDecoration(
          color: on ? AppColors.gold : fade(AppColors.ivory, .2),
          borderRadius: BorderRadius.circular(2),
        ),
      );

  Widget _stepOne() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _PillField(
          label: 'Your Name',
          icon: 'user',
          controller: _name,
          error: _nameErr ? 'Please tell us your name' : null,
          autofill: const [AutofillHints.name],
          onChanged: (_) {
            if (_nameErr && _validName()) setState(() => _nameErr = false);
          },
        ),
        _PillField(
          label: 'Phone Number',
          icon: 'phone',
          controller: _phone,
          keyboard: TextInputType.phone,
          autofill: const [AutofillHints.telephoneNumber],
          error: _phoneErr ? 'Enter a valid 10-digit mobile number' : null,
          onChanged: (_) {
            if (_phoneErr && _validPhone()) setState(() => _phoneErr = false);
          },
        ),
        _PillField(
          label: 'Preferred Date',
          icon: 'calendar',
          controller: _dateText,
          readOnly: true,
          onTap: _pickDate,
          trailing: const Icon(Icons.keyboard_arrow_down_rounded, color: Color(0xBFFDFBF7)),
          error: _dateErr ? 'Choose a date from tomorrow onwards' : null,
        ),
        const SizedBox(height: 4),
        PillButton(label: 'Continue', variant: PillVariant.ivory, expand: true, onTap: _continue),
      ],
    );
  }

  Widget _stepTwo(bool mobile) {
    final back = PillButton(label: 'Back', variant: PillVariant.ghostLight, backArrow: true, onTap: () => setState(() => _step = 1));
    final book = PillButton(label: 'Book Appointment', variant: PillVariant.ivory, expand: true, onTap: _submit);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ValueListenableBuilder<String>(
          valueListenable: site.selectedService,
          builder: (context, service, _) => _Chips(
            legend: "I'm interested in",
            options: _serviceOptions,
            value: service,
            onChanged: (v) => site.selectedService.value = v,
          ),
        ),
        _Chips(legend: 'Consultation mode', options: _modeOptions, value: _mode, onChanged: (v) => setState(() => _mode = v)),
        _PillField(label: 'Tell us a little about your occasion (optional)', controller: _message, maxLines: 3),
        const SizedBox(height: 4),
        if (mobile)
          Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [book, const SizedBox(height: 10), back])
        else
          Row(children: [back, const SizedBox(width: 10), Expanded(child: book)]),
      ],
    );
  }

  Widget _done() {
    final first = _name.text.trim().split(RegExp(r'\s+')).first;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      child: Column(
        children: [
          const _CheckMark(),
          const SizedBox(height: 16),
          Text('Thank you, ${first.isEmpty ? 'dear' : first}.', textAlign: TextAlign.center, style: serif(32, color: AppColors.ivory)),
          const SizedBox(height: 10),
          Text(
            "Your request is ready. We've opened WhatsApp with your details — just tap send and our studio will confirm your slot personally.",
            textAlign: TextAlign.center,
            style: sans(15, color: fade(AppColors.ivory, .85)),
          ),
          const SizedBox(height: 20),
          UnderlineLink('Make another request', color: AppColors.ivory, onTap: _reset),
        ],
      ),
    );
  }
}

/// Pill-shaped input with an inside floating label (matches the web design).
class _PillField extends StatefulWidget {
  const _PillField({
    required this.label,
    required this.controller,
    this.icon,
    this.error,
    this.keyboard,
    this.readOnly = false,
    this.onTap,
    this.onChanged,
    this.maxLines = 1,
    this.autofill,
    this.trailing,
  });

  final String label;
  final TextEditingController controller;
  final String? icon;
  final String? error;
  final TextInputType? keyboard;
  final bool readOnly;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final int maxLines;
  final Iterable<String>? autofill;
  final Widget? trailing;

  @override
  State<_PillField> createState() => _PillFieldState();
}

class _PillFieldState extends State<_PillField> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final multi = widget.maxLines > 1;
    final hasError = widget.error != null;
    final focused = _focus.hasFocus;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: widget.onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: EdgeInsets.fromLTRB(multi ? 18 : 18, 4, widget.trailing != null ? 12 : 20, 4),
              decoration: BoxDecoration(
                color: focused ? fade(AppColors.ivory, .05) : fade(AppColors.ivory, 0),
                borderRadius: BorderRadius.circular(multi ? 16 : 999),
                border: Border.all(
                  color: hasError
                      ? AppColors.errorBorder
                      : focused
                          ? AppColors.gold
                          : fade(AppColors.ivory, .38),
                ),
              ),
              child: Row(
                crossAxisAlignment: multi ? CrossAxisAlignment.start : CrossAxisAlignment.center,
                children: [
                  if (widget.icon != null) ...[
                    Svg(widget.icon!, size: 17, color: fade(AppColors.ivory, .75)),
                    const SizedBox(width: 13),
                  ],
                  Expanded(
                    child: TextField(
                      controller: widget.controller,
                      focusNode: _focus,
                      readOnly: widget.readOnly,
                      onTap: widget.onTap,
                      onChanged: widget.onChanged,
                      keyboardType: multi ? TextInputType.multiline : widget.keyboard,
                      maxLines: widget.maxLines,
                      minLines: multi ? 3 : 1,
                      autofillHints: widget.autofill,
                      cursorColor: AppColors.gold,
                      mouseCursor: widget.readOnly ? SystemMouseCursors.click : null,
                      style: sans(15, color: AppColors.ivory, height: 1.4),
                      decoration: InputDecoration(
                        isDense: true,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        labelText: widget.label,
                        labelStyle: sans(14.5, color: fade(AppColors.ivory, .75), height: 1.2),
                        floatingLabelStyle: sans(13, color: AppColors.gold, spacing: 1.4, height: 1.2),
                        contentPadding: EdgeInsets.fromLTRB(0, 10, 0, multi ? 10 : 8),
                      ),
                    ),
                  ),
                  if (widget.trailing != null) widget.trailing!,
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            alignment: Alignment.topLeft,
            child: hasError
                ? Padding(
                    padding: const EdgeInsets.only(top: 6, left: 22),
                    child: Text(widget.error!, style: sans(12, color: AppColors.errorSoft)),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

class _Chips extends StatelessWidget {
  const _Chips({required this.legend, required this.options, required this.value, required this.onChanged});
  final String legend;
  final List<(String, String)> options; // (value, label)
  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(legend.toUpperCase(), style: sans(10.5, color: AppColors.gold, spacing: 1.5)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (v, label) in options)
                Semantics(
                  selected: v == value,
                  button: true,
                  child: HoverBuilder(
                    onTap: () => onChanged(v),
                    builder: (context, hover) {
                      final on = v == value;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: kEase,
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                        decoration: BoxDecoration(
                          color: on ? AppColors.ivory : fade(AppColors.ivory, 0),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: on || hover ? AppColors.ivory : fade(AppColors.ivory, .35),
                          ),
                        ),
                        child: Text(label, style: sans(13.5, color: on ? AppColors.crimson : AppColors.ivory, height: 1.3)),
                      );
                    },
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Gold circle + tick that draws itself.
class _CheckMark extends StatelessWidget {
  const _CheckMark();

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1300),
      curve: kEase,
      builder: (context, t, _) => CustomPaint(size: const Size(64, 64), painter: _CheckPainter(t)),
    );
  }
}

class _CheckPainter extends CustomPainter {
  _CheckPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = AppColors.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final circleT = (t / .6).clamp(0.0, 1.0);
    final tickT = ((t - .55) / .45).clamp(0.0, 1.0);
    final rect = Offset.zero & size;
    canvas.drawArc(rect.deflate(2), -math.pi / 2, 2 * math.pi * circleT, false, p);

    if (tickT > 0) {
      final s = size.width / 52;
      final a = Offset(15 * s, 27 * s), b = Offset(22 * s, 34 * s), c = Offset(37 * s, 18 * s);
      final path = Path()..moveTo(a.dx, a.dy);
      final firstLen = (b - a).distance, secondLen = (c - b).distance;
      final drawn = (firstLen + secondLen) * tickT;
      if (drawn <= firstLen) {
        final e = Offset.lerp(a, b, drawn / firstLen)!;
        path.lineTo(e.dx, e.dy);
      } else {
        path.lineTo(b.dx, b.dy);
        final e = Offset.lerp(b, c, (drawn - firstLen) / secondLen)!;
        path.lineTo(e.dx, e.dy);
      }
      canvas.drawPath(path, p);
    }
  }

  @override
  bool shouldRepaint(_CheckPainter old) => old.t != t;
}
