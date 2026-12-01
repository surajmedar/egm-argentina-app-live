import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/response/vbs_banner_response_model.dart';
import '../../models/response/vbs_category_response_model.dart';
import '../../models/response/vbs_response_model.dart';
import '../../network/api_enum.dart';
import '../../utils/user_session_manager.dart';
import 'domain/vbs_repository.dart';

part 'vbs_state.dart';

@Injectable()
class VbsCubit extends Cubit<VbsState> {
  VbsCubit(this.repository) : super(VbsInitial());
  final VbsRepository repository;
  late int? bannerId;
  late int? vbsId;
  List<SliderBanners>? sliderBanners;
  List<VbsCategoryList>? vbsCategoryList;
  String? cubitTitle;
  String? cubitDescription;
  int? productCategoryId;

  Future<void> getVbs() async {
    emit(VbsLoading());
    final Either<ErrorException, VbsResponseModel?> vbsResult = await repository
        .getVbs(UserSessionManager.getStoreId());
    vbsResult.fold((failure) {
      emit(VbsError(message: failure.message));
    }, (
      response,
    ) async {
      if (response?.result != null) {
        bannerId = response?.vbsModel?.bannerId;
        vbsId = response?.vbsModel?.vbsId;
        await Future.wait([getVbsBanner(bannerId), getVbsCategory(vbsId)]);
        emit(VbsSuccess());
      } else {
        emit(VbsError(message: response?.message ?? ""));
      }
    });
  }

  Future<void> getVbsBanner(idBanner) async {
    final Either<ErrorException, VbsBannerResponseModel?> vbsResult =
        await repository.getVbsBanner(idBanner);
    vbsResult.fold(
      (failure) {
        emit(VbsError(message: failure.message));
      },
      (response) => _handleBannerResponse(response!),
    );
  }

  void _handleBannerResponse(VbsBannerResponseModel response) {
    if (response.bannerModel != null) {
      sliderBanners = response.bannerModel?.sliderBanners;
      emit(VbsSuccess());
    } else {
      emit(VbsError(message: response.message));
    }
  }

  Future<void> getVbsCategory(idVbs) async {
    final Either<ErrorException, VbsCategoryResponseModel?> vbsResult =
        await repository.getVbsCategory(idVbs);
    vbsResult.fold(
      (failure) {
        emit(VbsError(message: failure.message));
      },
      (response) => _handleCategoryResponse(response!),
    );
  }

  void _handleCategoryResponse(VbsCategoryResponseModel response) {
    if (response.vbsCategoryListModel != null) {
      vbsCategoryList = response.vbsCategoryListModel?.vbsCategoryList;
      cubitTitle = vbsCategoryList?.first.vbsCategoryTitle;
      cubitDescription = vbsCategoryList?.first.description;
      cubitDescription = vbsCategoryList?.first.description;
      productCategoryId = vbsCategoryList?.first.productCategoryId;
    } else {
      emit(VbsError(message: response.message));
    }
  }
}
