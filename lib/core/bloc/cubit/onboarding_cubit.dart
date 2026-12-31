import 'package:bloc/bloc.dart';
import 'package:bite_food_delivery/core/storage/storage_helper.dart';

class OnboardingCubit extends Cubit<bool> {
  final StorageHelper _storageHelper;

  OnboardingCubit(this._storageHelper) : super(false);

  bool get isCompleted => state;

  Future<void> loadOnboardingStatus() async {
    final completed = await _storageHelper.getOnboardingCompleted();
    if (isClosed) return;
    emit(completed);
  }

  Future<void> completeOnboarding() async {
    emit(true);
    await _storageHelper.setOnboardingCompleted(true);
  }

  Future<void> resetOnboarding() async {
    emit(false);
    await _storageHelper.setOnboardingCompleted(false);
  }
}
