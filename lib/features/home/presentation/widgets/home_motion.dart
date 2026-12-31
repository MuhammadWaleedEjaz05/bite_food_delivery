import 'package:bite_food_delivery/core/helpers/environment_utils.dart';
import 'package:material_ui/material_ui.dart';

/// Returns true only when ambient/looping animations should run.
/// Keeps widget tests fast and respects OS reduced-motion settings.
bool shouldRunContinuousMotion(BuildContext context) =>
    !EnvironmentUtils.isTest && !MediaQuery.disableAnimationsOf(context);

/// Diagonal specular light sweep that glides softly across hero CTAs or badges.
class HomeShimmerSweep extends StatefulWidget {
  const HomeShimmerSweep({
    super.key,
    required this.child,
    this.radius = 24,
    this.duration = const Duration(milliseconds: 3200),
    this.intensity = 0.28,
  });

  final Widget child;
  final double radius;
  final Duration duration;
  final double intensity;

  @override
  State<HomeShimmerSweep> createState() => _HomeShimmerSweepState();
}

class _HomeShimmerSweepState extends State<HomeShimmerSweep>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _running = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_running) {
      _running = true;
      _controller.repeat();
    } else if (!run && _running) {
      _running = false;
      _controller
        ..stop()
        ..value = 0.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!shouldRunContinuousMotion(context)) return widget.child;
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.radius),
      child: Stack(
        alignment: Alignment.center,
        children: [
          widget.child,
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  // Sweep across during the first 38% of the cycle, rest quietly after.
                  final t = _controller.value;
                  if (t > 0.42) return const SizedBox.shrink();
                  final progress = (t / 0.42).clamp(0.0, 1.0);
                  final x = -1.6 + progress * 3.2;
                  return FractionallySizedBox(
                    widthFactor: 1.0,
                    heightFactor: 1.0,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment(x - 0.5, -1.0),
                          end: Alignment(x + 0.5, 1.0),
                          colors: [
                            Colors.white.withValues(alpha: 0.0),
                            Colors.white.withValues(alpha: widget.intensity),
                            Colors.white.withValues(alpha: 0.0),
                          ],
                          stops: const [0.2, 0.5, 0.8],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Crisp one-shot choreographed entrance (fade + slide + slight scale).
/// Plays cleanly without delayed timers that can dangle across route changes.
class HomeHeroEntrance extends StatefulWidget {
  const HomeHeroEntrance({
    super.key,
    required this.child,
    this.delayFraction = 0.0,
    this.offsetY = 22.0,
    this.duration = const Duration(milliseconds: 680),
  });

  final Widget child;
  final double delayFraction;
  final double offsetY;
  final Duration duration;

  @override
  State<HomeHeroEntrance> createState() => _HomeHeroEntranceState();
}

class _HomeHeroEntranceState extends State<HomeHeroEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _progress;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _progress = CurvedAnimation(
      parent: _controller,
      curve: Interval(
        widget.delayFraction.clamp(0.0, 0.7),
        1.0,
        curve: Curves.easeOutExpo,
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (shouldRunContinuousMotion(context)) {
      _controller.forward();
    } else {
      _controller.value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _progress,
    builder: (context, child) {
      final v = _progress.value;
      return Opacity(
        opacity: v.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, widget.offsetY * (1.0 - v)),
          child: Transform.scale(scale: 0.965 + 0.035 * v, child: child),
        ),
      );
    },
    child: widget.child,
  );
}
