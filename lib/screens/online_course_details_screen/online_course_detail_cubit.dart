import 'dart:async';
import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:egmfoundation/models/response/course_detail_response_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:injectable/injectable.dart';
import '../../models/request/digital_course_request_model.dart';
import '../../models/response/add_address_response_model.dart';
import '../../models/response/course_module_response_model.dart';
import '../../models/response/course_session_response_model.dart';
import '../../models/response/course_skill_response_model.dart';
import '../../network/api_enum.dart';
import '../../utils/common_extension.dart';
import '../../utils/in_app_purchase_manager.dart';
import '../../utils/user_session_manager.dart';
import 'domain/online_course_detail_repository.dart';

part 'online_course_detail_state.dart';

@Injectable()
class OnlineCourseDetailCubit extends Cubit<OnlineCourseDetailState> {
  OnlineCourseDetailCubit(this.repository) : super(OnlineCourseDetailInitial());
  final CourseDetailRepository repository;
  CourseModel? courseModel;
  List<CourseListOfModule>? courseModuleList;
  List<CourseListOfSkill>? courseSkillList;
  List<CourseListOfSession>? courseSessionList;
  List<CourseModuleLocaleValueList>? courseModuleLocaleValueList;
  List<CourseSkillLocaleValueList>? courseSkillLocaleValueList;
  List<CourseSessionLocaleValueList>? courseSessionLocaleValueList;

  //InApp Purchase
  final InAppPurchase inAppPurchase = InAppPurchase.instance;
  List<ProductDetails> productDetails = <ProductDetails>[];
  late StreamSubscription<List<PurchaseDetails>> _subscription;
  List<String> kProductIds = [];
  final String orderNumber = "ROM-${generateRandomString(20)}";

  Future<void> getCourseDetail(int? id) async {
    emit(OnlineCourseDetailLoading());
    final Either<ErrorException, CourseDetailResponseModel?> storeResult =
        await repository.getCourseDetail(id);
    storeResult.fold(
      (failure) => emit(OnlineCourseDetailError(message: failure.message)),
      (response) => _handleMenuResponse(response!),
    );
  }

  void _handleMenuResponse(CourseDetailResponseModel response) {
    if (response.result != null) {
      courseModel = response.courseModel;
      emit(OnlineCourseDetailSuccess());
    } else {
      emit(OnlineCourseDetailError(message: response.message));
    }
  }

  Future<void> getCourseModuleList(id) async {
    emit(OnlineCourseDetailLoading());
    final Either<ErrorException, CourseModuleResponseModel?> storeResult =
        await repository.getModuleList(id);
    storeResult.fold(
      (failure) => emit(OnlineCourseDetailError(message: failure.message)),
      (response) => _handleModuleResponse(response!),
    );
  }

  void _handleModuleResponse(CourseModuleResponseModel response) {
    if (response.result != null) {
      courseModuleList = response.courseModuleList?.courseModuleList;
      courseModuleLocaleValueList =
          response.courseModuleList?.courseModuleLocaleValueList;
      emit(OnlineCourseDetailSuccess());
    } else {
      emit(OnlineCourseDetailError(message: response.message));
    }
  }

  Future<void> getCourseSkillList(id) async {
    emit(OnlineCourseDetailLoading());
    final Either<ErrorException, CourseSkillResponseModel?> storeResult =
        await repository.getSkillList(id);
    storeResult.fold(
      (failure) => emit(OnlineCourseDetailError(message: failure.message)),
      (response) => _handleSkillResponse(response!),
    );
  }

  void _handleSkillResponse(CourseSkillResponseModel response) {
    if (response.result != null) {
      courseSkillList = response.courseSkillList?.courseSkillList;
      courseSkillLocaleValueList =
          response.courseSkillList?.courseSkillLocaleValueList;
      emit(OnlineCourseDetailSuccess());
    } else {
      emit(OnlineCourseDetailError(message: response.message));
    }
  }

  Future<void> getCourseSessionList(id) async {
    emit(OnlineCourseDetailLoading());
    final Either<ErrorException, CourseSessionResponseModel?> storeResult =
        await repository.getCourseSessionList(id);
    storeResult.fold(
      (failure) => emit(OnlineCourseDetailError(message: failure.message)),
      (response) => _handleSessionResponse(response!),
    );
  }

