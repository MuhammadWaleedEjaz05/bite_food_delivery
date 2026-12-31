import 'package:bite_food_delivery/features/authentication/bloc/cubit/forgot_password_form_cubit.dart';
import 'package:bite_food_delivery/features/authentication/presentation/sections/forgot_password_actions_section.dart';
import 'package:bite_food_delivery/features/authentication/presentation/sections/forgot_password_form_section.dart';
import 'package:bite_food_delivery/features/authentication/presentation/sections/forgot_password_header_section.dart';
import 'package:bite_food_delivery/features/home/presentation/widgets/home_ambient_backdrop.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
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
    return BlocProvider(
      create: (_) => ForgotPasswordFormCubit(),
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
                  key: const PageStorageKey('forgot_password_screen'),
                  controller: _scrollController,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  slivers: const [
                    ForgotPasswordHeaderSection(),
                    ForgotPasswordFormSection(),
                    ForgotPasswordActionsSection(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
