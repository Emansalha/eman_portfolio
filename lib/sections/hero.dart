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
      _AvailableBadge(loop: loop),
      const SizedBox(height: 22),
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
      Wrap(
        spacing: 12,
        runSpacing: 12,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          _SocialBox(
            label: 'GitHub',
            icon: const Icon(Icons.code, color: Colors.white, size: 18),
            onTap: () => openUrl(Profile.github),
          ),
          _SocialBox(
            label: 'LinkedIn',
            icon: const _Mono('in'),
            onTap: () => openUrl(Profile.linkedin),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: C.a(C.surface, .6),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: C.a(C.line, 1.0)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.location_on_outlined, size: 16, color: C.beige),
                const SizedBox(width: 6),
                Text(
                  context.tx(S.location),
                  style: const TextStyle(color: Color(0xFFCFC7BC), fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    ]);
  }
}

/// "Available for opportunities" with a softly pulsing green dot.
class _AvailableBadge extends StatelessWidget {
  const _AvailableBadge({required this.loop});
  final Animation<double> loop;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 16, 8),
      decoration: BoxDecoration(
        color: C.a(C.surface, .7),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: C.a(C.beige, .25)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        AnimatedBuilder(
          animation: loop,
          builder: (_, __) {
            final t = (loop.value * 7) % 1;
            return SizedBox(
              width: 18,
              height: 18,
              child: Stack(alignment: Alignment.center, children: [
                Container(
                  width: 8 + 10 * t,
                  height: 8 + 10 * t,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFF34D399).withAlpha(((1 - t) * 90).round())),
                ),
                Container(width: 8, height: 8, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF34D399))),
              ]),
            );
          },
        ),
        const SizedBox(width: 8),
        Text(context.tx(S.available), style: const TextStyle(color: Color(0xFFE5DED4), fontWeight: FontWeight.w600, fontSize: 14)),
      ]),
    );
  }
}

class _SocialBox extends StatefulWidget {
  const _SocialBox({required this.label, required this.icon, required this.onTap});
  final String label;
  final Widget icon;
  final VoidCallback onTap;

  @override
  State<_SocialBox> createState() => _SocialBoxState();
}

