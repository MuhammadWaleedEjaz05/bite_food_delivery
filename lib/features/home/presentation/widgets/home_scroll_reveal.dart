import 'package:material_ui/material_ui.dart';
import 'home_motion.dart';

/// Continuously interpolates card opacity, scale, vertical lift, and inner
/// image parallax from live scroll position inside a `CustomScrollView`.
class HomeScrollReveal extends StatefulWidget {
  const HomeScrollReveal({
    super.key,
    required this.index,
    required this.builder,
  });

  final int index;
  final Widget Function(BuildContext context, double imageParallax) builder;

  @override
  State<HomeScrollReveal> createState() => _HomeScrollRevealState();
}

class _HomeScrollRevealState extends State<HomeScrollReveal> {
  ScrollPosition? _position;
  double _reveal = 1.0;
  double _parallax = 0.0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = Scrollable.maybeOf(context)?.position;
    if (_position != next) {
      _position?.removeListener(_onScroll);
      _position = next;
      _position?.addListener(_onScroll);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _computeMetrics();
    });
  }

  void _onScroll() {
    if (!mounted) return;
    _computeMetrics();
  }

  void _computeMetrics() {
    if (!shouldRunContinuousMotion(context)) {
      if (_reveal != 1.0 || _parallax != 0.0) {
        setState(() {
          _reveal = 1.0;
          _parallax = 0.0;
        });
      }
      return;
    }
    final renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return;
    final viewportHeight = MediaQuery.sizeOf(context).height;
    final top = renderObject.localToGlobal(Offset.zero).dy;
    final center = top + renderObject.size.height * 0.5;

    // Normalize position across viewport: 0 at top edge, 1 at bottom edge.
    final normalized = (center / viewportHeight).clamp(-0.5, 1.5);
    final parallax = ((normalized - 0.5) * 20.0).clamp(-12.0, 12.0);

    // Gentle reveal when entering from below the bottom fold.
    final enterProgress = ((viewportHeight * 1.06 - top) / 220.0).clamp(
      0.0,
      1.0,
    );
    final eased = Curves.easeOutCubic.transform(enterProgress);

    if ((eased - _reveal).abs() > 0.008 ||
        (parallax - _parallax).abs() > 0.15) {
      setState(() {
        _reveal = eased;
        _parallax = parallax;
      });
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final active = shouldRunContinuousMotion(context);
    final reveal = active ? _reveal : 1.0;
    final parallax = active ? _parallax : 0.0;
    return RepaintBoundary(
      child: Opacity(
        opacity: (0.28 + 0.72 * reveal).clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, 26.0 * (1.0 - reveal)),
          child: Transform.scale(
            scale: 0.94 + 0.06 * reveal,
            alignment: Alignment.center,
            child: widget.builder(context, parallax),
          ),
        ),
      ),
    );
  }
}
