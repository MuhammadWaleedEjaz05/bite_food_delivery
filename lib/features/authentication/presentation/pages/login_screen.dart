import 'package:bite_food_delivery/routes/app_navigation.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/login_form_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/remember_me_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/user_auth_state.dart';
import 'package:bite_food_delivery/features/authentication/presentation/sections/login_actions_section.dart';
import 'package:bite_food_delivery/features/authentication/presentation/sections/login_form_section.dart';
import 'package:bite_food_delivery/features/authentication/presentation/sections/login_header_section.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _scrollOffset = ValueNotifier<double>(0.0);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  void _handleScroll() {
    if (_scrollController.hasClients) {
      _scrollOffset.value = _scrollController.offset.clamp(0.0, 400.0);
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rememberedEmail = context.read<RememberMeCubit>().state.email ?? '';

    return BlocProvider(
      create: (_) => LoginFormCubit(initialEmail: rememberedEmail),
      child: BlocListener<UserAuthCubit, UserAuthState>(
        listener: (context, state) {
          state.whenOrNull(
            loggedIn: (_) => AppNavigation.finishSignIn(context),
          );
        },
        child: Scaffold(
          body: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            behavior: HitTestBehavior.translucent,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: HomeAmbientBackdrop(scrollOffset: _scrollOffset),
                ),
                SafeArea(
                  bottom: false,
                  child: CustomScrollView(
                    key: const PageStorageKey('login_screen'),
                    controller: _scrollController,
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    slivers: const [
                      LoginHeaderSection(),
                      LoginFormSection(),
                      LoginActionsSection(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
