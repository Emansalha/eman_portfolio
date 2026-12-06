import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_state.dart';
import '../content.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/media.dart';

// ====================================================================== about

/// Compact "bento" about: a short statement, three live numbers and four
/// milestones. No long timeline, nothing repeated from the Experience section.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final narrow = Bp.narrow(context);
    final phone = Bp.phone(context);

    final intro = Reveal(
      child: HoverCard(
        padding: EdgeInsets.all(phone ? 22 : 32),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (r) => const LinearGradient(colors: [Colors.white, C.beigeLight]).createShader(r),
            child: Text(context.tx(S.aboutLead),
                style: TextStyle(fontSize: phone ? 21 : 25, fontWeight: FontWeight.w700, height: 1.4, color: Colors.white)),
          ),
          const SizedBox(height: 14),
          Text(context.tx(S.aboutBody), style: const TextStyle(fontSize: 16.5, color: C.muted, height: 1.7)),
          const SizedBox(height: 22),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final h in S.highlights)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: C.a(C.beige, .08),
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(color: C.a(C.beige, .22)),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.check_rounded, color: C.beige, size: 15),
                  const SizedBox(width: 6),
                  Text(context.tx(h), style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5, color: Color(0xFFEFE6DA))),
                ]),
              ),
          ]),
        ]),
      ),
    );

    final stats = [
      (repos.length, S.statRepos, Icons.data_object),
      (satrShots.where((s) => s.image.isNotEmpty).length, S.statScreens, Icons.phone_iphone_rounded),
      (demoVideos.length, S.statDemos, Icons.play_circle_outline),
    ];
    Widget statTile(int i) => Reveal(
          delay: Duration(milliseconds: 100 * i),
          child: HoverCard(
            radius: 20,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Row(children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(color: C.a(C.beige, .12), borderRadius: BorderRadius.circular(14)),
                child: Icon(stats[i].$3, color: C.beigeLight, size: 22),
              ),
              const SizedBox(width: 14),
              CountUp(stats[i].$1),
              const SizedBox(width: 10),
              Expanded(
                child: Text(context.tx(stats[i].$2),
                    maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: C.muted, fontSize: 14.5, height: 1.3)),
              ),
            ]),
          ),
        );
    final statCol = Column(children: [
      for (var i = 0; i < stats.length; i++) ...[if (i > 0) const SizedBox(height: 14), statTile(i)],
    ]);

    const icons = [Icons.school_outlined, Icons.rocket_launch_outlined, Icons.groups_outlined, Icons.auto_awesome_outlined];
    final milestones = LayoutBuilder(builder: (context, box) {
      final cols = box.maxWidth < 520 ? 1 : (box.maxWidth < 900 ? 2 : 4);
      const gap = 14.0;
      final w = ((box.maxWidth - gap * (cols - 1)) / cols).floorToDouble();
      return Wrap(spacing: gap, runSpacing: gap, children: [
        for (var i = 0; i < journey.length; i++)
          SizedBox(
            width: w,
            child: Reveal(
              delay: Duration(milliseconds: 90 * i),
              child: HoverCard(
                radius: 20,
                highlight: i == journey.length - 1,
                padding: const EdgeInsets.all(18),
                child: Row(children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      gradient: i == journey.length - 1 ? C.beigeGradient : null,
                      color: i == journey.length - 1 ? null : C.a(C.beige, .10),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(icons[i % icons.length], size: 21, color: i == journey.length - 1 ? C.onBeige : C.beigeLight),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(context.tx(journey[i].title),
                          maxLines: 1, overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700, color: Colors.white)),
                      const SizedBox(height: 3),
                      Text(context.tx(journey[i].meta),
                          maxLines: 1, overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: C.beigeLight, fontWeight: FontWeight.w500, fontSize: 13)),
                    ]),
                  ),
                  Text('0${i + 1}', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: C.a(C.beige, .28))),
                ]),
              ),
            ),
          ),
      ]);
    });

    return Band(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHead(kicker: context.tx(S.aboutK), title: context.tx(S.aboutT)),
        narrow
            ? Column(children: [intro, const SizedBox(height: 14), statCol])
            : Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(flex: 13, child: intro),
                const SizedBox(width: 18),
                Expanded(flex: 7, child: statCol),
              ]),
        const SizedBox(height: 18),
        milestones,
      ]),
    );
  }
}

