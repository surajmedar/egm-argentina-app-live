import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/response/orders_response_model.dart';
import '../../network/api_enum.dart';
import 'domain/order_repository.dart';
import 'package:dartz/dartz.dart';

part 'order_list_state.dart';

@Injectable()
class OrderListCubit extends Cubit<OrderListState> {
  OrderListCubit(this.repository) : super(OrderListInitial());
  OrderRepository repository;
  List<OrderList>? orderList = [];

  Future<void> getOrders(int? id) async {
    emit(OrderListLoading());
    final Either<ErrorException, OrdersResponseModel?> storeResult =
        await repository.getOrders(UserSessionManager.getUserId(), id);
    storeResult.fold(
      (failure) => emit(OrderListFailure(message: failure.message)),
      (response) => _handleOrdersResponse(response!),
    );
  }

  void _handleOrdersResponse(OrdersResponseModel response) {
    if (response.checkoutReceiptListModel != null) {
      orderList = response.checkoutReceiptListModel?.orderList ?? [];
      emit(OrderListSuccess());
    } else {
      emit(OrderListFailure(message: response.message));
    }
  }
}
