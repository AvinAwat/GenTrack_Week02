import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/payment.dart';

class PaymentStorage {
  static const String _key = 'payments';

  // Save payments.
  Future<void> savePayments(List<Payment> payments) async {
    final prefs = await SharedPreferences.getInstance();

    final String data = jsonEncode(
      payments.map((payment) => payment.toMap()).toList(),
    );

    await prefs.setString(_key, data);
  }

  // Load payments.
  Future<List<Payment>> loadPayments() async {
    final prefs = await SharedPreferences.getInstance();

    final String? data = prefs.getString(_key);

    if (data == null) {
      return samplePayments;
    }

    final List<dynamic> decoded = jsonDecode(data);

    return decoded
        .map((item) => Payment.fromMap(item))
        .toList();
  }
}