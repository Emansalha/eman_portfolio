import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../app_state.dart';
import '../content.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/media.dart';

// ====================================================================== header

class Header extends StatelessWidget {
  const Header({super.key, required this.links, required this.onNav, required this.onMenu});
  final List<MapEntry<String, Tx>> links;
  final void Function(String id) onNav;
  final VoidCallback onMenu;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 1040;
    final g = Bp.gutter(context);
    return Container(
      height: 68,
      decoration: BoxDecoration(
        color: C.a(C.bg, .92),
        border: Border(bottom: BorderSide(color: C.a(C.beige, .14))),
      ),
      padding: EdgeInsets.symmetric(horizontal: g),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1340),
          child: Row(children: [
            InkWell(
              onTap: () => onNav('home'),
              borderRadius: BorderRadius.circular(30),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: C.beige, width: 1.5)),
                  alignment: Alignment.center,
                  child: const Text('ES', style: TextStyle(color: C.beige, fontWeight: FontWeight.w800, fontSize: 14, letterSpacing: .5)),
                ),
                const SizedBox(width: 10),
                Text(context.tx(Profile.name), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: Colors.white)),
              ]),
            ),
            const Spacer(),
            if (wide)
              for (final l in links)
                TextButton(
                  onPressed: () => onNav(l.key),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFCFC7BC),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                    textStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15),
                  ),
                  child: Text(context.tx(l.value)),
                ),
            if (!wide) ...[
              const SizedBox(width: 8),
              IconSquare(onTap: onMenu, tooltip: 'Menu', child: const Icon(Icons.menu, color: Colors.white, size: 20)),
            ],
          ]),
        ),
      ),
    );
  }
}

// ====================================================================== hero

class HeroSection extends StatefulWidget {
  const HeroSection({super.key, required this.onExplore, required this.onCv});
  final VoidCallback onExplore;
  final VoidCallback? onCv;

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> with SingleTickerProviderStateMixin {
  late final AnimationController _loop = AnimationController(vsync: this, duration: const Duration(seconds: 14))..repeat();

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final stacked = w < 900;
    final phone = w < 600;
    final g = Bp.gutter(context);

    final text = _HeroText(loop: _loop, onExplore: widget.onExplore, onCv: widget.onCv);
    final stage = SizedBox(height: phone ? 440 : (stacked ? 520 : 600), child: _Stage(loop: _loop, compact: phone));

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(color: C.bg),
      child: Stack(children: [
        Positioned.fill(child: CustomPaint(painter: _GridGlowPainter())),
        Padding(
          padding: EdgeInsets.fromLTRB(g, phone ? 32 : 72, g, phone ? 56 : 96),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1240),
              child: stacked
                  ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 480), child: stage)),
                      const SizedBox(height: 28),
                      text,
                    ])
                  : Row(children: [
                      Expanded(flex: 11, child: text),
                      const SizedBox(width: 56),
                      Expanded(flex: 9, child: stage),
                    ]),
            ),
          ),
        ),
      ]),
    );
  }
}

class _GridGlowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final glow = Paint()
      ..shader = RadialGradient(colors: [C.a(C.beige, .16), Colors.transparent])
          .createShader(Rect.fromCircle(center: Offset(size.width * .78, size.height * .32), radius: size.width * .45));
    canvas.drawRect(Offset.zero & size, glow);
    final glow2 = Paint()
      ..shader = RadialGradient(colors: [C.a(C.beigeDeep, .14), Colors.transparent])
          .createShader(Rect.fromCircle(center: Offset(0, size.height), radius: size.width * .35));
    canvas.drawRect(Offset.zero & size, glow2);
    final line = Paint()
      ..color = C.a(C.beige, .05)
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 64) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), line);
    }
    for (double y = 0; y < size.height; y += 64) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), line);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Slide extends GradientTransform {
  const _Slide(this.t);
  final double t;
  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) =>
      Matrix4.translationValues(bounds.width * (t * 2 - 1), 0, 0);
}

