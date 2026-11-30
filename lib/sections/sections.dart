import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../content.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/media.dart';

// ====================================================================== about

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final narrow = Bp.narrow(context);
    final phone = Bp.phone(context);

    final bio = Reveal(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        for (final p in S.bio)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text(context.tx(p), style: const TextStyle(fontSize: 17, color: C.muted, height: 1.65)),
          ),
        const SizedBox(height: 12),
        Grid(
          cols: phone ? 1 : 2,
          gap: 12,
          children: [
            for (final h in S.highlights)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: C.a(C.beige, .08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: C.a(C.beige, .16)),
                ),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Icon(Icons.check_rounded, color: C.beige, size: 19),
                  const SizedBox(width: 10),
                  Expanded(child: Text(context.tx(h), style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Color(0xFFEFE6DA)))),
                ]),
              ),
          ],
        ),
      ]),
    );

    final timeline = Reveal(
      delay: const Duration(milliseconds: 120),
      child: Column(children: [
        for (var i = 0; i < journey.length; i++)
          IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Column(children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: i == journey.length - 1 ? C.beige : C.surface2,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: C.a(C.beige, .4)),
                  ),
                  child: Text('${i + 1}',
                      style: TextStyle(fontWeight: FontWeight.w800, color: i == journey.length - 1 ? C.onBeige : C.beigeLight)),
                ),
                if (i < journey.length - 1)
                  Expanded(
                    child: Container(
                      width: 2,
                      decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [C.beige, C.line])),
                    ),
                  ),
              ]),
              const SizedBox(width: 18),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: i < journey.length - 1 ? 26 : 0, top: 2),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(context.tx(journey[i].title), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                    const SizedBox(height: 2),
                    Text(context.tx(journey[i].meta), style: const TextStyle(color: C.beigeLight, fontWeight: FontWeight.w600, fontSize: 14)),
                    const SizedBox(height: 6),
                    Text(context.tx(journey[i].text), style: const TextStyle(color: C.muted, fontSize: 15.5, height: 1.55)),
                  ]),
                ),
              ),
            ]),
          ),
      ]),
    );

    return Band(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHead(kicker: context.tx(S.aboutK), title: context.tx(S.aboutT)),
        narrow
            ? Column(children: [bio, const SizedBox(height: 40), timeline])
            : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: bio),
                const SizedBox(width: 64),
                Expanded(child: timeline),
              ]),
      ]),
    );
  }
}

// ====================================================================== SATR

class SatrSection extends StatefulWidget {
  const SatrSection({super.key});

  @override
  State<SatrSection> createState() => _SatrSectionState();
}

class _SatrSectionState extends State<SatrSection> {
  String _cat = 'all';

