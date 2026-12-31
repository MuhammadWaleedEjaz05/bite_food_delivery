import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/app_update/bloc/states/update_check_state.dart';
import 'package:bite_food_delivery/features/app_update/domain/usecases/check_app_update_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UpdateCheckCubit extends Cubit<UpdateCheckState> {
  final CheckAppUpdateUsecase _checkAppUpdate;

  UpdateCheckCubit(this._checkAppUpdate)
    : super(const UpdateCheckState.initial()) {
    checkForUpdate();
  }

  Future<void> checkForUpdate() async {
    emit(const UpdateCheckState.loading());
    final result = await _checkAppUpdate(const NoParams());
    if (isClosed) return;
    result.fold(
      (failure) => emit(UpdateCheckState.error(failure.message)),
      (info) => emit(
        info.updateRequired
            ? UpdateCheckState.required(
                latestVersion: info.latestVersion,
                updateUrl: info.updateUrl,
              )
            : const UpdateCheckState.notRequired(),
      ),
    );
  }
}
