import 'dart:async';
import 'dart:io';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';

class InAppPurchaseManager {
  final InAppPurchase inAppPurchase = InAppPurchase.instance;
  List<ProductDetails> productDetails = <ProductDetails>[];
  final bool kAutoConsume = Platform.isIOS || true;
  List<String> kProductIds = [];


  Future<void> initStoreInfo(List<String> productIds) async {
    kProductIds = productIds;
    final bool isAvailable = await inAppPurchase.isAvailable();
    if (!isAvailable) {
      _showToast("In-App Purchases are not available.");
      return;
    }

    // iOS-specific configuration
    if (Platform.isIOS) {
      final iosPlatformAddition = inAppPurchase.getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
      await iosPlatformAddition.setDelegate(ExamplePaymentQueueDelegate());
    }

    final productDetailResponse = await inAppPurchase.queryProductDetails(kProductIds.toSet());

    if (productDetailResponse.error != null) {
      _showToast("Failed to retrieve product details: ${productDetailResponse.error!.message}");
      return;
    }

    productDetails = productDetailResponse.productDetails;

    if (productDetails.isEmpty) {
      _showToast("No products available for purchase.");
    } else {
      // Automatically purchase the first product (customize if needed)
      await purchaseProduct(productDetails.first);
    }
  }

  Future<void> purchaseProduct(ProductDetails productDetails) async {
    final purchaseParam = PurchaseParam(productDetails: productDetails);

    if (kProductIds.contains(productDetails.id)) {
      await inAppPurchase.buyConsumable(
        purchaseParam: purchaseParam,
        autoConsume: kAutoConsume,
      );
    } else {
      await inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
    }
  }

  void _showToast(String message) {
    Fluttertoast.showToast(msg: message, gravity: ToastGravity.TOP);
  }
}

class ExamplePaymentQueueDelegate implements SKPaymentQueueDelegateWrapper {
  @override
  bool shouldContinueTransaction(
      SKPaymentTransactionWrapper transaction,
      SKStorefrontWrapper storefront,
      ) {
    return true;
  }

  @override
  bool shouldShowPriceConsent() {
    return false;
  }
}