  @override
  Widget build(BuildContext context) {
    final narrow = Bp.narrow(context);
    final phone = Bp.phone(context);

    final overview = Reveal(
      child: HoverCard(
        padding: EdgeInsets.all(phone ? 22 : 34),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('مكتبة سطر', textDirection: TextDirection.rtl, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: C.beigeLight)),
          const SizedBox(height: 10),
          Text(context.tx(S.satrD), style: const TextStyle(fontSize: 17, color: C.muted, height: 1.65)),
          const SizedBox(height: 22),
          LayoutBuilder(builder: (context, box) {
            final per = box.maxWidth >= 560 ? 5 : 2;
            final cell = (box.maxWidth - 2) / per;
            return Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: C.line)),
              clipBehavior: Clip.antiAlias,
              child: Wrap(children: [
                for (final f in S.facts)
                  Container(
                    width: cell,
                    padding: const EdgeInsets.all(14),
                    decoration: const BoxDecoration(border: BorderDirectional(end: BorderSide(color: C.line), bottom: BorderSide(color: C.line))),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(context.tx(f[0]), style: const TextStyle(fontSize: 13, color: C.muted, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 2),
                      Text(context.tx(f[1]), style: const TextStyle(fontWeight: FontWeight.w700)),
                    ]),
                  ),
              ]),
            );
          }),
          const SizedBox(height: 28),
          Text(context.tx(S.featT), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 14),
          Grid(
            cols: phone ? 1 : 2,
            gap: 10,
            children: [
              for (final f in S.features)
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Padding(padding: EdgeInsets.only(top: 3), child: Icon(Icons.check_rounded, color: C.beige, size: 18)),
                  const SizedBox(width: 10),
                  Expanded(child: Text(context.tx(f), style: const TextStyle(fontSize: 15.5))),
                ]),
            ],
          ),
        ]),
      ),
    );

    final mine = Reveal(
      delay: const Duration(milliseconds: 120),
      child: HoverCard(
        highlight: true,
        padding: EdgeInsets.all(phone ? 22 : 32),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(context.tx(S.mineT), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
          const SizedBox(height: 8),
          Text(context.tx(S.mineP), style: const TextStyle(color: Color(0xFFB9B1A6), fontSize: 15, height: 1.5)),
          const SizedBox(height: 18),
          for (var i = 0; i < S.mine.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: C.a(C.beige, .18), borderRadius: BorderRadius.circular(9)),
                  child: Text('${i + 1}', style: const TextStyle(color: C.beigeLight, fontWeight: FontWeight.w800, fontSize: 14)),
                ),
                const SizedBox(width: 10),
                Expanded(child: Padding(padding: const EdgeInsets.only(top: 4), child: Text(context.tx(S.mine[i]), style: const TextStyle(fontSize: 15.5)))),
              ]),
            ),
          const Divider(color: Color(0x1FFFFFFF), height: 28),
          Text(context.tx(S.mineNote), style: const TextStyle(fontSize: 13.5, color: Color(0xFF9B9388), height: 1.5)),
        ]),
      ),
    );

    final shots = satrShots.where((s) => _cat == 'all' || s.category == _cat).toList();
    final viewable = satrShots.where((s) => s.image.isNotEmpty && (_cat == 'all' || s.category == _cat)).toList();

    return Band(
      color: C.bg2,
      border: true,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHead(kicker: context.tx(S.satrK), title: context.tx(S.satrT)),
        const _Showcase(),
        SizedBox(height: phone ? 40 : 64),
        narrow
            ? Column(children: [overview, const SizedBox(height: 24), mine])
            : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(flex: 5, child: overview),
                const SizedBox(width: 24),
                Expanded(flex: 3, child: mine),
              ]),

        // ---- gallery
        _SubHead(title: context.tx(S.galT), text: context.tx(S.galP)),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(children: [
            for (final c in ['all', ...shotCategories.keys])
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: ChoiceChip(
                  label: Text(c == 'all' ? context.tx(S.all) : context.tx(shotCategories[c]!)),
                  selected: _cat == c,
                  onSelected: (_) => setState(() => _cat = c),
                  showCheckmark: false,
                  backgroundColor: C.surface,
                  selectedColor: C.beige,
                  side: BorderSide(color: _cat == c ? C.beige : C.line),
                  shape: const StadiumBorder(),
                  labelStyle: TextStyle(fontWeight: FontWeight.w600, color: _cat == c ? C.onBeige : C.ink),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                ),
              ),
          ]),
        ),
        const SizedBox(height: 22),
        LayoutBuilder(builder: (context, box) {
          final cols = box.maxWidth < 640 ? 2 : 4;
          final gap = box.maxWidth < 640 ? 16.0 : 28.0;
          final tileW = ((box.maxWidth - gap * (cols - 1)) / cols).clamp(0.0, 230.0).toDouble();
          return Wrap(
            spacing: gap,
            runSpacing: gap,
            children: [
              for (final s in shots)
                SizedBox(
                  width: tileW,
                  child: _ShotTile(
                    shot: s,
                    onTap: s.video.isNotEmpty
                        ? () => showVideo(context, asset: s.video, title: context.tx(s.caption))
                        : (s.image.isNotEmpty ? () => showImages(context, viewable, viewable.indexOf(s)) : null),
                  ),
                ),
            ],
          );
        }),

        // ---- journey
        _SubHead(title: context.tx(S.flowT), text: context.tx(S.flowP)),
        const _Flow(),

        // ---- stack
        _SubHead(title: context.tx(S.stackT)),
        Wrap(spacing: 12, runSpacing: 12, children: [
          for (final t in S.stack)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              decoration: BoxDecoration(color: C.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: C.line)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Container(width: 10, height: 10, decoration: BoxDecoration(color: C.beige, borderRadius: BorderRadius.circular(3))),
                const SizedBox(width: 10),
                Text(context.tx(t), style: const TextStyle(fontWeight: FontWeight.w700)),
              ]),
            ),
        ]),
      ]),
    );
  }
}

/// Three fanned phones showing the real SATR screens.
class _Showcase extends StatelessWidget {
  const _Showcase();

