import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_check_state.freezed.dart';

@freezed
abstract class UpdateCheckState with _$UpdateCheckState {
  const factory UpdateCheckState.initial() = _UpdateCheckInitial;
  const factory UpdateCheckState.loading() = _UpdateCheckLoading;
  const factory UpdateCheckState.required({
    required String latestVersion,
    required String updateUrl,
  }) = _UpdateRequired;
  const factory UpdateCheckState.notRequired() = _UpdateNotRequired;
  const factory UpdateCheckState.error(String message) = _UpdateCheckError;
}
