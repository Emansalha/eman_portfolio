import 'package:flutter/material.dart';

import 'app_state.dart';
import 'content.dart';
import 'sections/hero.dart';
import 'sections/sections.dart';
import 'theme.dart';
import 'widgets/common.dart';

void main() {
  final lang = LangController();
  runApp(PortfolioApp(lang: lang));
  lang.load();
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key, required this.lang});
  final LangController lang;

  @override
  Widget build(BuildContext context) {
    return Lang(
      controller: lang,
      child: ListenableBuilder(
        listenable: lang,
        builder: (context, _) {
          return MaterialApp(
            title: 'Eman Salha – Flutter Developer',
            debugShowCheckedModeBanner: false,
            theme: AppText.theme(false),
            locale: const Locale('en'),
            builder: (context, child) => Directionality(
              textDirection: TextDirection.ltr,
              child: child!,
            ),
            home: const PortfolioPage(),
          );
        },
      ),
    );
  }
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scaffold = GlobalKey<ScaffoldState>();
  final _scroll = ScrollController();
  final _keys = {
    for (final id in ['home', 'about', 'book', 'satr', 'demos', 'skills', 'experience', 'github', 'contact']) id: GlobalKey(),
  };

  static const _links = [
    MapEntry('about', S.navAbout),
    MapEntry('book', S.navBook),
    MapEntry('satr', S.navSatr),
    MapEntry('demos', S.navDemos),
    MapEntry('skills', S.navSkills),
    MapEntry('experience', S.navExperience),
    MapEntry('github', S.navGithub),
    MapEntry('contact', S.navContact),
  ];

  void _go(String id) {
    final ctx = _keys[id]?.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 700), curve: Curves.easeInOutCubic);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Widget _anchor(String id, Widget child) => KeyedSubtree(key: _keys[id], child: child);

  @override
  Widget build(BuildContext context) {
    final cv = Profile.cv;
    return Scaffold(
      key: _scaffold,
      backgroundColor: C.bg,
      endDrawer: Drawer(
        backgroundColor: C.bg,
        child: SafeArea(
          child: ListView(padding: const EdgeInsets.all(16), children: [
            for (final l in _links)
              ListTile(
                title: Text(context.tx(l.value), style: const TextStyle(fontWeight: FontWeight.w600)),
                onTap: () {
                  Navigator.of(context).pop();
                  Future.delayed(const Duration(milliseconds: 250), () => _go(l.key));
                },
              ),
          ]),
        ),
      ),
      body: Column(children: [
        Header(links: _links, onNav: _go, onMenu: () => _scaffold.currentState?.openEndDrawer()),
        // Reading progress: a thin beige line that fills as the page scrolls.
        AnimatedBuilder(
          animation: _scroll,
          builder: (_, __) {
            final p = _scroll.hasClients && _scroll.position.hasContentDimensions && _scroll.position.maxScrollExtent > 0
                ? (_scroll.offset / _scroll.position.maxScrollExtent).clamp(0.0, 1.0)
                : 0.0;
            return Align(
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                widthFactor: p,
                child: Container(height: 2, decoration: const BoxDecoration(gradient: C.beigeGradient)),
              ),
            );
          },
        ),
        Expanded(
          child: Stack(children: [
            SingleChildScrollView(
            controller: _scroll,
            child: Column(children: [
              _anchor(
                'home',
                HeroSection(
                  onExplore: () => _go('satr'),
                  // Flutter web serves bundled assets under /assets/<path>.
                  onCv: cv.isEmpty ? null : () => openUrl(Uri.base.resolve('assets/$cv').toString()),
                ),
              ),
              const Marquee(),
              _anchor('about', const AboutSection()),
              _anchor('book', const BookSection()),
              _anchor('satr', const SatrSection()),
              _anchor('demos', const DemosSection()),
              _anchor('skills', const SkillsSection()),
              _anchor('experience', const ExperienceSection()),
              _anchor('github', const GithubSection()),
              _anchor('contact', const ContactSection()),
              FooterSection(onNav: _go),
            ]),
          ),
            // Back to top, shown after the first screen.
            PositionedDirectional(
              end: 20,
              bottom: 20,
              child: AnimatedBuilder(
                animation: _scroll,
                builder: (_, __) {
                  final show = _scroll.hasClients && _scroll.offset > 900;
                  return AnimatedScale(
                    scale: show ? 1 : 0,
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutBack,
                    child: Tooltip(
                      message: 'Back to top',
                      child: Material(
                        shape: const CircleBorder(),
                        elevation: 8,
                        color: Colors.transparent,
                        child: Ink(
                          width: 50,
                          height: 50,
                          decoration: const BoxDecoration(shape: BoxShape.circle, gradient: C.beigeGradient),
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () => _scroll.animateTo(0, duration: const Duration(milliseconds: 900), curve: Curves.easeInOutCubic),
                            child: const Icon(Icons.arrow_upward_rounded, color: C.onBeige),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}
