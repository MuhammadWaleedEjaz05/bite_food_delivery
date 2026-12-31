import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/categories/bloc/states/categories_state.dart';
import 'package:bite_food_delivery/features/categories/domain/usecases/get_categories_usecase.dart';
import 'package:bloc/bloc.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  final GetCategoriesUsecase _getCategories;
  bool _loading = false;

  CategoriesCubit(this._getCategories) : super(const CategoriesState.initial());

  Future<void> loadCategories() async {
    if (_loading) return;
    _loading = true;
    final previousCategories = state.whenOrNull(
      loaded: (categories, _, _) => categories,
    );
    if (previousCategories != null) {
      emit(
        CategoriesState.loaded(
          categories: previousCategories,
          refreshing: true,
        ),
      );
    } else {
      emit(const CategoriesState.loading());
    }
    try {
      final result = await _getCategories(const NoParams());
      if (isClosed) return;
      result.fold(
        (_) => emit(
          previousCategories != null
              ? CategoriesState.loaded(
                  categories: previousCategories,
                  refreshFailed: true,
                )
              : const CategoriesState.error(error: 'catalog_unavailable'),
        ),
        (categories) => emit(
          CategoriesState.loaded(categories: List.unmodifiable(categories)),
        ),
      );
    } finally {
      _loading = false;
    }
  }

  Future<void> refreshCategories() => loadCategories();
}
