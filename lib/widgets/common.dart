import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme.dart';

Future<void> openUrl(String url) async {
  if (url.isEmpty) return;
  final uri = Uri.parse(url);
  try {
    await launchUrl(uri, mode: LaunchMode.externalApplication, webOnlyWindowName: '_blank');
  } catch (_) {}
}

/// Full-width band with centred content (max 1240px).
class Band extends StatelessWidget {
  const Band({super.key, required this.child, this.color, this.border = false, this.gradient});
  final Widget child;
  final Color? color;
  final Gradient? gradient;
  final bool border;

  @override
  Widget build(BuildContext context) {
    final g = Bp.gutter(context);
    final v = Bp.phone(context) ? 64.0 : 104.0;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        gradient: gradient,
        border: border ? const Border.symmetric(horizontal: BorderSide(color: C.line)) : null,
      ),
      padding: EdgeInsets.symmetric(horizontal: g, vertical: v),
      child: Center(
        child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 1240), child: child),
      ),
    );
  }
}

/// Fades and slides its child in the first time it scrolls into view.
class Reveal extends StatefulWidget {
  const Reveal({super.key, required this.child, this.delay = Duration.zero});
  final Widget child;
  final Duration delay;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 750));
  ScrollPosition? _pos;
  bool _shown = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _shown = true;
      _c.value = 1;
      return;
    }
    final p = Scrollable.maybeOf(context)?.position;
    if (p != _pos) {
      _pos?.removeListener(_check);
      _pos = p;
      _pos?.addListener(_check);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_shown || !mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return;
    final y = box.localToGlobal(Offset.zero).dy;
    if (y < MediaQuery.sizeOf(context).height * .92) {
      _shown = true;
      _pos?.removeListener(_check);
      Future.delayed(widget.delay, () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void dispose() {
    _pos?.removeListener(_check);
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final v = Curves.easeOutCubic.transform(_c.value);
        return Opacity(opacity: v, child: Transform.translate(offset: Offset(0, 26 * (1 - v)), child: child));
      },
    );
  }
}

/// Kicker with an animated beige rule, big title and optional lead text.
class SectionHead extends StatelessWidget {
  const SectionHead({super.key, required this.kicker, required this.title, this.lead, this.trailing});
  final String kicker;
  final String title;
  final String? lead;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final phone = Bp.phone(context);
    final head = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(mainAxisSize: MainAxisSize.min, children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 34),
            duration: const Duration(milliseconds: 1400),
            curve: Curves.easeOutCubic,
            builder: (_, w, __) => Container(
              width: w,
              height: 1.5,
              decoration: const BoxDecoration(gradient: LinearGradient(colors: [Colors.transparent, C.beige])),
            ),
          ),
          const SizedBox(width: 12),
          Text(kicker, style: const TextStyle(color: C.beigeLight, fontWeight: FontWeight.w600, fontSize: 15)),
        ]),
        const SizedBox(height: 8),
        Text(title,
            style: TextStyle(fontSize: phone ? 32 : 46, fontWeight: FontWeight.w800, height: 1.1, letterSpacing: -.5, color: Colors.white)),
        if (lead != null) ...[
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Text(lead!, style: const TextStyle(fontSize: 17, color: C.muted, height: 1.6)),
          ),
        ],
      ],
    );
    return Padding(
      padding: EdgeInsets.only(bottom: phone ? 28 : 48),
      child: Reveal(
        child: trailing == null || phone
            ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [head, if (trailing != null) ...[const SizedBox(height: 20), trailing!]])
            : Row(crossAxisAlignment: CrossAxisAlignment.end, children: [Expanded(child: head), trailing!]),
      ),
    );
  }
}

/// Dark card that lifts and gets a beige edge on hover.
class HoverCard extends StatefulWidget {
  const HoverCard({super.key, required this.child, this.padding = const EdgeInsets.all(26), this.onTap, this.radius = 22, this.highlight = false});
  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  final double radius;
  final bool highlight;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _h = false;

