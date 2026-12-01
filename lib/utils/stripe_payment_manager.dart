import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_braintree/flutter_braintree.dart';
import 'package:egmfoundation/models/response/payPalTokenModel.dart';
import 'package:egmfoundation/network/api_service.dart';
import 'package:egmfoundation/network/constants.dart';

class CustomBrainTreeClass {
  static const String _fallbackPostalCode = "12345";
  static const String _fallbackCountryCode = "US";

  static Future<bool> braintreePayment(
    BuildContext context, {
    required String amount,
    required String currency,
    required String name,
    required String email,
    required String address,
    String? phone,
    String? city,
    String? state,
    String? country,
    String? countryString,
  }) async {
    try {
      final clientToken = await fetchClientToken();

      final request = BraintreeDropInRequest(
        clientToken: clientToken,
        collectDeviceData: true,
        requestThreeDSecureVerification: true,
        email: email,
        amount: amount,
        billingAddress: BraintreeBillingAddress(
          givenName: name,
          phoneNumber: phone,
          streetAddress: address,
          locality: city,
          region: state,
          postalCode: _fallbackPostalCode,
          countryCodeAlpha2: country ?? _fallbackCountryCode,
        ),
        cardEnabled: true,
      );

      final result = await BraintreeDropIn.start(request);

      if (result?.paymentMethodNonce != null) {
        debugPrint(
            "✅ Payment successful. Nonce: ${result!.paymentMethodNonce}");
        return true;
      } else {
        debugPrint("⚠️ Payment cancelled or no nonce received.");
        return false;
      }
    } on PlatformException catch (e) {
      debugPrint("❌ PlatformException during Braintree payment: ${e.message}");
      return false;
    } catch (e, stackTrace) {
      debugPrint(
          "❌ Unexpected error during Braintree payment: $e\n$stackTrace");
      return false;
    }
  }

  static Future<String> fetchClientToken() async {
    try {
      final response = await ApiHelper().apiPost(
        url: APIUrl.getBraintreeAccessToken,
        dataProcess: "1",
      );

      if (response.statusCode == 200) {
        final tokenModel =
            PaypalTokenModel.fromJson(response.data as Map<String, dynamic>);
        final token = tokenModel.paypalToken?.accessToken;

        if (token != null && token.isNotEmpty) {
          return token;
        } else {
          throw Exception("Received empty client token.");
        }
      } else {
        throw Exception(
            "Failed to fetch client token: ${response.statusCode} ${response.statusMessage}");
      }
    } catch (e, stackTrace) {
      debugPrint("❌ Error fetching client token: $e\n$stackTrace");
      rethrow;
    }
  }
}
