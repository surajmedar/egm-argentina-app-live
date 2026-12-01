import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/response/address_detail_response_model.dart';
import '../../network/api_enum.dart';
import 'domain/address_detail_repository.dart';

part 'adress_detail_state.dart';

@Injectable()
class AddressDetailCubit extends Cubit<AddressDetailState> {
  AddressDetailCubit(this.addressDetailRepository)
      : super(AddressDetailInitial());
  final AddressDetailRepository addressDetailRepository;
  AddressModel? addressModel;

  Future<void> getAddressDetail(id) async {
    emit(AddressDetailLoading());
    final Either<ErrorException, AddressDetailResponseModel?>
        addressDetailResult =
        await addressDetailRepository.getAddressDetail(id);
    addressDetailResult.fold((failure) {
      emit(AddressDetailError(message: failure.message));
    }, (response) => handleRes(response!));
  }

  handleRes(AddressDetailResponseModel address) {
    if (address.addressModel != null) {
      addressModel = address.addressModel;
    }
    emit(AddressDetailSuccess());
  }
}