  @override
  Widget build(BuildContext context) {
    final imgs = showcaseImages();
    if (imgs.isEmpty) return const SizedBox();
    // split the screenshots across the three phones
    List<String> pick(int k) => [for (var i = k; i < imgs.length; i += 3) imgs[i]];
    return LayoutBuilder(builder: (context, box) {
      final w = box.maxWidth;
      final center = math.min(w * .3, 250.0);
      final side = center * .84;
      final h = center * 19 / 9 + 40;
      Widget glow = Positioned.fill(
        child: DecoratedBox(
          decoration: BoxDecoration(gradient: RadialGradient(colors: [C.a(C.beige, .18), Colors.transparent], radius: .55)),
        ),
      );
      Widget sidePhone(int k, double deg, double dx) => Transform.translate(
            offset: Offset(dx, 28),
            child: Transform.rotate(
              angle: deg * math.pi / 180,
              child: SizedBox(
                width: side,
                child: Opacity(
                  opacity: .9,
                  child: ScreensPhone(images: pick(k), radius: 30, interval: Duration(milliseconds: 3600 + 400 * k)),
                ),
              ),
            ),
          );
      return Reveal(
        child: SizedBox(
          height: h,
          width: double.infinity,
          child: Stack(alignment: Alignment.center, clipBehavior: Clip.none, children: [
            glow,
            sidePhone(1, -7, -center * .62),
            sidePhone(2, 7, center * .62),
            SizedBox(
              width: center,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(34),
                  boxShadow: [BoxShadow(color: C.a(C.beige, .22), blurRadius: 60, spreadRadius: -10)],
                ),
                child: ScreensPhone(images: pick(0), radius: 34),
              ),
            ),
          ]),
        ),
      );
    });
  }
}

class _SubHead extends StatelessWidget {
  const _SubHead({required this.title, this.text});
  final String title;
  final String? text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: Bp.phone(context) ? 48 : 72, bottom: 18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: TextStyle(fontSize: Bp.phone(context) ? 22 : 28, fontWeight: FontWeight.w800, color: Colors.white)),
        if (text != null) ...[
          const SizedBox(height: 6),
          Text(text!, style: const TextStyle(color: C.muted, fontSize: 16)),
        ],
      ]),
    );
  }
}

class _ShotTile extends StatefulWidget {
  const _ShotTile({required this.shot, this.onTap});
  final Shot shot;
  final VoidCallback? onTap;

  @override
  State<_ShotTile> createState() => _ShotTileState();
}

class _ShotTileState extends State<_ShotTile> {
  bool _h = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.shot;
    final placeholder = Placeholder2(
      title: context.tx(shotCategories[s.category] ?? s.caption),
      subtitle: context.tx(S.soon),
    );
    return MouseRegion(
      cursor: widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Column(children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            transform: Matrix4.translationValues(0, _h && widget.onTap != null ? -6 : 0, 0),
            child: PhoneFrame(
              child: Stack(fit: StackFit.expand, children: [
                AssetOr(s.image, fallback: placeholder),
                if (s.video.isNotEmpty) const Center(child: PulsePlay(size: 54)),
              ]),
            ),
          ),
          const SizedBox(height: 10),
          Text(context.tx(s.caption), textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        ]),
      ),
    );
  }
}

class _Flow extends StatelessWidget {
  const _Flow();

  @override
  Widget build(BuildContext context) {
    final vertical = MediaQuery.sizeOf(context).width < 760;
    Widget station(int i) => Container(
          width: 58,
          height: 58,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: i == 5 ? C.beige : C.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: C.beige, width: 2),
          ),
          child: i == 5
              ? const Icon(Icons.check_rounded, color: C.onBeige)
              : Text('${i + 1}', style: const TextStyle(fontWeight: FontWeight.w800, color: C.beigeLight)),
        );

    if (vertical) {
      return Column(children: [
        for (var i = 0; i < S.flow.length; i++)
          IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Column(children: [
                station(i),
                if (i < S.flow.length - 1) Expanded(child: Container(width: 2, color: C.a(C.beige, .5))),
              ]),
              const SizedBox(width: 16),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(top: 17, bottom: i < S.flow.length - 1 ? 22 : 0),
                  child: Text(context.tx(S.flow[i]), style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15.5)),
                ),
              ),
            ]),
          ),
      ]);
    }
    return Stack(children: [
      Positioned(
        top: 28,
        left: 40,
        right: 40,
        child: Container(
          height: 2,
          decoration: const BoxDecoration(gradient: LinearGradient(colors: [C.phoneEdge, C.beige, C.phoneEdge])),
        ),
      ),
      Row(children: [
        for (var i = 0; i < S.flow.length; i++)
          Expanded(
            child: Column(children: [
              station(i),
              const SizedBox(height: 12),
              Text(context.tx(S.flow[i]), textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
            ]),
          ),
      ]),
    ]);
  }
}

