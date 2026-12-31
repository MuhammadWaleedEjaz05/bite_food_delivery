import 'package:bite_food_delivery/core/storage/storage_helper.dart';
import 'package:bite_food_delivery/features/authentication/bloc/states/remember_me_state.dart';
import 'package:bloc/bloc.dart';

/// Stores an optional email only. Authentication persistence belongs to Firebase.
class RememberMeCubit extends Cubit<RememberMeState> {
  final StorageHelper _storageHelper;

  RememberMeCubit(this._storageHelper)
    : super(
        RememberMeState(
          isRememberMe: _storageHelper.getRememberMeEnabledSync(),
          email: _storageHelper.getRememberMeEmailSync(),
        ),
      ) {
    load();
  }

  Future<void> load() async {
    final enabled = await _storageHelper.getRememberMeEnabled();
    final email = await _storageHelper.getRememberMeEmail();
    if (!isClosed) {
      emit(RememberMeState(isRememberMe: enabled, email: email));
    }
  }

  Future<void> toggleRememberMe(bool value, {String? email}) async {
    await _storageHelper.setRememberMe(enabled: value, email: email);
    if (!isClosed) {
      emit(
        RememberMeState(
          isRememberMe: value,
          email: value ? email?.trim() : null,
        ),
      );
    }
  }
}