  void _handleSessionResponse(CourseSessionResponseModel response) {
    if (response.result != null) {
      courseSessionList = response.courseSessionList?.courseListOfSession;
      courseSessionLocaleValueList =
          response.courseSessionList?.courseSessionLocaleValueList;
      emit(OnlineCourseDetailSuccess());
    } else {
      emit(OnlineCourseDetailError(message: response.message));
    }
  }




  Future<void> saveOnlineCourseInAppPurchase(
      {List<String>? productIds,
        int? paymentId,
        int? shippingId,
        double? price,
        double? mrpPrice,
        DigitalCourseList? course
      }) async {
    final saveProductRequest = DigitalCourseRequestModel(
        portalId: 1,
        userId: int.tryParse(UserSessionManager.getUserId()),
        orderNumber: orderNumber,
        paymentId: paymentId,
        totalDiscountPrice: 0,
        totalMrpProductPrice: mrpPrice,
        totalOrderPrice: price,
        totalProductPrice: 0,
        totalSalesProductPrice: price,
        totalShippingPrice: price,
        totalTaxPrice: 0,
        digitalCourseList: [course!]);

    try {
      // Listen to purchase updates
      kProductIds = productIds ?? [];
      final purchaseUpdated = inAppPurchase.purchaseStream;
      _subscription = purchaseUpdated.listen(
            (purchaseDetailsList) async {
          _handlePurchaseUpdates(purchaseDetailsList.first, saveProductRequest);
        },
        onDone: () => _subscription.cancel(),
        onError: (error) {
          //_showToast("Error during purchase: $error");
        },
        cancelOnError: true,
      );

      // Initialize store information
      await InAppPurchaseManager().initStoreInfo(kProductIds);
    } catch (e) {
      // _showToast("Error initializing in-app purchases: $e");
      PurchaseStatus.error; // Return an error status
    }
  }

  Future<void> _handlePurchaseUpdates(
      PurchaseDetails purchaseDetails, DigitalCourseRequestModel saveProductRequest) async {
    if (purchaseDetails.status == PurchaseStatus.canceled) {
      inAppPurchase.completePurchase(purchaseDetails);
    } else {
      if (purchaseDetails.status == PurchaseStatus.error) {
      } else if (purchaseDetails.status == PurchaseStatus.purchased ||
          purchaseDetails.status == PurchaseStatus.restored) {
        saveOnlineCourse(saveProductRequest);
        await inAppPurchase.completePurchase(purchaseDetails);
      }
    }
    if (purchaseDetails.pendingCompletePurchase) {
      await inAppPurchase.completePurchase(purchaseDetails);
    }
  }

  Future<void> saveOnlineCourse(DigitalCourseRequestModel saveProductRequest) async {
    emit(OnlineCourseDetailLoad());

    final json = jsonEncode({
      'PortalId': saveProductRequest.portalId,
      'UserId': saveProductRequest.userId,
      'OrderNumber': saveProductRequest.orderNumber,
      'TotalMrpProductPrice': saveProductRequest.totalMrpProductPrice,
      'TotalSalesProductPrice': saveProductRequest.totalSalesProductPrice,
      'TotalTaxPrice': saveProductRequest.totalTaxPrice,
      'TotalDiscountPrice': saveProductRequest.totalDiscountPrice,
      'TotalProductPrice': saveProductRequest.totalProductPrice,
      'TotalShippingPrice': saveProductRequest.totalShippingPrice,
      'TotalOrderPrice': saveProductRequest.totalOrderPrice,
      'PaymentId': saveProductRequest.paymentId,
      'CourseListJson':
      jsonEncode(saveProductRequest.digitalCourseList.map((course) => course.toJson()).toList()),
    });
    final Either<ErrorException, AddAddressResponseModel?> loginResult = await repository.saveCourse(json);
    loginResult.fold(
          (failure) => emit(OnlineCourseDetailError(message: failure.message)),
          (response) => _handleCourseResponse(response!),
    );
  }

  void _handleCourseResponse(AddAddressResponseModel response) {
    if (response.booleanModel?.result == true) {
      emit(OnlineCourseDetailAchieve());
    } else {
      emit(OnlineCourseDetailError(message: response.message));
    }
  }
}