  @override
  Widget build(BuildContext context) {
    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
      transform: Matrix4.translationValues(0, _h && widget.onTap != null ? -6 : 0, 0),
      decoration: BoxDecoration(
        gradient: widget.highlight
            ? const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF1F1B17), Color(0xFF121110)])
            : const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF151412), Color(0xFF111010)]),
        borderRadius: BorderRadius.circular(widget.radius),
        border: Border.all(color: _h || widget.highlight ? C.a(C.beige, .45) : C.line),
        boxShadow: [BoxShadow(color: C.a(Colors.black, _h ? .5 : .35), blurRadius: _h ? 40 : 30, offset: const Offset(0, 18))],
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(padding: widget.padding, child: widget.child),
    );
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      cursor: widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      child: widget.onTap != null ? GestureDetector(onTap: widget.onTap, child: card) : card,
    );
  }
}

/// Beige gradient pill button.
class BeigeButton extends StatefulWidget {
  const BeigeButton({super.key, required this.label, required this.onTap, this.icon, this.trailingIcon});
  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final IconData? trailingIcon;

  @override
  State<BeigeButton> createState() => _BeigeButtonState();
}

class _BeigeButtonState extends State<BeigeButton> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          transform: Matrix4.translationValues(0, _h ? -2 : 0, 0),
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            gradient: C.beigeGradient,
            borderRadius: BorderRadius.circular(99),
            boxShadow: [BoxShadow(color: C.a(C.beige, _h ? .42 : .26), blurRadius: _h ? 34 : 26, offset: const Offset(0, 10))],
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (widget.icon != null) ...[Icon(widget.icon, size: 19, color: C.onBeige), const SizedBox(width: 10)],
            Text(widget.label, style: const TextStyle(color: C.onBeige, fontWeight: FontWeight.w700, fontSize: 16)),
            if (widget.trailingIcon != null) ...[const SizedBox(width: 10), Icon(widget.trailingIcon, size: 19, color: C.onBeige)],
          ]),
        ),
      ),
    );
  }
}

/// Outlined pill button.
class LineButton extends StatefulWidget {
  const LineButton({super.key, required this.label, required this.onTap, this.icon, this.light = false});
  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final bool light;

  @override
  State<LineButton> createState() => _LineButtonState();
}

class _LineButtonState extends State<LineButton> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    final color = _h ? C.beigeLight : C.ink;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: widget.light ? C.a(Colors.white, .04) : C.surface,
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: _h ? C.beige : C.line, width: 1.5),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (widget.icon != null) ...[Icon(widget.icon, size: 18, color: color), const SizedBox(width: 8)],
            Text(widget.label, style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 15)),
          ]),
        ),
      ),
    );
  }
}

/// Small square icon button (header, social links).
class IconSquare extends StatelessWidget {
  const IconSquare({super.key, required this.child, required this.onTap, this.tooltip, this.size = 44});
  final Widget child;
  final VoidCallback onTap;
  final String? tooltip;
  final double size;

  @override
  Widget build(BuildContext context) {
    final b = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        hoverColor: C.a(C.beige, .15),
        splashColor: C.a(C.beige, .20),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: C.a(C.surface, .6),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: C.a(C.line, 1.0)),
          ),
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
    return tooltip == null ? b : Tooltip(message: tooltip!, child: b);
  }
}

class Tag extends StatelessWidget {
  const Tag(this.text, {super.key, this.big = false});
  final String text;
  final bool big;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: big ? 14 : 10, vertical: big ? 8 : 4),
      decoration: BoxDecoration(
        color: big ? C.bg : C.a(C.beige, .10),
        borderRadius: BorderRadius.circular(big ? 12 : 8),
        border: big ? Border.all(color: C.line) : null,
      ),
      child: Text(text, style: TextStyle(color: big ? C.ink : C.beigeLight, fontSize: big ? 15 : 13, fontWeight: FontWeight.w600)),
    );
  }
}

