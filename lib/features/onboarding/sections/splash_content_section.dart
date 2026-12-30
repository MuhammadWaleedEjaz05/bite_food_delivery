import 'package:bite_food_delivery/app/theme/app_hero_palette.dart';
import 'package:bite_food_delivery/features/home/widgets/home_motion.dart';
import 'package:bite_food_delivery/features/onboarding/bloc/first_time_launch_cubit.dart';
import 'package:bite_food_delivery/features/onboarding/bloc/first_time_launch_state.dart';
import 'package:bite_food_delivery/features/onboarding/widgets/splash_background.dart';
import 'package:bite_food_delivery/features/onboarding/widgets/splash_logo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SplashContentSection extends StatefulWidget {
  const SplashContentSection({super.key});

  @override
  State<SplashContentSection> createState() => _SplashContentSectionState();
}

class _SplashContentSectionState extends State<SplashContentSection>
    with TickerProviderStateMixin {
  late final AnimationController _timelineController;
  late final AnimationController _ambientController;
  bool _started = false;
  bool _runningAmbient = false;

  @override
  void initState() {
    super.initState();
    context.read<FirstTimeLaunchCubit>().checkFirstTimeLaunch();

    _timelineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2150),
    )..addStatusListener(_handleTimelineStatus);

    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 9),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final run = shouldRunContinuousMotion(context);
    if (run && !_runningAmbient) {
      _runningAmbient = true;
      _ambientController.repeat();
    } else if (!run && _runningAmbient) {
      _runningAmbient = false;
      _ambientController
        ..stop()
        ..value = 0.0;
    }

    if (!_started) {
      _started = true;
      if (run) {
        _timelineController.forward();
      } else {
        // Hold at the crisp fully-revealed hero frame for tests / reduced motion.
        _timelineController.value = 0.72;
      }
    }
  }

  void _handleTimelineStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed || !mounted) return;
    final cubit = context.read<FirstTimeLaunchCubit>();
    if (cubit.state is FirstTimeLaunched) {
      context.go('/onboarding');
    } else {
      context.go('/home');
    }
  }

  @override
  void dispose() {
    _timelineController
      ..removeStatusListener(_handleTimelineStatus)
      ..dispose();
    _ambientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_timelineController, _ambientController]),
      builder: (context, _) {
        final t = _timelineController.value;
        // Reveal quickly (0..0.38), hold proudly, softly fade on exit (0.88..1.0).
        final entrance = (t / 0.36).clamp(0.0, 1.0);
        final exit = t > 0.88
            ? (1.0 - ((t - 0.88) / 0.12)).clamp(0.0, 1.0)
            : 1.0;
        final railProgress = ((t - 0.10) / 0.78).clamp(0.0, 1.0);

        return Opacity(
          opacity: exit,
          child: Stack(
            children: [
              SplashBackground(
                entranceProgress: entrance,
                ambientPhase: _ambientController.value,
              ),
              SafeArea(
                child: Column(
                  children: [
                    const Spacer(),
                    SplashLogo(
                      entranceProgress: entrance,
                      ambientPhase: _ambientController.value,
                    ),
                    const Spacer(),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 72.w,
                        vertical: 34.h,
                      ),
                      child: _LaunchProgressRail(progress: railProgress),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _LaunchProgressRail extends StatelessWidget {
  const _LaunchProgressRail({required this.progress});
  final double progress;

  @override
  Widget build(BuildContext context) {
    final hero = AppHeroPalette.of(context);
    final eased = Curves.easeInOutCubic.transform(progress);

    return ClipRRect(
      borderRadius: BorderRadius.circular(8).r,
      child: Container(
        height: 4.h,
        width: double.infinity,
        color: hero.trackBg,
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: FractionallySizedBox(
            widthFactor: eased.clamp(0.04, 1.0),
            child: SizedBox(
              height: 4.h,
              width: double.infinity,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: hero.trackFill,
                  borderRadius: BorderRadius.circular(8).r,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
