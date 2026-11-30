import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';

import '../app_state.dart';
import '../content.dart';
import '../theme.dart';
import 'common.dart';

/// Black phone body (with a notch) around [child].
class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.child, this.radius = 28, this.notch = true});
  final Widget child;
  final double radius;
  final bool notch;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 9 / 19,
      child: Container(
        padding: EdgeInsets.all(radius * .26),
        decoration: BoxDecoration(
          color: C.phone,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: C.phoneEdge, width: 1.5),
          boxShadow: [BoxShadow(color: C.a(Colors.black, .55), blurRadius: 30, offset: const Offset(0, 16))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(radius * .76),
          child: Stack(fit: StackFit.expand, children: [
            child,
            if (notch)
              Align(
                alignment: Alignment.topCenter,
                child: FractionallySizedBox(
                  widthFactor: .32,
                  child: Container(
                    margin: EdgeInsets.only(top: radius * .22),
                    height: radius * .55,
                    decoration: BoxDecoration(color: C.phone, borderRadius: BorderRadius.circular(radius)),
                  ),
                ),
              ),
          ]),
        ),
      ),
    );
  }
}

/// A video playing silently on loop inside a phone frame. Tap opens the full player.
class PhoneVideo extends StatefulWidget {
  const PhoneVideo({super.key, required this.asset, required this.title, this.poster = '', this.link = ''});
  final String asset;
  final String poster;
  final String title;
  final String link;

  @override
  State<PhoneVideo> createState() => _PhoneVideoState();
}

class _PhoneVideoState extends State<PhoneVideo> {
  VideoPlayerController? _c;
  bool _ok = false;
  bool _h = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    if (widget.asset.isEmpty) return;
    final c = VideoPlayerController.asset(widget.asset, videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true));
    _c = c;
    try {
      await c.initialize();
      if (c.value.hasError) return;
      await c.setVolume(0);
      await c.setLooping(true);
      await c.play();
      if (mounted) setState(() => _ok = true);
    } catch (_) {}
  }

  @override
  void dispose() {
    _c?.dispose();
    super.dispose();
  }

  Future<void> _open() async {
    final c = _c;
    if (_ok) await c?.pause();
    if (!mounted) return;
    if (widget.asset.isEmpty && widget.link.isNotEmpty) {
      await openUrl(widget.link);
    } else {
      await showVideo(context, asset: widget.asset, title: widget.title, link: widget.link);
    }
    if (_ok && mounted) await c?.play();
  }

  @override
  Widget build(BuildContext context) {
    final c = _c;
    final screen = _ok && c != null
        ? Container(
            color: Colors.black,
            child: FittedBox(
              fit: BoxFit.cover,
              clipBehavior: Clip.hardEdge,
              child: SizedBox(width: c.value.size.width, height: c.value.size.height, child: VideoPlayer(c)),
            ),
          )
        : AssetOr(
            widget.poster,
            fallback: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF1F1B17), Color(0xFF0D0C0B)]),
              ),
              child: CustomPaint(painter: StripePainter()),
            ),
          );
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: _open,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, _h ? -8 : 0, 0),
          child: PhoneFrame(
            radius: 34,
            child: Stack(fit: StackFit.expand, children: [
              screen,
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [.55, 1],
                    colors: [Colors.transparent, C.a(Colors.black, _ok ? .55 : .2)],
                  ),
                ),
              ),
              Align(
                alignment: _ok ? const Alignment(0, .86) : Alignment.center,
                child: PulsePlay(size: _ok ? 52 : 66),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Diagonal beige stripes used behind placeholders.
class StripePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = C.a(C.beige, .07)
      ..strokeWidth = 10;
    for (double x = -size.height; x < size.width; x += 20) {
      canvas.drawLine(Offset(x, size.height), Offset(x + size.height, 0), p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class Placeholder2 extends StatelessWidget {
  const Placeholder2({super.key, required this.title, required this.subtitle, this.icon = Icons.image_outlined});
  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF121110),
      child: CustomPaint(
        painter: StripePainter(),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon, color: C.beige, size: 30),
              const SizedBox(height: 10),
              Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              const SizedBox(height: 4),
              Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: C.muted, fontSize: 12.5)),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Image from assets, or [fallback] when the path is empty or the file is missing.
class AssetOr extends StatelessWidget {
  const AssetOr(this.path, {super.key, required this.fallback, this.fit = BoxFit.cover, this.alignment = Alignment.center});
  final String path;
  final Widget fallback;
  final BoxFit fit;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    if (path.isEmpty) return fallback;
    return Image.asset(
      path,
      fit: fit,
      alignment: alignment,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, __, ___) => fallback,
    );
  }
}

