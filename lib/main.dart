import 'dart:ui' as ui;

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
          final isAr = lang.isAr;
          return MaterialApp(
            title: isAr ? 'إيمان صالحة – مطوّرة Flutter' : 'Eman Salha – Flutter Developer',
            debugShowCheckedModeBanner: false,
            theme: AppText.theme(isAr),
            locale: Locale(isAr ? 'ar' : 'en'),
            builder: (context, child) => Directionality(
              textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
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
    for (final id in ['home', 'about', 'satr', 'demos', 'projects', 'skills', 'experience', 'github', 'contact']) id: GlobalKey(),
  };

  static const _links = [
    MapEntry('about', S.navAbout),
    MapEntry('satr', S.navSatr),
    MapEntry('demos', S.navDemos),
    MapEntry('projects', S.navProjects),
    MapEntry('skills', S.navSkills),
    MapEntry('experience', S.navExperience),
    MapEntry('github', S.navGithub),
    MapEntry('contact', S.navContact),
  ];

  static const _headerH = 68.0;

  void _go(String id) {
    if (!_scroll.hasClients) return;
    final pos = _scroll.position;
    if (id == 'home') {
      _scroll.animateTo(0, duration: const Duration(milliseconds: 750), curve: Curves.easeInOutCubic);
      return;
    }
    final box = _keys[id]?.currentContext?.findRenderObject();
    if (box is! RenderBox) return;
    final target = (pos.pixels + box.localToGlobal(Offset.zero).dy - _headerH).clamp(0.0, pos.maxScrollExtent).toDouble();
    _scroll.animateTo(target, duration: const Duration(milliseconds: 750), curve: Curves.easeInOutCubic);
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
      floatingActionButton: _BackToTop(scroll: _scroll, onTap: () => _go('home')),
      body: Stack(children: [
        SingleChildScrollView(
          controller: _scroll,
          padding: const EdgeInsets.only(top: _headerH),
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
            _anchor('satr', const SatrSection()),
            _anchor('demos', const DemosSection()),
            _anchor('projects', const ProjectsSection()),
            _anchor('skills', const SkillsSection()),
            _anchor('experience', const ExperienceSection()),
            _anchor('github', const GithubSection()),
            _anchor('contact', const ContactSection()),
            FooterSection(onNav: _go),
          ]),
        ),
        // frosted header floating over the content + scroll progress line
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: ClipRect(
            child: BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Header(links: _links, onNav: _go, onMenu: () => _scaffold.currentState?.openEndDrawer()),
                _ScrollProgress(scroll: _scroll),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}

/// Thin beige line under the header showing how far the page is scrolled.
class _ScrollProgress extends StatelessWidget {
  const _ScrollProgress({required this.scroll});
  final ScrollController scroll;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: scroll,
      builder: (context, _) {
        var f = 0.0;
        if (scroll.hasClients && scroll.position.hasContentDimensions && scroll.position.maxScrollExtent > 0) {
          f = (scroll.offset / scroll.position.maxScrollExtent).clamp(0.0, 1.0).toDouble();
        }
        return SizedBox(
          height: 2,
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: FractionallySizedBox(
              widthFactor: f,
              heightFactor: 1,
              child: const DecoratedBox(decoration: BoxDecoration(gradient: C.beigeGradient)),
            ),
          ),
        );
      },
    );
  }
}

/// Round beige button that appears after scrolling down and returns to the top.
class _BackToTop extends StatelessWidget {
  const _BackToTop({required this.scroll, required this.onTap});
  final ScrollController scroll;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: scroll,
      builder: (context, _) {
        final show = scroll.hasClients && scroll.offset > 700;
        return AnimatedScale(
          scale: show ? 1 : 0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutBack,
          child: Tooltip(
            message: 'Back to top',
            child: Material(
              color: Colors.transparent,
              shape: const CircleBorder(),
              child: InkWell(
                onTap: onTap,
                customBorder: const CircleBorder(),
                child: Ink(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: C.beigeGradient,
                    boxShadow: [BoxShadow(color: C.a(C.beige, .35), blurRadius: 24, offset: const Offset(0, 8))],
                  ),
                  child: const Icon(Icons.arrow_upward_rounded, color: C.onBeige),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