/// Lays out children in an even grid with [cols] columns (wraps rows).
class Grid extends StatelessWidget {
  const Grid({super.key, required this.cols, required this.children, this.gap = 22});
  final int cols;
  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) {
    // One column: plain stacking. Equal-height rows (IntrinsicHeight) misjudge
    // wrapped chips on phones and cut the card off (yellow overflow stripes).
    if (cols <= 1) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (var i = 0; i < children.length; i++) ...[if (i > 0) SizedBox(height: gap), children[i]],
      ]);
    }
    final rows = <Widget>[];
    for (var i = 0; i < children.length; i += cols) {
      final cells = <Widget>[];
      for (var j = 0; j < cols; j++) {
        if (j > 0) cells.add(SizedBox(width: gap));
        cells.add(Expanded(child: i + j < children.length ? children[i + j] : const SizedBox()));
      }
      if (rows.isNotEmpty) rows.add(SizedBox(height: gap));
      rows.add(IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: cells)));
    }
    return Column(children: rows);
  }
}

/// Horizontal swipe row with arrow buttons (on wider screens) and soft fading edges.
/// Mouse drag works too, so it feels natural on desktop and phone.
class HCarousel extends StatefulWidget {
  const HCarousel({super.key, required this.height, required this.itemWidth, required this.children, this.gap = 18});
  final double height;
  final double itemWidth;
  final double gap;
  final List<Widget> children;

  @override
  State<HCarousel> createState() => _HCarouselState();
}

class _HCarouselState extends State<HCarousel> {
  final _sc = ScrollController();
  bool _start = true, _end = false;

  @override
  void initState() {
    super.initState();
    _sc.addListener(_update);
    WidgetsBinding.instance.addPostFrameCallback((_) => _update());
  }

  void _update() {
    if (!_sc.hasClients || !_sc.position.hasContentDimensions) return;
    final p = _sc.position;
    final s = p.pixels <= p.minScrollExtent + 4, e = p.pixels >= p.maxScrollExtent - 4;
    if (s != _start || e != _end) {
      setState(() {
        _start = s;
        _end = e;
      });
    }
  }

  void _step(int dir) {
    if (!_sc.hasClients) return;
    final p = _sc.position;
    final by = (widget.itemWidth + widget.gap) * (p.viewportDimension ~/ (widget.itemWidth + widget.gap)).clamp(1, 6);
    _sc.animateTo((p.pixels + dir * by).clamp(p.minScrollExtent, p.maxScrollExtent),
        duration: const Duration(milliseconds: 550), curve: Curves.easeOutCubic);
  }

  @override
  void dispose() {
    _sc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final phone = Bp.phone(context);
    final list = ScrollConfiguration(
      behavior: ScrollConfiguration.of(context).copyWith(
        dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse, PointerDeviceKind.trackpad, PointerDeviceKind.stylus},
        scrollbars: false,
      ),
      child: ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (r) => LinearGradient(
          colors: [_start ? Colors.black : Colors.transparent, Colors.black, Colors.black, _end ? Colors.black : Colors.transparent],
          stops: const [0, .05, .95, 1],
        ).createShader(r),
        child: SizedBox(
          height: widget.height,
          child: ListView.separated(
            controller: _sc,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(top: 12, bottom: 8),
            physics: const BouncingScrollPhysics(),
            itemCount: widget.children.length,
            separatorBuilder: (_, __) => SizedBox(width: widget.gap),
            itemBuilder: (_, i) => SizedBox(width: widget.itemWidth, child: widget.children[i]),
          ),
        ),
      ),
    );
    final ltr = Directionality.of(context) == TextDirection.ltr;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      list,
      const SizedBox(height: 14),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        if (!phone) ...[
          Opacity(
            opacity: _start ? .35 : 1,
            child: IconSquare(onTap: () => _step(-1), child: Icon(ltr ? Icons.arrow_back : Icons.arrow_forward, color: Colors.white, size: 20)),
          ),
          const SizedBox(width: 12),
        ],
        Text(phone ? '← swipe →' : '', style: const TextStyle(color: C.muted, fontSize: 13, letterSpacing: 1)),
        if (!phone) ...[
          const SizedBox(width: 12),
          Opacity(
            opacity: _end ? .35 : 1,
            child: IconSquare(onTap: () => _step(1), child: Icon(ltr ? Icons.arrow_forward : Icons.arrow_back, color: Colors.white, size: 20)),
          ),
        ],
      ]),
    ]);
  }
}
