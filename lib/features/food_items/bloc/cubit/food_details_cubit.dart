import 'package:bite_food_delivery/features/cart/domain/entity/cart_item_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/usecases/add_cart_item_usecase.dart';
import 'package:bite_food_delivery/features/food_items/bloc/states/food_details_state.dart';
import 'package:bite_food_delivery/features/food_items/domain/entity/food_detail_arguments.dart';
import 'package:bloc/bloc.dart';

class FoodDetailsCubit extends Cubit<FoodDetailsState> {
  final FoodDetailArguments arguments;
  final AddCartItemUsecase _addCartItem;
  final String? Function() _userId;

  FoodDetailsCubit(this.arguments, this._addCartItem, this._userId)
    : super(FoodDetailsState(selectedSize: arguments.item.sizes.firstOrNull));

  bool get available =>
      arguments.restaurantOpen && arguments.item.isAvailable != false;

  double get total => arguments.item.price * state.quantity;

  void selectSize(String size) {
    if (state.submitting || !arguments.item.sizes.contains(size)) return;
    emit(state.copyWith(selectedSize: size, result: FoodActionResult.idle));
  }

  void toggleFlavor(String flavor) {
    if (state.submitting || !arguments.item.flavors.containsKey(flavor)) return;
    final flavors = {...state.flavors};
    if (!flavors.add(flavor)) flavors.remove(flavor);
    emit(
      state.copyWith(
        flavors: Set.unmodifiable(flavors),
        result: FoodActionResult.idle,
      ),
    );
  }

  void setQuantity(int quantity) {
    if (state.submitting || quantity < 1 || quantity > 99) return;
    emit(state.copyWith(quantity: quantity, result: FoodActionResult.idle));
  }

  Future<void> addToCart() async {
    if (state.submitting) return;
    if (!available) {
      emit(state.copyWith(result: FoodActionResult.unavailable));
      return;
    }
    final userId = _userId();
    if (userId == null || userId.isEmpty) {
      emit(state.copyWith(result: FoodActionResult.signInRequired));
      return;
    }
    emit(state.copyWith(submitting: true, result: FoodActionResult.idle));
    final flavors = state.flavors.toList()..sort();
    final result = await _addCartItem(
      AddCartItemParams(
        userId: userId,
        item: CartItemEntity(
          productID: arguments.item.id,
          product: arguments.item,
          quantity: state.quantity,
          selectedSize: state.selectedSize,
          selectedFlavor: flavors.isEmpty ? null : flavors.join(', '),
          selectedFlavors: List.unmodifiable(flavors),
        ),
      ),
    );
    if (isClosed) return;
    result.fold(
      (_) => emit(
        state.copyWith(submitting: false, result: FoodActionResult.failed),
      ),
      (_) => emit(
        state.copyWith(submitting: false, result: FoodActionResult.added),
      ),
    );
  }
}