// ====================================================================== demos

class DemosSection extends StatefulWidget {
  const DemosSection({super.key});

  @override
  State<DemosSection> createState() => _DemosSectionState();
}

class _DemosSectionState extends State<DemosSection> {
  List<DemoVideo> _videos = const [];
  bool _loaded = false;

  static final _videoExt = RegExp(r'\.(mp4|webm|mov|m4v)$', caseSensitive: false);
  static final _imageExt = ['.jpg', '.jpeg', '.png', '.webp'];

  @override
  void initState() {
    super.initState();
    _scan();
  }

  /// Lists every video bundled in assets/videos/ and merges it with the
  /// optional titles/descriptions written in content.dart.
  Future<void> _scan() async {
    var list = <DemoVideo>[for (final d in demoVideos) if (d.link.isNotEmpty) d];
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      final all = manifest.listAssets();
      final files = all.where((a) => a.startsWith('assets/videos/') && _videoExt.hasMatch(a)).toList()..sort();
      final configured = {for (final d in demoVideos) d.video: d};
      list = [
        for (final f in files)
          configured[f] ??
              DemoVideo(title: Tx(_titleFrom(f), ''), description: const Tx('', ''), video: f, poster: _posterFor(f, all)),
        for (final d in demoVideos)
          if (d.video.isEmpty && d.link.isNotEmpty) d,
      ];
    } catch (_) {}
    if (mounted) setState(() {
      _videos = list;
      _loaded = true;
    });
  }

  static String _base(String path) {
    final name = path.split('/').last;
    final dot = name.lastIndexOf('.');
    return dot > 0 ? name.substring(0, dot) : name;
  }

  static String _titleFrom(String path) => _base(path)
      .split(RegExp(r'[_\-\s]+'))
      .where((w) => w.isNotEmpty)
      .map((w) => w[0].toUpperCase() + w.substring(1))
      .join(' ');

  static String _posterFor(String video, List<String> all) {
    final stem = video.substring(0, video.lastIndexOf('.'));
    for (final ext in _imageExt) {
      for (final candidate in [stem + ext, stem + ext.toUpperCase()]) {
        if (all.contains(candidate)) return candidate;
      }
    }
    return '';
  }

  /// Shown until real videos are added: phone mockups with SATR screens.
  static const _placeholders = [
    DemoVideo(title: Tx('SATR – Customer app', ''), description: Tx('Video coming soon', ''), poster: 'assets/satr/home.jpg'),
    DemoVideo(title: Tx('SATR – Shopping & printing', ''), description: Tx('Video coming soon', ''), poster: 'assets/satr/products.jpg'),
    DemoVideo(title: Tx('SATR – Driver app', ''), description: Tx('Video coming soon', ''), poster: 'assets/satr/driver_route_map.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    final shown = (!_loaded || _videos.isNotEmpty) ? _videos : _placeholders;
    return Band(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHead(kicker: context.tx(S.demosK), title: context.tx(S.demosT), lead: context.tx(S.demosP)),
          LayoutBuilder(builder: (context, box) {
            final cols = box.maxWidth < 560 ? 1 : (box.maxWidth < 900 ? 2 : 3);
            const gap = 40.0;
            final itemW = ((box.maxWidth - gap * (cols - 1)) / cols).clamp(0.0, 290.0).toDouble();
            return SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: gap,
                runSpacing: 56,
                children: [
                  for (var i = 0; i < shown.length; i++)
                    SizedBox(
                      width: itemW,
                      child: Reveal(
                        key: ValueKey('${shown[i].video}${shown[i].poster}$i'),
                        delay: Duration(milliseconds: 90 * (i % 3)),
                        child: _VideoPhone(v: shown[i]),
                      ),
                    ),
                ],
              ),
            );
          }),
      ]),
    );
  }
}