class _HeroText extends StatelessWidget {
  const _HeroText({required this.loop, required this.onExplore, required this.onCv});
  final Animation<double> loop;
  final VoidCallback onExplore;
  final VoidCallback? onCv;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final big = w < 600 ? 44.0 : (w < 1100 ? 60.0 : 76.0);
    final titleStyle = TextStyle(fontSize: big, fontWeight: FontWeight.w800, height: 1.06, letterSpacing: -1, color: Colors.white);

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(context.tx(S.hi1), style: titleStyle),
      AnimatedBuilder(
        animation: loop,
        builder: (_, child) {
          final t = (math.sin(loop.value * math.pi * 4) + 1) / 2;
          return ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (r) => LinearGradient(
              colors: const [Color(0xFFF3EEE7), C.beigeLight, C.beige, Color(0xFFF3EEE7)],
              stops: const [0, .35, .5, .7],
              tileMode: TileMode.mirror,
              transform: _Slide(t),
            ).createShader(r),
            child: child,
          );
        },
        child: Text(context.tx(S.hi2), style: titleStyle),
      ),
      const SizedBox(height: 16),
      Text(context.tx(S.role),
          style: TextStyle(fontSize: w < 600 ? 19 : 23, fontWeight: FontWeight.w600, color: C.beigeLight, height: 1.35)),
      const SizedBox(height: 18),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 580),
        child: Text(context.tx(S.intro), style: const TextStyle(fontSize: 17, color: Color(0xFFB9B1A6), height: 1.65)),
      ),
      const SizedBox(height: 22),
      Container(
        constraints: const BoxConstraints(maxWidth: 520),
        padding: const EdgeInsetsDirectional.only(start: 16),
        decoration: const BoxDecoration(border: BorderDirectional(start: BorderSide(color: C.beige, width: 3))),
        child: Text(context.tx(S.brand), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: Colors.white, height: 1.55)),
      ),
      const SizedBox(height: 30),
      Wrap(spacing: 12, runSpacing: 12, children: [
        BeigeButton(
          label: context.tx(S.explore),
          trailingIcon: Icons.arrow_forward, // flips automatically in Arabic
          onTap: onExplore,
        ),
        if (onCv != null) LineButton(label: context.tx(S.downloadCv), icon: Icons.download_rounded, light: true, onTap: onCv!),
      ]),
      const SizedBox(height: 26),
      Wrap(spacing: 10, runSpacing: 10, crossAxisAlignment: WrapCrossAlignment.center, children: [
        IconSquare(onTap: () => openUrl(Profile.linkedin), tooltip: 'LinkedIn', child: const _Mono('in')),
        IconSquare(onTap: () => openUrl(Profile.github), tooltip: 'GitHub', child: const Icon(Icons.code, color: Colors.white, size: 20)),
        const SizedBox(width: 4),
        Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.location_on_outlined, size: 18, color: Color(0xFFB9B1A6)),
          const SizedBox(width: 6),
          Text(context.tx(S.location), style: const TextStyle(color: Color(0xFFB9B1A6), fontSize: 15)),
        ]),
      ]),
    ]);
  }
}

/// Small bold letters used as a simple brand-free mark (e.g. LinkedIn "in").
class _Mono extends StatelessWidget {
  const _Mono(this.t);
  final String t;
  @override
  Widget build(BuildContext context) =>
      Text(t, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 17, height: 1));
}

