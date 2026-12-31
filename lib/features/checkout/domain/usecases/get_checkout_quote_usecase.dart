import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/checkout/domain/entity/checkout_quote_entity.dart';
import 'package:bite_food_delivery/features/checkout/domain/repository/checkout_repository.dart';
import 'package:dartz/dartz.dart';

class GetCheckoutQuoteParams {
  final String cartId;
  final String addressId;
  final String requestId;

  const GetCheckoutQuoteParams({
    required this.cartId,
    required this.addressId,
    required this.requestId,
  });
}

class GetCheckoutQuoteUsecase
    extends Usecase<CheckoutQuoteEntity, GetCheckoutQuoteParams> {
  final CheckoutRepository _repository;

  GetCheckoutQuoteUsecase(this._repository);

  @override
  Future<Either<Failures, CheckoutQuoteEntity>> call(
    GetCheckoutQuoteParams params,
  ) {
    return _repository.quote(
      cartId: params.cartId,
      addressId: params.addressId,
      requestId: params.requestId,
    );
  }
}