class _VideoPhone extends StatelessWidget {
  const _VideoPhone({required this.v});
  final DemoVideo v;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Stack(alignment: Alignment.center, children: [
        // soft beige glow behind each phone
        Positioned.fill(
          child: Transform.scale(
            scale: 1.25,
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: RadialGradient(colors: [C.a(C.beige, .16), Colors.transparent], radius: .6)),
            ),
          ),
        ),
        PhoneVideo(asset: v.video, poster: v.poster, link: v.link, title: context.tx(v.title)),
      ]),
      const SizedBox(height: 22),
      Text(context.tx(v.title), textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
      if (context.tx(v.description).isNotEmpty) ...[
        const SizedBox(height: 4),
        Text(context.tx(v.description), textAlign: TextAlign.center, style: const TextStyle(color: C.muted, fontSize: 14.5)),
      ],
    ]);
  }
}

// ====================================================================== projects

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cols = w < 640 ? 1 : (w < 1000 ? 2 : 4);
    return Band(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHead(kicker: context.tx(S.projK), title: context.tx(S.projT), lead: context.tx(S.projP)),
        Grid(cols: cols, children: [
          for (var i = 0; i < projects.length; i++) Reveal(delay: Duration(milliseconds: 70 * i), child: _ProjectCard(p: projects[i], seed: i)),
        ]),
      ]),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.p, required this.seed});
  final Project p;
  final int seed;

  @override
  Widget build(BuildContext context) {
    final tint = [const Color(0xFF3A2E22), const Color(0xFF2B2A26), const Color(0xFF33291F), const Color(0xFF2A2420)][seed % 4];
    return HoverCard(
      padding: EdgeInsets.zero,
      onTap: p.link.isNotEmpty ? () => openUrl(p.link) : (p.repo.isNotEmpty ? () => openUrl(p.repo) : null),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: AssetOr(
            p.cover,
            fallback: Container(
              decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [C.bg2, tint])),
              child: Stack(children: [
                PositionedDirectional(
                  end: -30,
                  bottom: -40,
                  child: Container(width: 140, height: 140, decoration: BoxDecoration(shape: BoxShape.circle, color: C.a(C.beige, .14))),
                ),
                Center(
                  child: FractionallySizedBox(
                    heightFactor: .72,
                    child: AspectRatio(
                      aspectRatio: 104 / 150,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(color: C.phone, borderRadius: BorderRadius.circular(16), border: Border.all(color: C.phoneEdge, width: 2)),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: const Color(0xFFEFE4D6), borderRadius: BorderRadius.circular(10)),
                          child: Text(p.glyph, style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w800, color: Color(0xFF171513))),
                        ),
                      ),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(p.name, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: Colors.white)),
            const SizedBox(height: 8),
            Text(context.tx(p.description), style: const TextStyle(height: 1.55)),
            const SizedBox(height: 12),
            Wrap(spacing: 6, runSpacing: 6, children: [for (final t in p.tech) Tag(t)]),
            const SizedBox(height: 12),
            Text.rich(TextSpan(children: [
              TextSpan(text: '${context.tx(S.myRole)} ', style: const TextStyle(color: C.muted)),
              TextSpan(text: context.tx(p.role), style: const TextStyle(fontWeight: FontWeight.w700)),
            ]), style: const TextStyle(fontSize: 14)),
          ]),
        ),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Wrap(spacing: 8, runSpacing: 8, children: [
            if (p.video.isNotEmpty)
              BeigeButton(label: context.tx(S.watch), icon: Icons.play_arrow_rounded, onTap: () => showVideo(context, asset: p.video, title: p.name)),
            if (p.repo.isNotEmpty) LineButton(label: context.tx(S.viewProject), icon: Icons.code, onTap: () => openUrl(p.repo)),
          ]),
        ),
      ]),
    );
  }
}

// ====================================================================== skills

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    const icons = [Icons.phone_iphone_rounded, Icons.build_outlined, Icons.auto_awesome_outlined];
    return Band(
      color: C.bg2,
      border: true,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHead(kicker: context.tx(S.skillsK), title: context.tx(S.skillsT)),
        Grid(cols: Bp.narrow(context) ? 1 : 3, children: [
          for (var i = 0; i < skillGroups.length; i++)
            Reveal(
              delay: Duration(milliseconds: 80 * i),
              child: HoverCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: C.a(C.beige, .12),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: C.a(C.beige, .35)),
                    ),
                    child: Icon(icons[i % 3], color: C.beigeLight),
                  ),
                  const SizedBox(height: 16),
                  Text(context.tx(skillGroups[i].title), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: Colors.white)),
                  const SizedBox(height: 16),
                  Wrap(spacing: 8, runSpacing: 8, children: [for (final s in skillGroups[i].items) Tag(context.tx(s), big: true)]),
                ]),
              ),
            ),
        ]),
      ]),
    );
  }
}