// ------------------------------------------------------------------ video

Future<void> showVideo(BuildContext context, {required String asset, required String title, String link = ''}) {
  return showDialog(
    context: context,
    barrierColor: C.a(Colors.black, .9),
    builder: (_) => Lang(controller: Lang.of(context), child: _VideoDialog(asset: asset, title: title, link: link)),
  );
}

class _VideoDialog extends StatefulWidget {
  const _VideoDialog({required this.asset, required this.title, required this.link});
  final String asset;
  final String title;
  final String link;

  @override
  State<_VideoDialog> createState() => _VideoDialogState();
}

class _VideoDialogState extends State<_VideoDialog> {
  VideoPlayerController? _c;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    if (widget.asset.isEmpty) {
      setState(() => _failed = true);
      return;
    }
    final c = VideoPlayerController.asset(widget.asset);
    _c = c;
    try {
      await c.initialize();
      if (!mounted) return;
      if (c.value.hasError) throw Exception(c.value.errorDescription);
      setState(() {});
      await c.play();
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  void dispose() {
    _c?.dispose();
    super.dispose();
  }

  List<Widget> _player(VideoPlayerController c) {
    final h = MediaQuery.sizeOf(context).height * .72;
    final phoneW = h * 9 / 19;
    void toggle() => c.value.isPlaying ? c.pause() : c.play();
    return [
      SizedBox(
        height: h,
        child: PhoneFrame(
          radius: 44,
          child: GestureDetector(
            onTap: toggle,
            child: Container(
              color: Colors.black,
              child: FittedBox(
                fit: BoxFit.contain,
                child: SizedBox(width: c.value.size.width, height: c.value.size.height, child: VideoPlayer(c)),
              ),
            ),
          ),
        ),
      ),
      const SizedBox(height: 14),
      SizedBox(
        width: phoneW + 120,
        child: ValueListenableBuilder<VideoPlayerValue>(
          valueListenable: c,
          builder: (_, v, __) => Row(children: [
            IconSquare(onTap: toggle, child: Icon(v.isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.white)),
            const SizedBox(width: 12),
            Expanded(
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: VideoProgressIndicator(
                  c,
                  allowScrubbing: true,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  colors: VideoProgressColors(playedColor: C.beige, bufferedColor: C.a(C.beige, .3), backgroundColor: C.line),
                ),
              ),
            ),
            const SizedBox(width: 12),
            IconSquare(
              onTap: () => c.setVolume(v.volume > 0 ? 0 : 1),
              child: Icon(v.volume > 0 ? Icons.volume_up : Icons.volume_off, color: Colors.white, size: 20),
            ),
          ]),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final c = _c;
    final ready = c != null && c.value.isInitialized && !_failed;
    final size = MediaQuery.sizeOf(context);
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 560, maxHeight: size.height * .96),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Row(children: [
            Expanded(child: Text(widget.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white))),
            IconSquare(onTap: () => Navigator.of(context).pop(), tooltip: 'Close', child: const Icon(Icons.close, color: Colors.white, size: 20)),
          ]),
          const SizedBox(height: 14),
          if (_failed)
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(color: C.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: C.line)),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.videocam_off_outlined, color: C.beige, size: 36),
                const SizedBox(height: 12),
                Text(context.tx(S.videoMissing), textAlign: TextAlign.center),
                if (widget.link.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  BeigeButton(label: context.tx(S.openLink), icon: Icons.open_in_new, onTap: () => openUrl(widget.link)),
                ],
              ]),
            )
          else if (!ready)
            const Padding(padding: EdgeInsets.all(60), child: CircularProgressIndicator(color: C.beige))
          else
            ..._player(c!),
        ]),
      ),
    );
  }
}

// ------------------------------------------------------------------ image lightbox

Future<void> showImages(BuildContext context, List<Shot> shots, int start) {
  return showDialog(
    context: context,
    barrierColor: C.a(Colors.black, .92),
    builder: (_) => Lang(controller: Lang.of(context), child: _Lightbox(shots: shots, start: start)),
  );
}

