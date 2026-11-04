import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

enum SiteSection { home, about, services, process, portfolio, testimonials, faq, consultation }

/// Shared page state: scrolling, section anchors, active nav item,
/// mobile menu, and the service pre-selected in the booking form.
class SiteController {
  SiteController._();
  static final SiteController instance = SiteController._();

  final scroll = ScrollController();
  final Map<SiteSection, GlobalKey> keys = {
    for (final s in SiteSection.values) s: GlobalKey(debugLabel: s.name),
  };
  final active = ValueNotifier<SiteSection>(SiteSection.home);
  final menuOpen = ValueNotifier<bool>(false);

  /// Anchors for the four detailed journey steps (How it Works).
  final List<GlobalKey> stepKeys = List.generate(4, (i) => GlobalKey(debugLabel: 'step$i'));

  /// 0–1 reading progress for the thin gold bar at the top.
  final progress = ValueNotifier<double>(0);
  final selectedService = ValueNotifier<String>('Bridal Trousseau Styling');

  Future<void> scrollTo(SiteSection s) =>
      scrollToKey(keys[s]!, headerOffset: s == SiteSection.home ? 0.0 : 64.0);

  Future<void> scrollToKey(GlobalKey key, {double headerOffset = 96}) async {
    menuOpen.value = false;
    final ctx = key.currentContext;
    if (ctx == null || !scroll.hasClients) return;
    final box = ctx.findRenderObject() as RenderBox;
    final target = box.localToGlobal(Offset.zero).dy + scroll.offset - headerOffset;
    await scroll.animateTo(
      target.clamp(0.0, scroll.position.maxScrollExtent),
      duration: const Duration(milliseconds: 1100),
      curve: Curves.easeInOutCubic,
    );
  }

  void updateActive(double viewportHeight) {
    var current = SiteSection.home;
    for (final s in SiteSection.values) {
      final ro = keys[s]!.currentContext?.findRenderObject();
      if (ro is! RenderBox || !ro.attached) continue;
      if (ro.localToGlobal(Offset.zero).dy <= viewportHeight * 0.45) current = s;
    }
    if (active.value != current) active.value = current;
  }
}

final site = SiteController.instance;

Future<void> openUrl(String url) async {
  await launchUrl(
    Uri.parse(url),
    mode: LaunchMode.externalApplication,
    webOnlyWindowName: '_blank',
  );
}
