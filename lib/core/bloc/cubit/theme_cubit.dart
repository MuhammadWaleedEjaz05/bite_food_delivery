import 'package:bloc/bloc.dart';
import 'package:bite_food_delivery/core/storage/storage_helper.dart';
import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';

class ThemeState extends Equatable {
  final ThemeMode mode;
  final int accentIndex;

  const ThemeState({
    this.mode = ThemeMode.light,
    this.accentIndex = 0,
  });

  bool get isDarkMode => mode == ThemeMode.dark;

  ThemeState copyWith({ThemeMode? mode, int? accentIndex}) {
    return ThemeState(
      mode: mode ?? this.mode,
      accentIndex: accentIndex ?? this.accentIndex,
    );
  }

  @override
  List<Object?> get props => [mode, accentIndex];
}

class ThemeCubit extends Cubit<ThemeState> {
  final StorageHelper _storageHelper;

  ThemeCubit(this._storageHelper) : super(const ThemeState());

  int get activeIndex => switch (state.mode) {
    ThemeMode.dark => 0,
    ThemeMode.light => 1,
    ThemeMode.system => 2,
  };

  Future<void> loadThemeMode() async {
    final savedMode = await _storageHelper.getThemeMode();
    final savedAccent = await _storageHelper.getThemeIndex();
    if (isClosed) return;
    final mode = switch (savedMode) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      'system' => ThemeMode.system,
      _ => ThemeMode.light,
    };
    emit(ThemeState(mode: mode, accentIndex: savedAccent));
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(state.copyWith(mode: mode));
    await _storageHelper.setThemeMode(mode.name);
  }

  Future<void> setAccentIndex(int accentIndex) async {
    emit(state.copyWith(accentIndex: accentIndex));
    await _storageHelper.setThemeIndex(accentIndex);
  }

  Future<void> setDark() => setThemeMode(ThemeMode.dark);

  Future<void> setLight() => setThemeMode(ThemeMode.light);

  Future<void> setSystem() => setThemeMode(ThemeMode.system);

  Future<void> setByIndex(int index) {
    final mode = switch (index) {
      0 => ThemeMode.dark,
      1 => ThemeMode.light,
      _ => ThemeMode.system,
    };
    return setThemeMode(mode);
  }
}