/// Arch portrait with a floating phone that shows the real SATR screens,
/// rotating beige orbits, soft glow, particles and a glass name card.
class _Stage extends StatelessWidget {
  const _Stage({required this.loop, required this.compact});
  final Animation<double> loop;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final screens = showcaseImages();
    return LayoutBuilder(builder: (context, box) {
      final w = box.maxWidth;
      final h = box.maxHeight;
      final pw = math.min(w * .64, 400.0); // portrait width
      final phoneW = math.min(w * .34, 200.0); // phone width
      final endGap = w * .02;
      final portraitStart = w - endGap - pw; // distance from the start edge
      final ring = pw * 1.2;
      const arch = BorderRadius.only(
        topLeft: Radius.circular(220),
        topRight: Radius.circular(220),
        bottomLeft: Radius.circular(32),
        bottomRight: Radius.circular(32),
      );
      return AnimatedBuilder(
        animation: loop,
        child: ScreensPhone(images: screens, radius: 30),
        builder: (context, phone) {
          final v = loop.value;
          final drift = math.sin(v * math.pi * 2 * 1.5);
          final bob = math.sin(v * math.pi * 2 * 2);
          final ringStart = portraitStart + (pw - ring) / 2;
          return Stack(clipBehavior: Clip.none, children: [
            // breathing glow
            PositionedDirectional(
              start: ringStart,
              top: h * .06,
              child: Transform.scale(
                scale: 1 + .07 * drift,
                child: Container(
                  width: ring,
                  height: ring,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(colors: [C.a(C.beige, .24), Colors.transparent]),
                  ),
                ),
              ),
            ),
            // two counter-rotating orbits
            PositionedDirectional(
              start: ringStart,
              top: 0,
              child: Transform.rotate(
                angle: v * math.pi * 2,
                child: CustomPaint(size: Size.square(ring), painter: _OrbitPainter(dots: 1)),
              ),
            ),
            PositionedDirectional(
              start: ringStart + ring * .07,
              top: ring * .07,
              child: Transform.rotate(
                angle: -v * math.pi * 2 * 1.4,
                child: CustomPaint(size: Size.square(ring * .86), painter: _OrbitPainter(dots: 2, dashed: true)),
              ),
            ),
            // drifting outline arch
            PositionedDirectional(
              start: portraitStart + 14 + 6 * drift,
              width: pw,
              top: 14 - 6 * drift,
              bottom: h * .02 - 10 - 6 * drift,
              child: Container(decoration: BoxDecoration(borderRadius: arch, border: Border.all(color: C.a(C.beige, .5), width: 1.5))),
            ),
            // portrait
            PositionedDirectional(
              start: portraitStart,
              width: pw,
              top: h * .02,
              bottom: h * .02,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: arch,
                  border: Border.all(color: C.a(C.beige, .35)),
                  boxShadow: [BoxShadow(color: C.a(Colors.black, .6), blurRadius: 80, offset: const Offset(0, 40))],
                ),
                child: ClipRRect(
                  borderRadius: arch,
                  child: Stack(fit: StackFit.expand, children: [
                    AssetOr(
                      Profile.portrait,
                      alignment: const Alignment(0, -.4),
                      fallback: Container(
                        color: C.surface2,
                        alignment: Alignment.center,
                        child: const Text('ES', style: TextStyle(fontSize: 64, fontWeight: FontWeight.w800, color: C.beige)),
                      ),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: const [.5, 1],
                          colors: [Colors.transparent, C.a(C.bg, .75)],
                        ),
                      ),
                    ),
                  ]),
                ),
              ),
            ),
            // floating beige particles
            for (final p in const [
              [.40, .10, 6.0, 0.0],
              [.95, .24, 5.0, 1.3],
              [.97, .66, 8.0, 2.1],
              [.02, .20, 5.0, 3.0],
              [.30, .92, 6.0, 4.2],
            ])
              PositionedDirectional(
                start: w * p[0] - p[2] / 2,
                top: h * p[1] + 10 * math.sin(v * math.pi * 2 * 2 + p[3]),
                child: Container(
                  width: p[2],
                  height: p[2],
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: C.beigeLight,
                    boxShadow: [BoxShadow(color: C.a(C.beige, .8), blurRadius: 12)],
                  ),
                ),
              ),
            // glass name card (bottom of the portrait, clear of the phone)
            PositionedDirectional(
              start: portraitStart + pw * .22,
              end: endGap + pw * .06,
              bottom: h * .06 + 4 * bob,
              child: const _NameCard(),
            ),
            // floating phone with the real app screens
            PositionedDirectional(
              start: 0,
              bottom: h * .02 + 10 * bob,
              width: phoneW,
              child: Transform.rotate(
                angle: (context.isAr ? 6 : -6) * math.pi / 180,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const _AppPill(),
                  const SizedBox(height: 10),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(color: C.a(Colors.black, .6), blurRadius: 50, offset: const Offset(0, 30)),
                        BoxShadow(color: C.a(C.beige, .18), blurRadius: 40, spreadRadius: -6),
                      ],
                    ),
                    child: phone,
                  ),
                ]),
              ),
            ),
          ]);
        },
      );
    });
  }
}

