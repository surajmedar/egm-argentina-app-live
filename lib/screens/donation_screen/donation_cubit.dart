import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/request/donation_request_model.dart';
import 'package:egmfoundation/models/request/product_request_model.dart';
import 'package:egmfoundation/models/response/donation_response_model.dart';
import 'package:egmfoundation/screens/donation_screen/domain/donation_repository.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../network/api_enum.dart';

part 'donation_state.dart';

@Injectable()
class DonationCubit extends Cubit<DonationState> {
  DonationCubit(this.donationRepository) : super(DonationInitial());
  final DonationRepository donationRepository;
  List<DonationList>? donationList = [];

  Future<void> getDonations() async {
    emit(DonationLoading());
    final requestBody = DonationRequestModel(
        isSearch: true,
        pageIndex: "0",
        pageSize: "0",
        sortColumn: "",
        sortOrder: "",
        where: Where(groupOp: "",
            rules: [
              Rules(
                  field: "DonarId",
                  op: "eq",
                  data: UserSessionManager.getUserId()
              )
        ]));
    final json = jsonEncode(requestBody);
    final Either<ErrorException, DonationResponseModel?> donationResult =
        await donationRepository.donationData(json);
    donationResult.fold(
      (failure) => emit(DonationError(message: failure.message)),
      (response) => _handleResponse(response!),
    );
  }

  void _handleResponse(DonationResponseModel response) {
    if (response.donationResponse != null) {
      donationList = response.donationResponse?.donationList ?? [];
      emit(DonationSuccess());
    } else {
      donationList = [];
      emit(DonationEmpty());
    }
  }
}
