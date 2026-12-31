import 'dart:async';
import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/features/cart/bloc/states/cart_state.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/entity/cart_item_entity.dart';
import 'package:bite_food_delivery/features/cart/domain/repository/cart_repository.dart';
import 'package:bite_food_delivery/features/checkout/data/models/checkout_quote_model.dart';
import 'package:bite_food_delivery/features/checkout/domain/entity/checkout_quote_entity.dart';
import 'package:bite_food_delivery/features/checkout/domain/repository/checkout_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'support/catalog_fixtures.dart';
import 'support/test_doubles.dart';

const cartLine = CartItemEntity(
  productID: 'dish',
  lineID: 'variant-large',
  product: dish,
  quantity: 2,
  selectedSize: 'Large',
);
CartEntity fixtureCart([String user = 'user']) =>
    CartEntity(cartID: 'cart', userID: user, cartItems: const [cartLine]);

class ControlledCart implements CartRepository {
  final streams = <String, StreamController<Either<Failures, CartEntity?>>>{};
  final calls = <({String user, String line, int expected, int quantity})>[];
  bool fails = false;
  Completer<void>? pending;
  @override
  Stream<Either<Failures, CartEntity?>> watch(String userId) => streams
      .putIfAbsent(
        userId,
        () => StreamController<Either<Failures, CartEntity?>>.broadcast(),
      )
      .stream;
  @override
  Future<Either<Failures, Unit>> add({
    required String userId,
    required CartItemEntity item,
  }) async => const Right(unit);
  @override
  Future<Either<Failures, Unit>> setQuantity({
    required String userId,
    required String cartId,
    required String lineId,
    required int expectedQuantity,
    required int quantity,
  }) async {
    calls.add((
      user: userId,
      line: lineId,
      expected: expectedQuantity,
      quantity: quantity,
    ));
    if (fails) return const Left(NetworkFailure('network'));
    await pending?.future;
    return const Right(unit);
  }

  Future<void> close() async {
    for (final stream in streams.values) {
      await stream.close();
    }
  }
}

class FakeCheckout implements CheckoutRepository {
  int reviews = 0, placements = 0;
  bool fails = false, stale = false;
  Completer<CheckoutQuoteEntity>? pendingQuote;
  Completer<String>? pendingOrder;
  String? lastQuote;
  CheckoutQuoteEntity result = CheckoutQuoteEntity(
    id: 'quote',
    currency: 'PKR',
    subtotalMinor: 105100,
    deliveryMinor: 10000,
    platformFeeMinor: 2000,
    totalMinor: 117100,
    expiresAt: DateTime(2030),
  );
  @override
  Future<Either<Failures, CheckoutQuoteEntity>> quote({
    required String cartId,
    required String addressId,
    required String requestId,
  }) async {
    reviews++;
    if (fails) return const Left(PaymentFailure('failed'));
    return Right(pendingQuote == null ? result : await pendingQuote!.future);
  }

  @override
  Future<Either<Failures, String>> placeCashOrder(String quoteId) async {
    placements++;
    lastQuote = quoteId;
    if (fails) return Left(PaymentFailure('failed', stale: stale));
    return Right(pendingOrder == null ? 'order' : await pendingOrder!.future);
  }
}