class _Lightbox extends StatefulWidget {
  const _Lightbox({required this.shots, required this.start});
  final List<Shot> shots;
  final int start;

  @override
  State<_Lightbox> createState() => _LightboxState();
}

class _LightboxState extends State<_Lightbox> {
  late final PageController _pc = PageController(initialPage: widget.start);
  late int _i = widget.start;

  void _go(int d) {
    final n = (_i + d) % widget.shots.length;
    _pc.animateToPage(n < 0 ? n + widget.shots.length : n, duration: const Duration(milliseconds: 350), curve: Curves.easeOutCubic);
  }

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowRight): () => _go(rtl ? -1 : 1),
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _go(rtl ? 1 : -1),
      },
      child: Focus(
        autofocus: true,
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(12),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: IconSquare(onTap: () => Navigator.of(context).pop(), child: const Icon(Icons.close, color: Colors.white, size: 20)),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * .78,
              child: Row(children: [
                if (widget.shots.length > 1)
                  IconSquare(onTap: () => _go(-1), child: const Icon(Icons.chevron_left, color: Colors.white)),
                Expanded(
                  child: PageView.builder(
                    controller: _pc,
                    itemCount: widget.shots.length,
                    onPageChanged: (i) => setState(() => _i = i),
                    itemBuilder: (_, i) => Center(
                      child: Container(
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(26), border: Border.all(color: C.phone, width: 6)),
                        clipBehavior: Clip.antiAlias,
                        child: Image.asset(widget.shots[i].image, fit: BoxFit.contain),
                      ),
                    ),
                  ),
                ),
                if (widget.shots.length > 1)
                  IconSquare(onTap: () => _go(1), child: const Icon(Icons.chevron_right, color: Colors.white)),
              ]),
            ),
            const SizedBox(height: 12),
            Text(context.tx(widget.shots[_i].caption), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          ]),
        ),
      ),
    );
  }
}

/// Play button with a pulsing beige ring.
class PulsePlay extends StatefulWidget {
  const PulsePlay({super.key, this.size = 68});
  final double size;

  @override
  State<PulsePlay> createState() => _PulsePlayState();
}

class _PulsePlayState extends State<PulsePlay> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, __) {
        final t = (_c.value / .7).clamp(0.0, 1.0).toDouble();
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: C.beigeGradient,
            boxShadow: [BoxShadow(color: C.a(C.beige, .5 * (1 - t)), spreadRadius: 18 * t)],
          ),
          child: Icon(Icons.play_arrow_rounded, color: C.onBeige, size: widget.size * .5),
        );
      },
    );
  }
}

/// Phone mockup that cross-fades through real app screenshots.
class ScreensPhone extends StatefulWidget {
  const ScreensPhone({super.key, required this.images, this.interval = const Duration(milliseconds: 3200), this.radius = 30, this.startAt = 0});
  final List<String> images;
  final Duration interval;
  final double radius;
  final int startAt;

  @override
  State<ScreensPhone> createState() => _ScreensPhoneState();
}

class _ScreensPhoneState extends State<ScreensPhone> {
  late int _i = widget.images.isEmpty ? 0 : widget.startAt % widget.images.length;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    if (widget.images.length > 1) {
      _t = Timer.periodic(widget.interval, (_) {
        if (mounted) setState(() => _i = (_i + 1) % widget.images.length);
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final p in widget.images) {
      precacheImage(AssetImage(p), context).catchError((_) {});
    }
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PhoneFrame(
      radius: widget.radius,
      child: widget.images.isEmpty
          ? Container(color: C.cream)
          : AnimatedSwitcher(
              duration: const Duration(milliseconds: 700),
              switchInCurve: Curves.easeOutCubic,
              transitionBuilder: (child, a) => FadeTransition(
                opacity: a,
                child: ScaleTransition(scale: Tween(begin: 1.04, end: 1.0).animate(a), child: child),
              ),
              child: AssetOr(
                widget.images[_i],
                key: ValueKey(_i),
                alignment: Alignment.topCenter,
                fallback: Container(color: C.cream),
              ),
            ),
    );
  }
}

/// Screenshots used in the hero phone and the SATR showcase.
List<String> showcaseImages({Set<String> skip = const {'splash', 'checkout'}}) =>
    [for (final s in satrShots) if (s.image.isNotEmpty && !skip.contains(s.category)) s.image];
