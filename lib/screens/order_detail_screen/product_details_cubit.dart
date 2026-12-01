import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:egmfoundation/constants/constant_files.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:injectable/injectable.dart';
import '../../models/request/cart_request_model.dart';
import '../../models/request/digital_product_request_model.dart';
import '../../models/request/review_request_model.dart';
import '../../models/request/wish_list_request_model.dart';
import '../../models/response/add_address_response_model.dart';
import '../../models/response/cart_delete_response_model.dart';
import '../../models/response/login_response.dart';
import '../../models/response/product_details_response_model.dart';
import '../../models/response/product_media_list_response_model.dart';
import '../../models/response/product_response_model.dart';
import '../../models/response/product_review_response_model.dart';
import '../../network/api_enum.dart';
import '../../utils/common_extension.dart';
import '../../utils/in_app_purchase_manager.dart';
import 'domain/product_details_repository.dart';

part 'product_details_state.dart';

@Injectable()
class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit(this.repository) : super(ProductDetailsInitial());
  final ProductDetailsRepository repository;
  ProductModel? productModel;
  List<MediaList>? mediaList;
  List<ReviewList>? reviewList;
  List<ProductList>? productList;
  List<String> kProductIds = [];
  int intValue = 1;
  String? productImage = "";
  bool isExpand = false;
  bool reviewExpand = false;
  bool similarProduct = false;
  double? customRating = 0.0;
  TextEditingController reviewController = TextEditingController();
  final String orderNumber = "ROM-${generateRandomString(20)}";
  final InAppPurchase inAppPurchase = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _subscription;

  Future<void> getProductDetails(String? id) async {
    emit(ProductDetailsLoading());
    final storeResult = await repository.getProductDetails(id);

    storeResult.fold(
          (failure) => emit(ProductDetailsFailure(message: failure.message)),
          (response) async {
        if (response?.result != null) {
          productModel = response!.productModel;
          await Future.wait([
            getProductMediaList(id),
            getReview(id),
            getSimilarProduct(id),
          ]);
          emit(ProductDetailsLoaded());
        } else {
          emit(ProductDetailsFailure(message: response?.message ?? "Unknown error"));
        }
      },
    );
  }

  Future<void> getProductMediaList(String? id) async {
    final mediaListResult = await repository.getProductMediaList(id);
    _handleApiResponse<ProductMediaListResponseModel>(
      mediaListResult,
          (response) => mediaList = response.mediaListModel?.mediaList,
    );
  }

  Future<void> getReview(String? id) async {
    final reviewResult = await repository.getReview(id);
    _handleApiResponse<ProductReviewResponseModel>(
      reviewResult,
          (response) => reviewList = response.customerReviewList?.reviewList,
    );
  }

  Future<void> getSimilarProduct(String? id) async {
    final similarProductResult = await repository.getSimilarProduct(id);
    _handleApiResponse<ProductResponseModel>(
      similarProductResult,
          (response) => productList = response.productListModel?.productList,
    );
  }

  void _handleApiResponse<T>(
      Either<ErrorException, T?> result,
      void Function(T response) onSuccess,
      ) {
    result.fold(
          (failure) => emit(ProductDetailsFailure(message: failure.message)),
          (response) {
        if (response != null) {
          onSuccess(response);
          emit(ProductDetailsLoaded());
        } else {
          emit(ProductDetailsFailure(message: "Unexpected response format"));
        }
      },
    );
  }

  Future<void> getAddToCart(BuildContext context, String id) async {
    emit(ProductAddToCartLoading());
    final loginRequest = CartRequestModel(
        userId: UserSessionManager.getUserId(),
        productId: id,
        quantity: intValue.toString());
    final json = jsonEncode(loginRequest);
    final Either<ErrorException, LoginResponse?> storeResult =
        await repository.addToCart(json);
    storeResult.fold(
      (failure) => emit(ProductDetailsFailure(message: failure.message)),
      (response) => _handleAddToCartResponse(response!, context),
    );
  }

  void _handleAddToCartResponse(LoginResponse response, BuildContext context) {
    if (response.booleanModel?.result != null) {
      emit(
          ProductDetailsSuccess(message: LangStrings.productAddedMsg(context)));
    } else {
      emit(ProductDetailsFailure(message: response.message));
    }
  }

  Future<void> addProductToWishList(
      {int? userId, int? productId, required bool isAddToFav}) async {
    final addWishListRequest =
        WishListRequestModel(userId: userId, productId: productId);
    final json = jsonEncode(addWishListRequest);
    final Either<ErrorException, CartDeleteResponseModel?> wishResult;

    if (isAddToFav) {
      wishResult = await repository.removeWishList(json);
    } else {
      wishResult = await repository.addWishList(json);
    }

    wishResult.fold(
      (failure) => emit(ProductDetailsFailure(message: failure.message)),
      (response) => _handleProductWishListResponse(response!, isAddToFav),
    );
  }

  void _handleProductWishListResponse(
      CartDeleteResponseModel response, bool isAddToFav) {
    if (response.booleanModel != null) {
      emit(isAddToFav ? WishListRemove() : WishListAdd());
    } else {
      emit(ProductDetailsFailure(message: response.message));
    }
  }

  minusFun() {
    intValue <= 1 ? const SizedBox() : intValue--;
    emit(ProductDetailsRefresh());
  }

  addFun() {
    intValue++;
    emit(ProductDetailsRefresh());
  }

  bool isReView() {
    final data = reviewList
        ?.where(
            (e) => e.customerId == int.parse(UserSessionManager.getUserId()))
        .toList();

    return (data?.isEmpty ?? false) ? true : false;
  }

  changeProductImage(String image2) {
    productImage = image2;
    emit(ProductDetailsRefresh());
  }

  expandFunction() {
    isExpand = !isExpand;
    emit(ProductDetailsRefresh());
  }

  reviewExpandFunction() {
    reviewExpand = !reviewExpand;
    emit(ProductDetailsRefresh());
  }

  similarProductFunction() {
    similarProduct = !similarProduct;
    emit(ProductDetailsRefresh());
  }

  Future<void> submitReview(
      {int? reviewId,
      int? productId,
      double? customerRating,
      String? comments,
      bool? isApproved}) async {
    emit(ProductDetailsLoading());
    final reviewRequest = ReviewRequestModel(
        reviewId: reviewId,
        productId: productId,
        customerId: int.tryParse(UserSessionManager.getUserId()),
        customerRating: customerRating,
        comments: comments,
        isApproved: isApproved);
    final json = jsonEncode(reviewRequest);
    final Either<ErrorException, CartDeleteResponseModel?> reviewResult =
        await repository.submitReview(json);

    reviewResult.fold(
      (failure) => emit(ProductDetailsFailure(message: failure.message)),
      (response) => _handleSubmitReviewResponse(response!),
    );
  }

  void _handleSubmitReviewResponse(CartDeleteResponseModel response) {
    if (response.booleanModel?.result == true) {
      emit(ProductDetailsRefresh());
    } else {
      emit(ProductDetailsFailure(message: response.message));
    }
  }

  Future<void> saveDigitalProductInAppPurchase(
      {List<String>? productIds,
        DigitalProductListJson? digitalProduct,
        double? totalMrpProductPrice,
        double? totalSalesProductPrice,
        double? totalProductPrice,
        double? totalOrderPrice,
      }) async {
    final reqJson = SaveDigitalProductRequestModel(
      digitalProductListJson: [digitalProduct!],
      portalId: 1,
      userId: int.tryParse(UserSessionManager.getUserId()) ?? 0,
      orderNumber: orderNumber,
      totalMrpProductPrice: totalMrpProductPrice,
      totalSalesProductPrice: totalSalesProductPrice,
      totalTaxPrice: 0.0,
      totalDiscountPrice: 0.0,
      totalProductPrice: totalProductPrice,
      totalShippingPrice: 0.0,
      totalOrderPrice: totalOrderPrice,
      currencyId: 2,
      paymentId: Platform.isAndroid ? 3 : 4,
      paymentStatusId: 2,
    );
    try {
      // Listen to purchase updates
      kProductIds = productIds ?? [];
      final purchaseUpdated = inAppPurchase.purchaseStream;
      _subscription = purchaseUpdated.listen(
        (purchaseDetailsList) async {
          _handlePurchaseUpdates(purchaseDetailsList.first, reqJson);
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
      PurchaseDetails purchaseDetails, SaveDigitalProductRequestModel reqJson) async {
    if (purchaseDetails.status == PurchaseStatus.canceled) {
      inAppPurchase.completePurchase(purchaseDetails);
    } else {
      if (purchaseDetails.status == PurchaseStatus.error) {
      } else if (purchaseDetails.status == PurchaseStatus.purchased ||
          purchaseDetails.status == PurchaseStatus.restored) {
        saveProduct(reqJson);
        await inAppPurchase.completePurchase(purchaseDetails);
      }
    }
    if (purchaseDetails.pendingCompletePurchase) {
      await inAppPurchase.completePurchase(purchaseDetails);
    }
  }

  Future<void> saveProduct(SaveDigitalProductRequestModel reqJson) async {
    emit(ProductDetailsOrderLoading());
    final productList = reqJson.digitalProductListJson
        .map((product) => product.toJson())
        .toList();
    final jsonRequest123 = jsonEncode({
      'ProductListJson': '$productList',
      'PortalId': reqJson.portalId,
      'UserId': reqJson.userId,
      'OrderNumber': reqJson.orderNumber,
      'TotalMrpProductPrice': reqJson.totalMrpProductPrice,
      'TotalSalesProductPrice': reqJson.totalSalesProductPrice,
      'TotalTaxPrice': reqJson.totalTaxPrice,
      'TotalDiscountPrice': reqJson.totalDiscountPrice,
      'TotalProductPrice': reqJson.totalProductPrice,
      'TotalShippingPrice': reqJson.totalShippingPrice,
      'TotalOrderPrice': reqJson.totalOrderPrice,
      'CurrencyId': reqJson.currencyId,
      'PaymentId': reqJson.paymentId,
      'PaymentStatusId': reqJson.paymentStatusId,
    });

    final Either<ErrorException, AddAddressResponseModel?> loginResult =
    await repository.saveOrder(jsonRequest123);

    loginResult.fold(
          (failure) => emit(ProductDetailsFailure(message: failure.message)),
          (response) => _handleResponse(response!),
    );
  }


  void _handleResponse(AddAddressResponseModel response) {
    if (response.booleanModel?.result == true) {
      emit(ProductDetailsOrderSuccess());
    } else {
      emit(ProductDetailsFailure(message: "Exception error 404"));
    }
  }
}
