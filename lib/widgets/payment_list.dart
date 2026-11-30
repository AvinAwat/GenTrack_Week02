import 'package:flutter/material.dart';
import '../models/payment.dart';
import 'payment_tile.dart';

class PaymentList extends StatelessWidget {
  final List<Payment> payments;
  final ValueChanged<Payment> onTab;

  const PaymentList({
    super.key,
    required this.payments,
    required this.onTab,
  });

  @override
  Widget build(BuildContext context) {
    if (payments.isEmpty) {
      return const Center(
        child: Text('No payments yet'),
      );
    }

    return ListView.builder(
      itemCount: payments.length,
      itemBuilder: (context, index) {
        final payment = payments[index];

        return PaymentTile(
          payment: payment,
          onTap: () => onTab(payment),
        );
      },
    );
  }
}