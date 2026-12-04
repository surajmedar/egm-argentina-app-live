import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:webview_flutter/webview_flutter.dart';

/// Run with:
/// flutter run --dart-define=MP_TEST_ACCESS_TOKEN=TEST-xxxxxxxx
///
/// ⚠️ TESTING ONLY: move createPreference() and verifyPayment() to your server
/// before release. Never ship the access token in the app.
class CustomMercadoPagoClass {
  static const String _accessToken = 'APP_USR-399457936431022-111305-43e535c3b77b11e5165256e8cd01b7a7-3837129677';

  // The WebView intercepts these, so they never need to be real pages.
  static const _successUrl = 'https://example.com/mp/success';
  static const _failureUrl = 'https://example.com/mp/failure';
  static const _pendingUrl = 'https://example.com/mp/pending';

  static Future<bool> mercadoPagoPayment(
      BuildContext context, {
        required String amount,
        required String currency, // must match your MP country, e.g. ARS
        required String name,
        required String email,
        required String orderNumber,
        String? phone,
      }) async {
    if (_accessToken.isEmpty) {
      debugPrint('❌ Access token is empty.');
      return false;
    }

    final initPoint = await _createPreference(
      amount: double.tryParse(amount) ?? 0,
      currency: currency,
      email: email,
      orderNumber: orderNumber,
    );
    if (initPoint == null) return false;
    if (!context.mounted) return false;

    final returned = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => _CheckoutPage(url: initPoint)),
    );
    if (returned != true) return false;

    // Don't trust the redirect alone; confirm with MP's API.
    return _verifyPayment(orderNumber);
  }

  static Future<String?> _createPreference({
    required double amount,
    required String currency,
    required String email,
    required String orderNumber,
  }) async {
    try {
      final res = await http.post(
        Uri.parse('https://api.mercadopago.com/checkout/preferences'),
        headers: {
          'Authorization': 'Bearer $_accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'items': [
            {
              'title': 'Order $orderNumber',
              'quantity': 1,
              'currency_id': currency,
              'unit_price': amount,
            }
          ],
          'payer': {'email': email},
          'external_reference': orderNumber,
          'back_urls': {
            'success': _successUrl,
            'failure': _failureUrl,
            'pending': _pendingUrl,
          },
          'auto_return': 'approved',

          // CARD ONLY: everything except credit/debit/prepaid cards is hidden
          'payment_methods': {
            'excluded_payment_types': [
              {'id': 'ticket'},           // cash (Rapipago, Pago Fácil)
              {'id': 'atm'},
              {'id': 'bank_transfer'},
              {'id': 'digital_currency'},
              {'id': 'digital_wallet'},
            ],
            'installments': 1,
          },
        }),
      );
      debugPrint('MP preference: ${res.statusCode} ${res.body}');
      if (res.statusCode != 200 && res.statusCode != 201) return null;

      final data = jsonDecode(res.body) as Map<String, dynamic>;
      // With TEST- credentials, sandbox_init_point is the test checkout.
      return (data['init_point'] ?? data['sandbox_init_point']) as String?;
    } catch (e) {
      debugPrint('❌ MP preference error: $e');
      return null;
    }
  }

  static Future<bool> _verifyPayment(String orderNumber) async {
    try {
      final res = await http.get(
        Uri.parse(
            'https://api.mercadopago.com/v1/payments/search?external_reference=$orderNumber&sort=date_created&criteria=desc'),
        headers: {'Authorization': 'Bearer $_accessToken'},
      );
      if (res.statusCode != 200) return false;
      final results = (jsonDecode(res.body)['results'] as List);
      return results.any((p) => p['status'] == 'approved');
    } catch (e) {
      debugPrint('❌ MP verify error: $e');
      return false;
    }
  }
}

class _CheckoutPage extends StatefulWidget {
  final String url;
  const _CheckoutPage({required this.url});

  @override
  State<_CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<_CheckoutPage> {
  late final WebViewController _controller;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageFinished: (_) => setState(() => _loading = false),
        onNavigationRequest: (req) {
          if (req.url.startsWith(CustomMercadoPagoClass._successUrl)) {
            Navigator.of(context).pop(true);
            return NavigationDecision.prevent;
          }
          if (req.url.startsWith(CustomMercadoPagoClass._failureUrl) ||
              req.url.startsWith(CustomMercadoPagoClass._pendingUrl)) {
            Navigator.of(context).pop(false);
            return NavigationDecision.prevent;
          }
          return NavigationDecision.navigate;
        },
      ))
      ..loadRequest(
        Uri.parse(widget.url),
        headers: {'Accept-Language': 'en-US,en;q=0.9'},
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mercado Pago')),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_loading) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}