class _SocialBoxState extends State<_SocialBox> {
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
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          decoration: BoxDecoration(
            color: C.a(C.surface, .6),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _h ? C.beige : C.a(C.line, 1.0), width: 1.5),
            boxShadow: _h
                ? [BoxShadow(color: C.a(C.beige, .2), blurRadius: 16, offset: const Offset(0, 4))]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              widget.icon,
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: TextStyle(
                  color: _h ? C.beigeLight : Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 14.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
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

/// Arch portrait with a floating phone showing a personal mini-app,
/// rotating beige orbits, soft glow, particles and a glass name card.
class _Stage extends StatelessWidget {
  const _Stage({required this.loop, required this.compact});
  final Animation<double> loop;
  final bool compact;

  @override
  Widget build(BuildContext context) {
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
        child: PhoneFrame(radius: 30, child: _ProfileScreen(loop: loop)),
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
            // floating glass tech chips
            for (final (i, t) in const [
              ('Flutter', Icons.flutter_dash, .00, .05),
              ('Dart', Icons.code_rounded, .80, .30),
              ('Firebase', Icons.local_fire_department_outlined, .50, .00),
            ].indexed)
              PositionedDirectional(
                start: w * t.$3,
                top: h * t.$4 + 8 * math.sin(v * math.pi * 2 * 2 + i * 1.7),
                child: _GlassChip(label: t.$1, icon: t.$2, compact: compact),
              ),
            // glass name card (bottom of the portrait, clear of the phone)
            PositionedDirectional(
              start: portraitStart + pw * (compact ? .05 : .22),
              end: endGap + pw * (compact ? .03 : .06),
              bottom: h * .06 + 4 * bob,
              child: _NameCard(compact: compact),
            ),
            // floating phone with a personal mini-app
            PositionedDirectional(
              start: 0,
              bottom: h * .02 + 10 * bob,
              width: phoneW,
              child: Transform.rotate(
                angle: (context.isAr ? 6 : -6) * math.pi / 180,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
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

/// A mini "portfolio app" drawn inside the hero phone: profile, skills,
/// projects (the highlighted one cycles) and a bottom bar.
/// Built at a fixed 300×633 design size and scaled to fit the phone.
class _ProfileScreen extends StatelessWidget {
  const _ProfileScreen({required this.loop});
  final Animation<double> loop;

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFFF3EEE7);
    const card = Color(0xFF181614);
    const skills = ['Flutter', 'Dart', 'Firebase', 'Git'];
    return Container(
      color: const Color(0xFF0E0D0C),
      child: FittedBox(
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: 300,
          height: 633,
          child: AnimatedBuilder(
            animation: loop,
            builder: (context, _) {
              final shown = math.min(3, projects.length);
              final active = shown == 0 ? 0 : (loop.value * 14 / 2.2).floor() % shown;
              return Padding(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  // status bar
                  Row(children: [
                    const Text('9:41', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ink)),
                    const Spacer(),
                    for (final wdt in [14.0, 12.0, 20.0])
                      Container(
                        margin: const EdgeInsets.only(left: 5),
                        width: wdt,
                        height: 8,
                        decoration: BoxDecoration(color: C.a(ink, .8), borderRadius: BorderRadius.circular(3)),
                      ),
                  ]),
                  const SizedBox(height: 26),
                  // profile header
                  Row(children: [
                    Container(
                      width: 56,
                      height: 56,
                      padding: const EdgeInsets.all(2.5),
                      decoration: const BoxDecoration(shape: BoxShape.circle, gradient: C.beigeGradient),
                      child: ClipOval(
                        child: AssetOr(
                          Profile.avatar,
                          alignment: const Alignment(0, -.3),
                          fallback: Container(color: C.surface2, alignment: Alignment.center, child: const Text('ES', style: TextStyle(color: C.beige, fontWeight: FontWeight.w800))),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Eman Salha', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: ink)),
                        SizedBox(height: 2),
                        Text('Computer Engineer', style: TextStyle(fontSize: 12.5, color: C.beigeLight)),
                      ]),
                    ),
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: C.a(C.beige, .5))),
                      child: const Icon(Icons.notifications_none_rounded, size: 18, color: C.beigeLight),
                    ),
                  ]),
                  const SizedBox(height: 22),
                  // highlight card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFFE8D5BC), Color(0xFFC9A57E), Color(0xFF8C6A4A)],
                      ),
                    ),
                    child: Row(children: [
                      const Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Mobile apps', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: C.onBeige)),
                          SizedBox(height: 4),
                          Text('Ideas into\nelegant apps', style: TextStyle(fontSize: 19, height: 1.15, fontWeight: FontWeight.w800, color: C.onBeige)),
                        ]),
                      ),
                      Transform.rotate(
                        angle: loop.value * math.pi * 2,
                        child: const Icon(Icons.auto_awesome, size: 34, color: C.onBeige),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 20),
                  const Text('Skills', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: ink)),
                  const SizedBox(height: 10),
                  Wrap(spacing: 7, runSpacing: 7, children: [
                    for (final sk in skills)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                        decoration: BoxDecoration(
                          color: C.a(C.beige, .12),
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(color: C.a(C.beige, .3)),
                        ),
                        child: Text(sk, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: C.beigeLight)),
                      ),
                  ]),
                  const SizedBox(height: 20),
                  Row(children: [
                    const Text('Projects', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: ink)),
                    const Spacer(),
                    Text('${projects.length}', style: TextStyle(fontSize: 12, color: C.a(ink, .6))),
                  ]),
                  const SizedBox(height: 10),
                  for (var i = 0; i < shown; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 450),
                      curve: Curves.easeOut,
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: i == active ? C.a(C.beige, .14) : card,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: i == active ? C.beige : const Color(0xFF26221E)),
                      ),
                      child: Row(children: [
                        Container(
                          width: 34,
                          height: 34,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: i == active ? C.beige : const Color(0xFF26221E),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(projects[i].glyph,
                              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: i == active ? C.onBeige : C.beigeLight)),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(projects[i].name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: ink)),
                            Text(projects[i].tech.join(' · '), style: TextStyle(fontSize: 10.5, color: C.a(ink, .55))),
                          ]),
                        ),
                        Icon(Icons.arrow_forward_ios_rounded, size: 12, color: i == active ? C.beige : C.a(ink, .35)),
                      ]),
                    ),
                  const Spacer(),
                  // bottom bar
                  Container(
                    height: 54,
                    decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFF26221E))),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                      for (final (idx, ic) in [Icons.home_rounded, Icons.grid_view_rounded, Icons.chat_bubble_outline_rounded, Icons.person_outline_rounded].indexed)
                        Container(
                          width: 40,
                          height: 34,
                          decoration: BoxDecoration(
                            color: idx == 0 ? C.beige : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(ic, size: 19, color: idx == 0 ? C.onBeige : C.a(ink, .6)),
                        ),
                    ]),
                  ),
                ]),
              );
            },
          ),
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
  const _NameCard({this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 18, vertical: compact ? 10 : 14),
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
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: compact ? 15 : 17, color: Colors.white)),
                const SizedBox(height: 2),
                Text(compact ? 'Flutter Developer' : 'Computer Engineer · Gaza',
                    maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: compact ? 11.5 : 13, color: C.a(C.beigeLight, .9))),
              ]),
            ),
            SizedBox(width: compact ? 6 : 10),
            Container(
              width: compact ? 30 : 38,
              height: compact ? 30 : 38,
              decoration: const BoxDecoration(shape: BoxShape.circle, gradient: C.beigeGradient),
              child: const Icon(Icons.north_east_rounded, size: 18, color: C.onBeige),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Small frosted-glass pill with an icon, floating around the portrait.
class _GlassChip extends StatelessWidget {
  const _GlassChip({required this.label, required this.icon, this.compact = false});
  final String label;
  final IconData icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(99),
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: compact ? 10 : 14, vertical: compact ? 6 : 8),
          decoration: BoxDecoration(
            color: C.a(const Color(0xFF14110E), .55),
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: C.a(C.beigeLight, .30)),
            boxShadow: [BoxShadow(color: C.a(Colors.black, .35), blurRadius: 18, offset: const Offset(0, 8))],
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: compact ? 14 : 16, color: C.beige),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(fontSize: compact ? 12 : 13.5, fontWeight: FontWeight.w700, color: C.ink)),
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
      // Only once the strip is laid out (jumping earlier threw an error at start-up).
      if (_sc.hasClients && _sc.position.hasContentDimensions) _sc.jumpTo(_sc.offset + 40 * dt);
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
