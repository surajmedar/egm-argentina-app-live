import 'dart:async';
import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../../models/request/save_course_request_model.dart';
import '../../network/api_enum.dart';
import '../../utils/in_app_purchase_manager.dart';
import 'domain/checkout_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/request/save_product_order_response_model.dart';
import '../../models/response/add_address_response_model.dart';
import '../../models/response/payment_select_response_model.dart';
import '../../models/response/shipping_response_model.dart';
import 'package:egmfoundation/models/response/address_list_response_model.dart';
import 'package:egmfoundation/models/response/cart_list_response_model.dart';
import 'package:egmfoundation/utils/user_session_manager.dart';

part 'checkout_state.dart';

@Injectable()
class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit(this.checkoutRepository) : super(CheckoutInitial());
  final CheckoutRepository checkoutRepository;
  List<PaymentList>? paymentList;
  List<ShippingList>? shippingList;
  late bool selectedErrorAddress = false;
  late bool shipError = false;
  late bool paymentError = false;
  bool isOpened = false;
  bool shipAdd = false;
  String successId = "";
  AddressList selectedBillingAddress = AddressList();
  AddressList selectedShippingAddress = AddressList();

  //InApp Purchase
  final InAppPurchase inAppPurchase = InAppPurchase.instance;
  List<ProductDetails> productDetails = <ProductDetails>[];
  late StreamSubscription<List<PurchaseDetails>> _subscription;
  List<String> kProductIds = [];

  Future<void> getPayment() async {
    emit(CheckoutLoading());
    final Either<ErrorException, PaymentSelectResponseModel?> paymentResult =
        await checkoutRepository.getPaymentList(1);
    paymentResult.fold((failure) => emit(CheckoutError(message: failure.message)),
        (response) => handleRes(response!));
  }

  handleRes(PaymentSelectResponseModel payment) {
    paymentList = payment.paymentList;
    emit(CheckoutLoaded());
  }

  Future<void> getShip() async {
    emit(CheckoutLoading());
    final Either<ErrorException, ShippingResponseModel?> paymentResult =
        await checkoutRepository.getShippingList(1);
    paymentResult.fold((failure) => emit(CheckoutError(message: failure.message)),
        (response) => handleShipRes(response!));
  }

  handleShipRes(ShippingResponseModel ship) {
    shippingList = ship.shippingtList;
    emit(CheckoutLoaded());
  }

  ProductListJson cartProductToProductListJson(CartProductList cartProduct) {
    return ProductListJson(
      productId: cartProduct.productId,
      unitId: cartProduct.unitId?.toInt(),
      quantity: cartProduct.quantity,
      mrpPrice: cartProduct.mrpPrice?.toInt(),
      salePrice: cartProduct.salePrice?.toString(),
      discountPrice: cartProduct.discountPrice?.toInt(),
      taxPrice: cartProduct.taxPrice?.toInt(),
      productPrice: cartProduct.productPrice?.toInt(),
      shippingPrice: cartProduct.shippingPrice?.toInt(),
      totalPrice: cartProduct.totalPrice?.toInt(),
      dataProcess: 2,
    );
  }

  Future<void> saveProduct(
    int? cartId,
    double? totalProductPrice,
    double? orderDiscountPrice,
    double? totalShippingPrice,
    double? totalDiscountPrice,
    double? totalOrderPrice,
    double? totalTaxPrice,
    List<CartProductList>? cartProductList,
    double? totalMrpProductPrice,
    int? billAddressId,
    int? shipAddressId,
    int? paymentId,
    double? totalSalesProductPrice,
    String? orderNumber,
  ) async {
    emit(CheckoutLoading());

    final List<ProductListJson>? productListJson = cartProductList
        ?.map((product) => cartProductToProductListJson(product))
        .toList();
    final saveProductRequest = SaveProductOrderRequestModel(
      portalId: 1,
      cartId: cartId,
      userId: int.tryParse(UserSessionManager.getUserId()),
      totalDiscountPrice: totalDiscountPrice,
      totalOrderPrice: totalOrderPrice,
      totalTaxPrice: totalTaxPrice,
      totalProductPrice: totalProductPrice,
      totalMrpProductPrice: totalMrpProductPrice,
      productListJson: productListJson,
      shippingAddressId: shipAddressId,
      billingAddressId: billAddressId,
      paymentId: paymentId,
      shippingId: UserSessionManager.getStoreId(),
      totalSalesProductPrice: totalSalesProductPrice,
      totalShippingPrice: totalShippingPrice,
      orderNumber: orderNumber,
    );

    final json = jsonEncode({
      'portalId': saveProductRequest.portalId,
      'cartId': saveProductRequest.cartId,
      'userId': saveProductRequest.userId,
      'totalDiscountPrice': saveProductRequest.totalDiscountPrice,
      'totalOrderPrice': saveProductRequest.totalOrderPrice,
      'totalTaxPrice': saveProductRequest.totalTaxPrice,
      'totalProductPrice': saveProductRequest.totalProductPrice,
      'totalMrpProductPrice': saveProductRequest.totalMrpProductPrice,
      'productListJson': jsonEncode(
          productListJson?.map((product) => product.toJson()).toList()),
      'shippingAddressId': saveProductRequest.shippingAddressId,
      'billingAddressId': saveProductRequest.billingAddressId,
      'paymentId': saveProductRequest.paymentId,
      'shippingId': saveProductRequest.shippingId,
      'totalSalesProductPrice': saveProductRequest.totalSalesProductPrice,
      'totalShippingPrice': saveProductRequest.totalShippingPrice,
      'orderNumber': saveProductRequest.orderNumber,
    });
    final Either<ErrorException, AddAddressResponseModel?> loginResult =
        await checkoutRepository.saveOrder(json);
    loginResult.fold(
      (failure) => emit(CheckoutError(message: failure.message)),
      (response) => _handleResponse(response!),
    );
  }

  void _handleResponse(AddAddressResponseModel response) {
    if (response.booleanModel?.result == true) {
      successId = response.booleanModel?.id.toString() ?? "";
      emit(CheckoutPaymentSuccess());
    } else {
      emit(CheckoutError(message: "Exception error 404"));
    }
  }

  toggleFun() {
    isOpened = !isOpened;
    emit(CheckoutToggle());
  }

  shipToggleFun() {
    shipAdd = !shipAdd;
    emit(CheckoutToggle());
  }

  errorFun() {
    selectedErrorAddress = true;
    emit(CheckoutToggle());
  }

  errorShipFun() {
    shipError = true;
    emit(CheckoutToggle());
  }

  errorPaymentFun() {
    paymentError = true;
    emit(CheckoutToggle());
  }

  getSelectedBillingAddress(AddressList selectedAddress) {
    selectedBillingAddress = selectedAddress;
    isOpened = false;
    selectedErrorAddress = false;
    emit(CheckoutLoaded());
  }

  getSelectedShippingAddress(AddressList selectedAddress) {
    selectedShippingAddress = selectedAddress;
    shipAdd = false;
    shipError = false;
    emit(CheckoutLoaded());
  }

  Future<void> saveOnlineCourseInAppPurchase(
      {String? orderNumber,
      int? billingAddressId,
      int? paymentId,
      int? shippingAddressId,
      int? shippingId,
      double? price,
      double? mrpPrice,
      CourseListJson? course,
      List<String>? productIds}) async {
    emit(CheckoutLoading());
    final saveProductRequest = SaveCourseRequestModel(
        portalId: 1,
        userId: int.tryParse(UserSessionManager.getUserId()),
        billingAddressId: billingAddressId,
        orderNumber: orderNumber,
        paymentId: paymentId,
        shippingAddressId: shippingAddressId,
        shippingId: 1,
        totalDiscountPrice: 0,
        totalMrpProductPrice: mrpPrice,
        totalOrderPrice: price,
        totalProductPrice: 0,
        totalSalesProductPrice: price,
        totalShippingPrice: price,
        totalTaxPrice: 0,
        courseListJson: course!);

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
      PurchaseDetails purchaseDetails, SaveCourseRequestModel request) async {
    if (purchaseDetails.status == PurchaseStatus.canceled) {
      inAppPurchase.completePurchase(purchaseDetails);
    } else {
      if (purchaseDetails.status == PurchaseStatus.error) {
      } else if (purchaseDetails.status == PurchaseStatus.purchased ||
          purchaseDetails.status == PurchaseStatus.restored) {
        saveInAppPurchase(request);
        await inAppPurchase.completePurchase(purchaseDetails);
      }
    }
    if (purchaseDetails.pendingCompletePurchase) {
      await inAppPurchase.completePurchase(purchaseDetails);
    }
  }

  Future<void> saveInAppPurchase(SaveCourseRequestModel request) async {
    final json = jsonEncode({
      'PortalId': request.portalId,
      'UserId': request.userId,
      'OrderNumber': request.orderNumber,
      'ShippingAddressId': request.shippingAddressId,
      'BillingAddressId': request.billingAddressId,
      'TotalMrpProductPrice': request.totalMrpProductPrice,
      'TotalSalesProductPrice': request.totalSalesProductPrice,
      'TotalTaxPrice': request.totalTaxPrice,
      'TotalDiscountPrice': request.totalDiscountPrice,
      'TotalProductPrice': request.totalProductPrice,
      'TotalShippingPrice': request.totalShippingPrice,
      'TotalOrderPrice': request.totalOrderPrice,
      'ShippingId': request.shippingId,
      'PaymentId': request.paymentId,
      'CourseListJson': jsonEncode(
          [request.courseListJson].map((course) => course.toJson()).toList()),
    });
    final Either<ErrorException, AddAddressResponseModel?> result =
        await checkoutRepository.saveCourse(json);
    result.fold(
      (failure) => emit(CheckoutError(message: failure.message)),
      (response) => _handleCourseResponse(response!),
    );
  }

  Future<void> saveOnlineCourse(
      {String? orderNumber,
      int? billingAddressId,
      int? paymentId,
      int? shippingAddressId,
      int? shippingId,
      double? price,
      double? mrpPrice,
      CourseListJson? course}) async {
    emit(CheckoutLoading());
    final saveProductRequest = SaveCourseRequestModel(
        portalId: 1,
        userId: int.tryParse(UserSessionManager.getUserId()),
        billingAddressId: billingAddressId,
        orderNumber: orderNumber,
        paymentId: paymentId,
        shippingAddressId: shippingAddressId,
        shippingId: 1,
        totalDiscountPrice: 0,
        totalMrpProductPrice: mrpPrice,
        totalOrderPrice: price,
        totalProductPrice: 0,
        totalSalesProductPrice: price,
        totalShippingPrice: price,
        totalTaxPrice: 0,
        courseListJson: course!);

    final json = jsonEncode({
      'PortalId': saveProductRequest.portalId,
      'UserId': saveProductRequest.userId,
      'OrderNumber': saveProductRequest.orderNumber,
      'ShippingAddressId': saveProductRequest.shippingAddressId,
      'BillingAddressId': saveProductRequest.billingAddressId,
      'TotalMrpProductPrice': saveProductRequest.totalMrpProductPrice,
      'TotalSalesProductPrice': saveProductRequest.totalSalesProductPrice,
      'TotalTaxPrice': saveProductRequest.totalTaxPrice,
      'TotalDiscountPrice': saveProductRequest.totalDiscountPrice,
      'TotalProductPrice': saveProductRequest.totalProductPrice,
      'TotalShippingPrice': saveProductRequest.totalShippingPrice,
      'TotalOrderPrice': saveProductRequest.totalOrderPrice,
      'ShippingId': saveProductRequest.shippingId,
      'PaymentId': saveProductRequest.paymentId,
      'CourseListJson': jsonEncode([saveProductRequest.courseListJson]
          .map((course) => course.toJson())
          .toList()),
    });

    final Either<ErrorException, AddAddressResponseModel?> loginResult =
        await checkoutRepository.saveCourse(json);
    loginResult.fold(
      (failure) => emit(CheckoutError(message: failure.message)),
      (response) => _handleCourseResponse(response!),
    );
  }

  void _handleCourseResponse(AddAddressResponseModel response) {
    if (response.booleanModel?.result == true) {
      emit(CheckoutPaymentSuccess());
    } else {
      emit(CheckoutError(message: response.message));
    }
  }
}
