import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/address_list_response_model.dart';
import 'package:egmfoundation/models/response/cart_delete_response_model.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../network/api_enum.dart';
import 'domain/address_repository.dart';

part 'address_state.dart';

@Injectable()
class AddressCubit extends Cubit<AddressState> {
  AddressCubit(this.addressRepository) : super(AddressInitial());
  final AddressRepository addressRepository;
  List<AddressList>? addList;

  Future<void> getAddress() async {
    emit(AddressLoading());
    final Either<ErrorException, AddressListResponseModel?> addressResult =
        await addressRepository.getAddress(UserSessionManager.getUserId());
    addressResult.fold((failure) => emit(AddressError(message: failure.message)),
        (response) => handleRes(response!));
  }

  handleRes(AddressListResponseModel address) {
    addList = address.addressList;
    emit(AddressLoaded());
  }

  Future<void> deleteAddress(addressId) async {
    emit(AddressLoading());
    final Either<ErrorException, CartDeleteResponseModel?> delAddressResult =
        await addressRepository.deleteAddress(addressId);
    delAddressResult.fold((failure) => emit(AddressError(message: failure.message)),
        (response) => handleDelRes(response!));
  }

  handleDelRes(CartDeleteResponseModel response) {
    if (response.booleanModel != null) {
      emit(AddressSuccess(message: ""));
    } else {
      emit(AddressError(message: response.message ?? ""));
    }
  }
}