Future<void> tick() => Future<void>.delayed(Duration.zero);
void main() {
  test(
    'cart writes use variant line ID, suppress repeats and preserve items on failure',
    () async {
      final repo = ControlledCart();
      final c = buildTestCartCubit(repo);
      addTearDown(repo.close);
      addTearDown(c.close);
      c.initialize('user');
      repo.streams['user']!.add(Right(fixtureCart()));
      await tick();
      repo.pending = Completer<void>();
      final change = c.updateCartItem(
        cartID: 'cart',
        cartItem: cartLine.copyWith(quantity: 3),
      );
      await c.updateCartItem(
        cartID: 'cart',
        cartItem: cartLine.copyWith(quantity: 3),
      );
      expect(repo.calls, hasLength(1));
      expect(repo.calls.single.line, 'variant-large');
      expect(repo.calls.single.expected, 2);
      expect(
        c.state.whenOrNull(loaded: (_, pending, _) => pending),
        {'variant-large'},
      );
      repo.pending!.complete();
      await change;
      repo.fails = true;
      await c.updateCartItem(
        cartID: 'cart',
        cartItem: cartLine.copyWith(quantity: 3),
      );
      expect(c.state.cartItems, [cartLine]);
      expect(c.state.whenOrNull(loaded: (_, _, failed) => failed), true);
      expect(c.state.whenOrNull(loaded: (_, pending, _) => pending), isEmpty);
      expect(c.state.validForCheckout, false);
    },
  );
  test(
    'cart clears on account change and ignores late previous-account operations',
    () async {
      final repo = ControlledCart();
      final c = buildTestCartCubit(repo);
      addTearDown(repo.close);
      addTearDown(c.close);
      c.initialize('user');
      repo.streams['user']!.add(Right(fixtureCart()));
      await tick();
      repo.pending = Completer<void>();
      final pending = c.updateCartItem(
        cartID: 'cart',
        cartItem: cartLine.copyWith(quantity: 3),
      );
      c.initialize('other');
      expect(c.state, const CartState.loading());
      repo.streams['user']!.add(Right(fixtureCart()));
      repo.streams['other']!.add(const Right(null));
      repo.pending!.complete();
      await pending;
      await tick();
      expect(c.state, const CartState.empty());
      c.clearSession();
      expect(c.userId, isNull);
    },
  );
  test(
    'quantity limits and wrong cart identity never reach repository',
    () async {
      final repo = ControlledCart();
      final c = buildTestCartCubit(repo);
      addTearDown(repo.close);
      addTearDown(c.close);
      c.initialize('user');
      repo.streams['user']!.add(Right(fixtureCart()));
      await tick();
      await c.updateCartItem(
        cartID: 'wrong',
        cartItem: cartLine.copyWith(quantity: 3),
      );
      await c.updateCartItem(
        cartID: 'cart',
        cartItem: cartLine.copyWith(quantity: 100),
      );
      await c.updateCartItem(
        cartID: 'cart',
        cartItem: cartLine.copyWith(quantity: -1),
      );
      expect(repo.calls, isEmpty);
      await c.updateCartItem(
        cartID: 'cart',
        cartItem: cartLine.copyWith(quantity: 0),
      );
      expect(repo.calls.single.quantity, 0);
      repo.streams['user']!.add(const Right(null));
      await tick();
      expect(c.state, const CartState.empty());
    },
  );
  test(
    'checkout eligibility rejects mixed restaurants, unavailable items and pending changes',
    () {
      expect(CartState.loaded(cart: fixtureCart()).validForCheckout, true);
      expect(
        CartState.loaded(
          cart: fixtureCart(),
          pending: {'variant-large'},
        ).validForCheckout,
        false,
      );
      expect(
        CartState.loaded(
          cart: fixtureCart().copyWith(
            cartItems: [
              cartLine,
              cartLine.copyWith(product: dish.copyWith(restaurantId: 'other')),
            ],
          ),
        ).validForCheckout,
        false,
      );
      expect(
        CartState.loaded(
          cart: fixtureCart().copyWith(
            cartItems: [
              cartLine.copyWith(product: dish.copyWith(isAvailable: false)),
            ],
          ),
        ).validForCheckout,
        false,
      );
    },
  );
  test(
    'quote decode preserves minor units and rejects inconsistent totals',
    () {
      final data = {
        'quoteId': 'quote',
        'currency': 'PKR',
        'subtotalMinor': 105100,
        'deliveryMinor': 10000,
        'platformFeeMinor': 2000,
        'totalMinor': 117100,
        'expiresAt': 1893456000000,
      };
      expect(CheckoutQuoteModel.fromJson(data).toEntity().totalMinor, 117100);
      expect(
        () => CheckoutQuoteModel.fromJson({...data, 'totalMinor': 1}),
        throwsFormatException,
      );
      expect(
        () => CheckoutQuoteModel.fromJson({...data, 'currency': 'USD'}),
        throwsFormatException,
      );
    },
  );
  test(
    'quote requests coalesce and stale in-flight quotes cannot overwrite changed inputs',
    () async {
      final repo = FakeCheckout()..pendingQuote = Completer<CheckoutQuoteEntity>();
      final c = buildTestCheckoutCubit(repo);
      addTearDown(c.close);
      final pending = c.review('cart', 'address');
      await c.review('cart', 'address');
      expect(repo.reviews, 1);
      c.invalidate();
      repo.pendingQuote!.complete(repo.result);
      await pending;
      expect(c.state.quote, isNull);
      expect(c.state.busy, false);
    },
  );
  test(
    'placement retries the same quote and never submits twice concurrently',
    () async {
      final repo = FakeCheckout();
      final c = buildTestCheckoutCubit(repo);
      addTearDown(c.close);
      await c.review('cart', 'address');
      repo.fails = true;
      await c.place();
      expect(c.state.failed, true);
      expect(c.state.quote!.id, 'quote');
      repo.fails = false;
      repo.pendingOrder = Completer<String>();
      final placing = c.place();
      await c.place();
      expect(repo.placements, 2);
      expect(repo.lastQuote, 'quote');
      c.invalidate();
      expect(c.state.placing, true);
      repo.pendingOrder!.complete('order');
      await placing;
      expect(c.state.orderId, 'order');
      await c.place();
      expect(repo.placements, 2);
    },
  );
  test('expired and rejected quotes require review before ordering', () async {
    final repo = FakeCheckout();
    final c = buildTestCheckoutCubit(repo, now: () => DateTime(2031));
    addTearDown(c.close);
    await c.review('cart', 'address');
    await c.place();
    expect(c.state.stale, true);
    expect(repo.placements, 0);
    final second = buildTestCheckoutCubit(repo);
    addTearDown(second.close);
    await second.review('cart', 'address');
    repo.fails = true;
    repo.stale = true;
    await second.place();
    expect(second.state.stale, true);
    expect(second.state.quote, isNull);
  });
  test(
    'an uncertain placement can reconcile after cart changes and expiry',
    () async {
      final repo = FakeCheckout();
      var clock = DateTime(2029);
      final c = buildTestCheckoutCubit(repo, now: () => clock);
      addTearDown(c.close);
      await c.review('cart', 'address');
      repo.fails = true;
      await c.place();
      c.invalidate();
      expect(c.state.quote!.id, 'quote');
      clock = DateTime(2031);
      repo.fails = false;
      await c.place();
      expect(c.state.orderId, 'order');
      expect(repo.lastQuote, 'quote');
    },
  );
  test('closing while placing an order is safe', () async {
    final repo = FakeCheckout()..pendingOrder = Completer<String>();
    final c = buildTestCheckoutCubit(repo);
    await c.review('cart', 'address');
    final pending = c.place();
    await c.close();
    repo.pendingOrder!.complete('order');
    await pending;
  });
}
