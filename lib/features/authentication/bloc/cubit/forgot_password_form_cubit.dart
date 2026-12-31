import 'package:bite_food_delivery/features/authentication/bloc/states/forgot_password_form_state.dart';
import 'package:bite_food_delivery/features/authentication/bloc/cubit/user_auth_cubit.dart';
import 'package:bloc/bloc.dart';

class ForgotPasswordFormCubit extends Cubit<ForgotPasswordFormState> {
  ForgotPasswordFormCubit() : super(const ForgotPasswordFormState());

  void setEmail(String email) {
    emit(state.copyWith(email: email, emailError: () => null));
  }

  bool validate() {
    String? emailErr;

    if (state.email.trim().isEmpty) {
      emailErr = 'Please enter your email';
    } else if (!state.email.contains('@') || !state.email.contains('.')) {
      emailErr = 'Please enter a valid email address';
    }

    emit(state.copyWith(emailError: () => emailErr));
    return emailErr == null;
  }

  Future<void> submit(UserAuthCubit authCubit) async {
    if (!validate()) return;
    emit(state.copyWith(isSubmitted: true));
    await authCubit.resetPassword(state.email.trim());
  }
}
