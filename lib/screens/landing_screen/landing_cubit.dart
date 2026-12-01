import 'package:dartz/dartz.dart';
import 'package:egmfoundation/network/api_enum.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/response/menu_list_response_model.dart';
import '../../models/response/store_response_model.dart';
import '../../utils/user_session_manager.dart';
import 'domain/landing_repository.dart';

part 'landing_state.dart';

@Injectable()
class LandingCubit extends Cubit<LandingState> {
  LandingCubit(this.repository) : super(LandingInitial());
  final LandingRepository repository;
  List<WebsiteMenuList>? websiteMenuList = [];

  Future<void> getMenuList(String? id) async {
    emit(LandingLoading());
    final Either<ErrorException, MenuListResponseModel?> storeResult = await repository.getMenuList(id);
    storeResult.fold(
          (failure) => emit(LandingFailure(message: failure.message)),
          (response) => _handleMenuResponse(response!),
    );
  }

  void _handleMenuResponse(MenuListResponseModel response) {
    if (response.result != null) {
      websiteMenuList = response.websiteMenuList;
      emit(LandingSuccess());
    }else{
      emit(LandingFailure(message: response.message));
    }
  }

  Future<void> getStore(String? id) async {
    final Either<ErrorException, StoreResponseModel?> storeResult = await repository.getStoreData(id);
    storeResult.fold(
          (failure) => null,
          (response) => _handleStoreResponse(response!),
    );
  }

  void _handleStoreResponse(StoreResponseModel response) {
    if (response.result != null) {
      final storeModel = response.storeModel;
      UserSessionManager.saveStoreId(storeModel?.storeId ?? 0);
      UserSessionManager.saveCatalogId(storeModel?.catalogId ?? 0);
      UserSessionManager.saveBannerId(storeModel?.bannerId ?? 0);
      UserSessionManager.saveStoreCode(storeModel?.storeCode ?? "");
      UserSessionManager.saveStoreName(storeModel?.storeName ?? "");
      UserSessionManager.saveDescription(storeModel?.description ?? "");
      UserSessionManager.saveCurrencyId(storeModel?.currencyId ?? 0);
      UserSessionManager.saveCurrencyCode(storeModel?.currencyCode ?? "");
      UserSessionManager.saveCurrencySymbol(storeModel?.currencySymbol ?? "");
      UserSessionManager.saveAllowDonationCauses(storeModel?.allowDonationCauses ?? false);
    }
  }
}
