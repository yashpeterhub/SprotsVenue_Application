import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpayment/cfwebcheckoutpayment.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpaymentgateway/cfpaymentgatewayservice.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfsession/cfsession.dart';
import 'package:flutter_cashfree_pg_sdk/utils/cfenums.dart';
import 'package:flutter_cashfree_pg_sdk/utils/cfexceptions.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class CashfreeService {
  // ┌─────────────────────────────────────────────────────────────┐
  // │  SECURITY WARNING: Cashfree APP_ID and SECRET_KEY are       │
  // │  currently loaded from the client-side .env file. This      │
  // │  exposes the secret key to anyone who decompiles the app.   │
  // │                                                             │
  // │  TODO: Move `createOrder()` to a Supabase Edge Function     │
  // │  or backend API. The client should only receive the         │
  // │  payment_session_id — never the secret key.                 │
  // └─────────────────────────────────────────────────────────────┘
  static final CashfreeService _instance = CashfreeService._internal();
  factory CashfreeService() => _instance;
  CashfreeService._internal() {
    _cfPaymentGatewayService.setCallback(
      _handlePaymentSuccess,
      _handlePaymentError,
    );
  }

  final CFPaymentGatewayService _cfPaymentGatewayService =
      CFPaymentGatewayService();

  Function(String)? onPaymentSuccess;
  Function(String, String)? onPaymentError;

  void _handlePaymentSuccess(String orderId) {
    debugPrint("Cashfree Payment Success: $orderId");
    onPaymentSuccess?.call(orderId);
  }

  void _handlePaymentError(dynamic errorResponse, String orderId) {
    String message = "Payment Failed";
    try {
      if (errorResponse is Map) {
        message = errorResponse['message'] ?? message;
      } else {
        message = errorResponse.toString();
      }
    } catch (e) {
      message = errorResponse.toString();
    }
    debugPrint("Cashfree Payment Error: $message for order $orderId");
    onPaymentError?.call(message, orderId);
  }

  Future<String?> createOrder({
    required String orderId,
    required double amount,
    required String customerId,
    required String customerPhone,
    required String customerEmail,
  }) async {
    try {
      final appId = dotenv.env['CASHFREE_APP_ID'];
      final secretKey = dotenv.env['CASHFREE_SECRET_KEY'];
      final mode = dotenv.env['CASHFREE_MODE'] ?? 'TEST';

      final url = mode == 'PROD'
          ? 'https://api.cashfree.com/pg/orders'
          : 'https://sandbox.cashfree.com/pg/orders';

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'x-client-id': appId!,
          'x-client-secret': secretKey!,
          'x-api-version': '2023-08-01',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'order_id': orderId,
          'order_amount': amount,
          'order_currency': 'INR',
          'customer_details': {
            'customer_id': customerId,
            'customer_phone': customerPhone,
            'customer_email': customerEmail,
          },
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['payment_session_id'];
      } else {
        debugPrint("Cashfree Order Creation Failed: ${response.body}");
        return null;
      }
    } catch (e) {
      debugPrint("Error creating Cashfree order: $e");
      return null;
    }
  }

  Future<void> startPayment(String sessionId, String orderId) async {
    try {
      final mode = dotenv.env['CASHFREE_MODE'] == 'PROD'
          ? CFEnvironment.PRODUCTION
          : CFEnvironment.SANDBOX;

      var session = CFSessionBuilder()
          .setEnvironment(mode)
          .setOrderId(orderId)
          .setPaymentSessionId(sessionId)
          .build();

      var checkoutPayment = CFWebCheckoutPaymentBuilder()
          .setSession(session)
          .build();

      _cfPaymentGatewayService.doPayment(checkoutPayment);
    } on CFException catch (e) {
      debugPrint("Cashfree SDK Exception: ${e.message}");
      rethrow;
    }
  }
}