// ====================================================================== experience

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Band(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHead(kicker: context.tx(S.xpK), title: context.tx(S.xpT)),
        Grid(cols: MediaQuery.sizeOf(context).width < 760 ? 1 : 2, children: [
          for (var i = 0; i < experience.length; i++)
            Reveal(
              delay: Duration(milliseconds: 80 * i),
              child: HoverCard(
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(color: C.a(C.beige, .10), borderRadius: BorderRadius.circular(16)),
                    child: Icon(i == 0 ? Icons.school_outlined : Icons.groups_outlined, color: C.beigeLight),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(context.tx(experience[i].title), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                      const SizedBox(height: 2),
                      Text(context.tx(experience[i].meta), style: const TextStyle(color: C.beigeLight, fontWeight: FontWeight.w600, fontSize: 15)),
                      const SizedBox(height: 8),
                      Text(context.tx(experience[i].text), style: const TextStyle(color: C.muted, height: 1.55)),
                    ]),
                  ),
                ]),
              ),
            ),
        ]),
      ]),
    );
  }
}

// ====================================================================== GitHub

class GithubSection extends StatelessWidget {
  const GithubSection({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cols = w < 640 ? 1 : (w < 1000 ? 2 : 4);
    return Band(
      color: C.bg,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHead(
          kicker: 'GitHub',
          title: context.tx(S.ghT),
          lead: context.tx(S.ghP),
          trailing: BeigeButton(label: context.tx(S.ghBtn), icon: Icons.code, onTap: () => openUrl(Profile.github)),
        ),
        Grid(cols: cols, gap: 16, children: [
          for (final r in repos)
            HoverCard(
              radius: 18,
              padding: const EdgeInsets.all(20),
              onTap: () => openUrl('${Profile.github}/${r.name}'),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Icon(Icons.data_object, size: 20, color: C.beigeLight),
                  const SizedBox(width: 10),
                  Expanded(child: Text(r.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17, color: Colors.white))),
                ]),
                const SizedBox(height: 8),
                Text(context.tx(r.description), style: const TextStyle(color: Color(0xFFB9B1A6), fontSize: 15)),
                const SizedBox(height: 12),
                Row(children: [
                  Container(width: 11, height: 11, decoration: BoxDecoration(shape: BoxShape.circle, color: r.language == 'Dart' ? C.beige : const Color(0xFF8B8F98))),
                  const SizedBox(width: 8),
                  Text(r.language, style: const TextStyle(color: Color(0xFF9B9388), fontSize: 14)),
                ]),
              ]),
            ),
        ]),
      ]),
    );
  }
}

