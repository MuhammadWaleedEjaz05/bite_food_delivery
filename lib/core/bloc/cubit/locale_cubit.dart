import 'package:bloc/bloc.dart';
import 'package:bite_food_delivery/core/storage/storage_helper.dart';
import 'package:material_ui/material_ui.dart';

class LocaleCubit extends Cubit<Locale> {
  final StorageHelper _storageHelper;

  static const Set<String> _supportedCodes = {
    'en',
    'ar',
    'de',
    'es',
    'tr',
    'ur',
  };

  LocaleCubit(this._storageHelper) : super(const Locale('en'));

  Future<void> loadLocale() async {
    final savedCode = await _storageHelper.getLocale();
    if (isClosed) return;
    if (_supportedCodes.contains(savedCode)) {
      emit(Locale(savedCode));
    } else {
      emit(const Locale('en'));
    }
  }

  Future<void> setLocale(Locale locale) async {
    if (!_supportedCodes.contains(locale.languageCode)) return;
    emit(locale);
    await _storageHelper.setLocale(locale.languageCode);
  }

  Future<void> setByCode(String code) => setLocale(Locale(code));
}
