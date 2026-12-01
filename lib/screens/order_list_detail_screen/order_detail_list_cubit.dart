import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/order_detail_list_response_model.dart';
import 'package:egmfoundation/screens/order_list_detail_screen/domain/order_detail_list_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/response/address_detail_response_model.dart';
import '../../network/api_enum.dart';

part 'order_detail_list_state.dart';

@Injectable()
class OrderDetailListCubit extends Cubit<OrderDetailListState> {
  OrderDetailListCubit(this.repository) : super(OrderDetailListInitial());
  final OrderDetailListRepository repository;
  AddressModel? billingAddressModel;
  AddressModel? shippingAddressModel;
  CombineModel? combineModel;
  OrderModel? orderDetail;

  Future<void> getOrderDetailList(int? id) async {
    emit(OrderDetailListLoading());
    final Either<ErrorException, OrderDetailListResponseModel?>
        orderDetailResult = await repository.getOrderDetailList(id);
    orderDetailResult.fold(
      (failure) => emit(OrderDetailListError(message: failure.message)),
      (response) => _handleOrdersResponse(response!),
    );
  }

  Future<void> _handleOrdersResponse(
      OrderDetailListResponseModel response) async {
    if (response.result != null) {
      orderDetail = response.orderModel;
      if (orderDetail != null) {
        await getBillingAndShippingDetails(orderDetail!);
      }
      emit(OrderDetailListSuccess());
    } else {
      emit(OrderDetailListError(message: response.message));
    }
  }

  Future<void> getBillingAndShippingDetails(OrderModel orderDetail) async {
    final billingResult =
        await repository.getBillingAddressDetail(orderDetail.billingAddressId);

    billingResult.fold(
      (failure) => emit(OrderDetailListError(message: failure.message)),
      (billingResponse) {
        billingAddressModel = billingResponse?.addressModel;
      },
    );

    final shippingResult = await repository
        .getShippingAddressDetail(orderDetail.shippingAddressId);

    shippingResult.fold(
      (failure) => emit(OrderDetailListError(message: failure.message)),
      (shippingResponse) {
        shippingAddressModel = shippingResponse?.addressModel;
      },
    );
    if (billingAddressModel != null && shippingAddressModel != null) {
      combineModel = CombineModel(
        billingAddressModel1: billingAddressModel,
        shippingAddressModel1: shippingAddressModel,
        orderDetail: orderDetail,
      );
      emit(OrderDetailListSuccess());
    }
  }
}

class CombineModel {
  AddressModel? billingAddressModel1;
  AddressModel? shippingAddressModel1;
  OrderModel? orderDetail;

  CombineModel(
      {this.billingAddressModel1,
      this.orderDetail,
      this.shippingAddressModel1});
}