// ====================================================================== contact

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _subject = TextEditingController();
  final _message = TextEditingController();

  @override
  void dispose() {
    for (final c in [_name, _email, _subject, _message]) {
      c.dispose();
    }
    super.dispose();
  }

  String get _body => '${_message.text.trim()}\n\n— ${_name.text.trim()} (${_email.text.trim()})';

  Future<void> _send() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    final uri = Uri.parse(
      'mailto:${Profile.email}?subject=${Uri.encodeComponent(_subject.text.trim())}&body=${Uri.encodeComponent(_body)}',
    );
    final messenger = ScaffoldMessenger.of(context);
    final readyText = context.tx(S.ready);
    final copyText = context.tx(S.copy);
    final copiedText = context.tx(S.copied);
    final full = 'To: ${Profile.email}\nSubject: ${_subject.text.trim()}\n\n$_body';
    try {
      await openUrl(uri.toString());
    } catch (_) {}
    messenger.showSnackBar(SnackBar(
      content: Text(readyText),
      duration: const Duration(seconds: 8),
      action: SnackBarAction(
        label: copyText,
        textColor: C.beige,
        onPressed: () async {
          await Clipboard.setData(ClipboardData(text: full));
          messenger.showSnackBar(SnackBar(content: Text(copiedText)));
        },
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final narrow = Bp.narrow(context);
    final phone = Bp.phone(context);

    Widget field(String label, TextEditingController c, String? Function(String) check,
        {int lines = 1, TextInputType? type, bool ltr = false}) {
      return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
        const SizedBox(height: 6),
        TextFormField(
          controller: c,
          minLines: lines,
          maxLines: lines == 1 ? 1 : 8,
          keyboardType: type,
          textDirection: ltr ? TextDirection.ltr : null,
          style: const TextStyle(fontSize: 16),
          validator: (v) => check((v ?? '').trim()),
        ),
      ]);
    }

    final nameF = field(context.tx(S.fName), _name, (v) => v.isEmpty ? context.tx(S.eName) : null);
    final emailF = field(context.tx(S.fEmail), _email,
        (v) => RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$').hasMatch(v) ? null : context.tx(S.eEmail),
        type: TextInputType.emailAddress, ltr: true);

    final form = Reveal(
      delay: const Duration(milliseconds: 120),
      child: HoverCard(
        padding: EdgeInsets.all(phone ? 22 : 34),
        child: Form(
          key: _form,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            phone
                ? Column(children: [nameF, const SizedBox(height: 16), emailF])
                : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: nameF), const SizedBox(width: 16), Expanded(child: emailF)]),
            const SizedBox(height: 16),
            field(context.tx(S.fSubject), _subject, (v) => v.isEmpty ? context.tx(S.eSubject) : null),
            const SizedBox(height: 16),
            field(context.tx(S.fMessage), _message, (v) => v.length < 10 ? context.tx(S.eMessage) : null, lines: 5),
            const SizedBox(height: 20),
            BeigeButton(label: context.tx(S.fSend), icon: Icons.mail_outline, onTap: _send),
          ]),
        ),
      ),
    );

    Widget contactRow(IconData? icon, String mono, String title, String sub, VoidCallback? onTap) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: HoverCard(
            radius: 16,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            onTap: onTap,
            child: Row(children: [
              Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: C.a(C.beige, .10), borderRadius: BorderRadius.circular(12)),
                child: icon != null
                    ? Icon(icon, color: C.beigeLight, size: 20)
                    : Text(mono, style: const TextStyle(color: C.beigeLight, fontWeight: FontWeight.w800, fontSize: 16)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text(sub, textDirection: TextDirection.ltr, style: const TextStyle(color: C.muted, fontSize: 13)),
                ]),
              ),
            ]),
          ),
        );

    final info = Reveal(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHead(kicker: context.tx(S.contactK), title: context.tx(S.contactT), lead: context.tx(S.contactP)),
        contactRow(null, 'in', 'LinkedIn', 'eman-salha', () => openUrl(Profile.linkedin)),
        contactRow(Icons.code, '', 'GitHub', 'github.com/Emansalha', () => openUrl(Profile.github)),
        contactRow(Icons.mail_outline, '', context.tx(S.fEmail), Profile.email, () => openUrl('mailto:${Profile.email}')),
      ]),
    );

    return Band(
      child: narrow
          ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [info, const SizedBox(height: 12), form])
          : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(flex: 9, child: info),
              const SizedBox(width: 64),
              Expanded(flex: 11, child: Padding(padding: const EdgeInsets.only(top: 8), child: form)),
            ]),
    );
  }
}

// ====================================================================== footer

class FooterSection extends StatelessWidget {
  const FooterSection({super.key, required this.onNav});
  final void Function(String id) onNav;

  @override
  Widget build(BuildContext context) {
    final g = Bp.gutter(context);
    const linkStyle = TextStyle(color: Color(0xFF9B9388), fontSize: 15);
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(color: Color(0xFF050505), border: Border(top: BorderSide(color: C.line))),
      padding: EdgeInsets.symmetric(horizontal: g, vertical: 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 28,
            runSpacing: 16,
            children: [
              Text(context.tx(S.footer), style: linkStyle),
              Wrap(spacing: 18, runSpacing: 6, children: [
                for (final e in [
                  MapEntry('about', S.navAbout),
                  MapEntry('satr', S.navSatr),
                  MapEntry('projects', S.navProjects),
                  MapEntry('contact', S.navContact),
                ])
                  InkWell(onTap: () => onNav(e.key), child: Text(context.tx(e.value), style: linkStyle)),
                InkWell(onTap: () => openUrl(Profile.github), child: const Text('GitHub', style: linkStyle)),
                InkWell(onTap: () => openUrl(Profile.linkedin), child: const Text('LinkedIn', style: linkStyle)),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}
