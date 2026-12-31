import 'package:bite_food_delivery/core/errors/failures.dart';
import 'package:bite_food_delivery/core/usecase/usecase.dart';
import 'package:bite_food_delivery/features/checkout/domain/repository/card_payment_gateway.dart';
import 'package:dartz/dartz.dart';

class PayCardOrderParams {
  final String quoteId;
  final bool cancel;

  const PayCardOrderParams({required this.quoteId, this.cancel = false});
}

class PayCardOrderUsecase extends Usecase<String?, PayCardOrderParams> {
  final CardPaymentGateway _gateway;

  PayCardOrderUsecase(this._gateway);

  bool get available => _gateway.available;

  @override
  Future<Either<Failures, String?>> call(PayCardOrderParams params) {
    return params.cancel
        ? _gateway.cancel(params.quoteId)
        : _gateway.pay(params.quoteId);
  }
}