/// Small glass label above the hero phone.
class _AppPill extends StatelessWidget {
  const _AppPill();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(99),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: C.a(const Color(0xFF14110E), .6),
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: C.a(C.beigeLight, .3)),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 7, height: 7, decoration: const BoxDecoration(color: C.beige, shape: BoxShape.circle)),
            const SizedBox(width: 8),
            const Text('Live from SATR', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: C.beigeLight)),
          ]),
        ),
      ),
    );
  }
}

class _OrbitPainter extends CustomPainter {
  _OrbitPainter({this.dots = 1, this.dashed = false});
  final int dots;
  final bool dashed;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final r = size.width / 2 - 4;
    final c = rect.center;
    if (dashed) {
      final p = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = C.a(C.beige, .22);
      const n = 72;
      for (var i = 0; i < n; i += 2) {
        canvas.drawArc(Rect.fromCircle(center: c, radius: r), i * 2 * math.pi / n, 2 * math.pi / n * .7, false, p);
      }
    } else {
      final p = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..shader = SweepGradient(colors: [Colors.transparent, C.a(C.beige, .75), Colors.transparent], stops: const [.45, .72, .92]).createShader(rect);
      canvas.drawCircle(c, r, p);
    }
    final dot = Paint()..color = C.beigeLight;
    final glow = Paint()
      ..color = C.a(C.beige, .6)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    for (var i = 0; i < dots; i++) {
      final a = math.pi * 2 * (.72 + i / dots);
      final o = c + Offset(math.cos(a), math.sin(a)) * r;
      canvas.drawCircle(o, 7, glow);
      canvas.drawCircle(o, 3.5, dot);
    }
  }

  @override
  bool shouldRepaint(covariant _OrbitPainter old) => old.dots != dots || old.dashed != dashed;
}

/// Frosted-glass card with name, title and an availability dot.
class _NameCard extends StatelessWidget {
  const _NameCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: C.a(const Color(0xFF14110E), .55),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: C.a(C.beigeLight, .28)),
          ),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Text(context.tx(Profile.name),
                    maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 17, color: Colors.white)),
                const SizedBox(height: 2),
                Text('Computer Engineer · Gaza',
                    maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: C.a(C.beigeLight, .9))),
              ]),
            ),
            const SizedBox(width: 10),
            Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(shape: BoxShape.circle, gradient: C.beigeGradient),
              child: const Icon(Icons.north_east_rounded, size: 18, color: C.onBeige),
            ),
          ]),
        ),
      ),
    );
  }
}

// ====================================================================== marquee

class Marquee extends StatefulWidget {
  const Marquee({super.key});

  @override
  State<Marquee> createState() => _MarqueeState();
}

class _MarqueeState extends State<Marquee> with SingleTickerProviderStateMixin {
  final _sc = ScrollController();
  late final Ticker _ticker;
  Duration _last = Duration.zero;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker((elapsed) {
      final dt = (elapsed - _last).inMicroseconds / 1e6;
      _last = elapsed;
      if (_sc.hasClients) _sc.jumpTo(_sc.offset + 40 * dt);
    })
      ..start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _sc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66,
      decoration: const BoxDecoration(color: C.bg2, border: Border.symmetric(horizontal: BorderSide(color: C.line))),
      child: ShaderMask(
        blendMode: BlendMode.dstIn,
        shaderCallback: (r) => const LinearGradient(
          colors: [Colors.transparent, Colors.black, Colors.black, Colors.transparent],
          stops: [0, .1, .9, 1],
        ).createShader(r),
        child: ListView.builder(
          controller: _sc,
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (_, i) => Row(mainAxisSize: MainAxisSize.min, children: [
            const SizedBox(width: 24),
            Text(marqueeWords[i % marqueeWords.length],
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: Bp.phone(context) ? 18 : 23, color: const Color(0xFFCFC7BC))),
            const SizedBox(width: 24),
            Container(width: 8, height: 8, decoration: const BoxDecoration(color: C.beige, shape: BoxShape.circle)),
          ]),
        ),
      ),
    );
  }
}