/// A number that counts up the first time it is built.
class CountUp extends StatelessWidget {
  const CountUp(this.value, {super.key});
  final int value;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value.toDouble()),
        duration: const Duration(milliseconds: 1600),
        curve: Curves.easeOutCubic,
        builder: (_, v, __) => ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (r) => C.beigeGradient.createShader(r),
          child: Text('${v.round()}', style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w800, height: 1, color: Colors.white)),
        ),
      );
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
          const Text('SATR Library', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: C.beigeLight)),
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
            for (final c in ['all', ...shotCategories.keys.where((k) => satrShots.any((s) => s.category == k))])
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
        Builder(builder: (context) {
          final w = phone ? 168.0 : 196.0;
          return HCarousel(
            key: ValueKey(_cat),
            itemWidth: w,
            height: w * 19 / 9 + 74,
            children: [
              for (final s in shots)
                _ShotTile(
                  shot: s,
                  onTap: s.video.isNotEmpty
                      ? () => showVideo(context, asset: s.video, title: context.tx(s.caption))
                      : (s.image.isNotEmpty ? () => showImages(context, viewable, viewable.indexOf(s)) : null),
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
          Text(context.tx(s.caption), textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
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
          Padding(
            padding: EdgeInsets.only(bottom: i < S.flow.length - 1 ? 22 : 0),
            child: IntrinsicHeight(
              child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Column(children: [
                  station(i),
                  if (i < S.flow.length - 1) Expanded(child: Container(width: 2, color: C.a(C.beige, .5))),
                ]),
                const SizedBox(width: 16),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 17),
                    child: Text(context.tx(S.flow[i]), style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15.5)),
                  ),
                ),
              ]),
            ),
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

class DemosSection extends StatelessWidget {
  const DemosSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Band(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHead(kicker: context.tx(S.demosK), title: context.tx(S.demosT), lead: context.tx(S.demosP)),
        Builder(builder: (context) {
          final w = Bp.phone(context) ? 230.0 : 260.0;
          return HCarousel(
            itemWidth: w,
            gap: 28,
            height: w * 19 / 9 + 120,
            children: [for (final v in demoVideos) _VideoPhone(v: v)],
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
      const SizedBox(height: 18),
      Text(context.tx(v.title), textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
      const SizedBox(height: 4),
      Text(context.tx(v.description), textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: C.muted, fontSize: 14.5)),
    ]);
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

// ====================================================================== book

/// "What Remains of Me": cover, story, price, buy + free sample buttons.
class BookSection extends StatelessWidget {
  const BookSection({super.key});

  void _emailOrder({bool receipt = false}) {
    openUrl('mailto:${Profile.email}'
        '?subject=${Uri.encodeComponent(receipt ? '${Book.orderSubject} – payment receipt' : Book.orderSubject)}'
        '&body=${Uri.encodeComponent(Book.orderBody)}');
  }

  void _binance(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: C.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: const BorderSide(color: C.line)),
        title: Text(ctx.tx(S.bookBinance), style: const TextStyle(fontWeight: FontWeight.w800)),
        content: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Center(
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: Image.asset(Book.usdtQr, width: 180, height: 180),
                ),
              ),
              const SizedBox(height: 16),
              const Text('USDT · ${Book.usdtNetwork}', style: TextStyle(color: C.muted, fontSize: 13)),
              const SizedBox(height: 4),
              const SelectableText(Book.usdtAddress,
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: C.beigeLight, letterSpacing: .3)),
              const SizedBox(height: 16),
              Text(ctx.tx(S.bookBinanceSteps), style: const TextStyle(color: C.ink, height: 1.7)),
            ]),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Clipboard.setData(const ClipboardData(text: Book.usdtAddress)),
            child: Text(ctx.tx(S.bookCopyId)),
          ),
          TextButton(
            onPressed: () => _emailOrder(receipt: true),
            child: Text(ctx.tx(S.bookEmailReceipt)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final narrow = Bp.narrow(context);
    final phone = Bp.phone(context);

    final cover = Reveal(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: phone ? 260 : 340),
        child: AspectRatio(
          aspectRatio: 1 / 1.414,
          child: Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: C.line),
              boxShadow: [BoxShadow(color: C.a(Colors.black, .6), blurRadius: 50, offset: const Offset(0, 24))],
            ),
            child: Image.asset(
              Book.cover,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: C.surface2),
            ),
          ),
        ),
      ),
    );

    final details = Reveal(
      delay: const Duration(milliseconds: 120),
      child: HoverCard(
        highlight: true,
        padding: EdgeInsets.all(phone ? 22 : 34),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Directionality(
            textDirection: TextDirection.rtl,
            child: SizedBox(
              width: double.infinity,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(Book.titleAr,
                    style: TextStyle(fontSize: phone ? 30 : 38, fontWeight: FontWeight.w800, color: Colors.white, height: 1.3)),
                const SizedBox(height: 4),
                Text(Book.subtitleAr, style: const TextStyle(fontSize: 17, color: C.beigeLight, height: 1.5)),
              ]),
            ),
          ),
          const SizedBox(height: 18),
          Text(context.tx(S.bookAbout), style: const TextStyle(fontSize: 16.5, color: C.muted, height: 1.7)),
          const SizedBox(height: 20),
          Wrap(spacing: 8, runSpacing: 8, children: [for (final f in S.bookFacts) Tag(context.tx(f))]),
          const SizedBox(height: 26),
          Text(Book.price, style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w800, color: C.beigeLight)),
          const SizedBox(height: 16),
          Wrap(spacing: 12, runSpacing: 12, children: [
            if (Book.paypalLink.isNotEmpty)
              BeigeButton(label: context.tx(S.bookPaypal), icon: Icons.shopping_bag_outlined, onTap: () => openUrl(Book.paypalLink)),
            if (Book.usdtAddress.isNotEmpty)
              BeigeButton(label: context.tx(S.bookBinance), icon: Icons.currency_bitcoin, onTap: () => _binance(context)),
            if (Book.paypalLink.isEmpty && Book.usdtAddress.isEmpty)
              BeigeButton(label: context.tx(S.bookBuy), icon: Icons.shopping_bag_outlined, onTap: _emailOrder),
            LineButton(
              label: context.tx(S.bookSample),
              icon: Icons.menu_book_outlined,
              // Flutter web serves bundled assets under /assets/<path>.
              onTap: () => openUrl(Uri.base.resolve('assets/${Book.sample}').toString()),
            ),
          ]),
          const SizedBox(height: 14),
          Text(context.tx(S.bookNote), style: const TextStyle(fontSize: 14, color: C.muted)),
        ]),
      ),
    );

    return Band(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SectionHead(kicker: context.tx(S.bookKicker), title: context.tx(S.bookTitle), lead: context.tx(S.bookLead)),
        if (narrow)
          Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Center(child: cover),
            const SizedBox(height: 32),
            details,
          ])
        else
          Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
            cover,
            const SizedBox(width: 56),
            Expanded(child: details),
          ]),
      ]),
    );
  }
}
