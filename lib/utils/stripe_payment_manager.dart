import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mercadopago_sdk_flutter/mercadopago_sdk_flutter.dart';

/// Mercado Pago card payment (replaces CustomBrainTreeClass).
///
/// Flow:
///  1. User enters card in SDK PCI widgets -> SDK returns a token.
///  2. Token is used to create a payment via POST /v1/payments.
///  3. Returns true only if status == 'approved'.
///
/// ⚠️ TESTING ONLY: the payment is created directly from the app using
/// _testAccessToken. Before release, move chargeOnBackend() to your server
/// and remove the access token from the app completely.
///
/// Call MercadoPagoSDK.shared.initialize(...) once in main() before using this.
///
/// Run with:
/// flutter run --dart-define=MP_TEST_ACCESS_TOKEN=TEST-xxxxxxxx
class CustomMercadoPagoClass {
  // TESTING ONLY. Never ship the access token inside the app.
  static const String _testAccessToken =
  String.fromEnvironment('APP_USR-399457936431022-111305-43e535c3b77b11e5165256e8cd01b7a7-3837129677');

  static Future<bool> mercadoPagoPayment(
      BuildContext context, {
        required String amount,
        required String currency, // informational; charge currency is set by your MP account's country
        required String name,
        required String email,
        required String orderNumber,
        String? phone,
      }) async {
    final approved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => _CardPaymentPage(
          amount: double.tryParse(amount) ?? 0,
          name: name,
          email: email,
          orderNumber: orderNumber,
        ),
      ),
    );
    return approved ?? false;
  }

  /// TESTING ONLY: creates the payment directly via Mercado Pago's API.
  /// Returns true only when the status is 'approved'.
  static Future<bool> chargeOnBackend({
    required String token,
    required String? paymentMethodId,
    required double amount,
    required String email,
    required String orderNumber,
  }) async {
    if (_testAccessToken.isEmpty) {
      debugPrint(
          '❌ MP_TEST_ACCESS_TOKEN is empty. Run with --dart-define=MP_TEST_ACCESS_TOKEN=...');
      return false;
    }

    try {
      final response = await http.post(
        Uri.parse('https://api.mercadopago.com/v1/payments'),
        headers: {
          'Authorization': 'Bearer $_testAccessToken',
          'Content-Type': 'application/json',
          'X-Idempotency-Key':
          '$orderNumber-${DateTime.now().millisecondsSinceEpoch}',
        },
        body: jsonEncode({
          'token': token,
          'transaction_amount': amount,
          'installments': 1,
          'payment_method_id': paymentMethodId,
          'payer': {'email': email},
          'external_reference': orderNumber,
        }),
      );

      // Remove this log once testing is done.
      debugPrint('MP response: ${response.statusCode} ${response.body}');

      if (response.statusCode != 200 && response.statusCode != 201) {
        return false;
      }

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return data['status'] == 'approved';
    } catch (e, st) {
      debugPrint('❌ MercadoPago charge error: $e\n$st');
      return false;
    }
  }
}

class _CardPaymentPage extends StatefulWidget {
  final double amount;
  final String name;
  final String email;
  final String orderNumber;

  const _CardPaymentPage({
    required this.amount,
    required this.name,
    required this.email,
    required this.orderNumber,
  });

  @override
  State<_CardPaymentPage> createState() => _CardPaymentPageState();
}

class _CardPaymentPageState extends State<_CardPaymentPage> {
  final PciFieldState cardNumber = PciFieldState();
  final PciFieldState expirationDate = PciFieldState();
  final PciFieldState securityCode = PciFieldState();
  late final TextEditingController nameCtrl;

  int? securityCodeLength;
  String? activeBin;
  String? paymentMethodId; // e.g. "visa", "master"
  bool busy = false;
  String? errorText;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: widget.name);
  }

  @override
  void dispose() {
    // Required: clears retained card data
    cardNumber.dispose();
    expirationDate.dispose();
    securityCode.dispose();
    nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _onBinChanged(String? bin) async {
    activeBin = bin;
    securityCode.clear();
    setState(() {
      securityCodeLength = null;
      paymentMethodId = null;
    });
    if (bin == null) return;

    final result =
    await MercadoPagoSDK.shared.coreMethods.getPaymentMethods(bin: bin);

    // Ignore late responses for a BIN the user already replaced
    if (!mounted || activeBin != bin) return;

    if (result case Success(:final data) when data.isNotEmpty) {
      final len = data.first.securityCodeLength;
      setState(() {
        securityCodeLength = (len == 3 || len == 4) ? len : null;
        // VERIFY this field name in the package API reference
        // (may be `id` or `paymentMethodId`).
        paymentMethodId = data.first.id;
      });
    }
  }

  Future<void> _pay() async {
    if (busy) return;

    setState(() {
      busy = true;
      errorText = null;
    });

    // 1. Tokenize: pass controllers, never raw strings
    final tokenResult =
    await MercadoPagoSDK.shared.coreMethods.createTokenForNewCard(
      cardNumber: cardNumber,
      expirationDate: expirationDate,
      securityCode: securityCode,
      identification: BuyerIdentification(name: nameCtrl.text.trim()),
    );

    if (!mounted) return;

    switch (tokenResult) {
      case Failure(:final error):
        setState(() {
          busy = false;
          errorText = switch (error) {
            InvalidCardNumberError() => 'Invalid card number.',
            InvalidCvvError() => 'Invalid security code.',
            CardExpiredError() => 'Card has expired.',
            NetworkError(:final message) => message,
            ValidationError(:final message) => message,
            _ => 'Could not read card details.',
          };
        });
        return;

      case Success(:final data):
      // 2. Create the payment using the token
        final approved = await CustomMercadoPagoClass.chargeOnBackend(
          token: data.token,
          paymentMethodId: paymentMethodId,
          amount: widget.amount,
          email: widget.email,
          orderNumber: widget.orderNumber,
        );

        if (!mounted) return;

        if (approved) {
          Navigator.of(context).pop(true);
        } else {
          setState(() {
            busy = false;
            errorText = 'Payment was not approved. Please try again.';
          });
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !busy, // block back button while a payment is in flight
      child: Scaffold(
        appBar: AppBar(title: const Text('Card payment')),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                CardNumberField(
                  controller: cardNumber,
                  enabled: !busy,
                  onBinChanged: _onBinChanged,
                ),
                const SizedBox(height: 12),
                ExpirationDateField(
                  controller: expirationDate,
                  enabled: !busy,
                ),
                const SizedBox(height: 12),
                SecurityCodeField(
                  controller: securityCode,
                  expectedLength: securityCodeLength,
                  enabled: !busy,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameCtrl,
                  enabled: !busy,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    labelText: 'Cardholder name',
                  ),
                ),
                if (errorText != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      errorText!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: busy ? null : _pay,
                  child: busy
                      ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                      : Text('Pay ${widget.amount}'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}