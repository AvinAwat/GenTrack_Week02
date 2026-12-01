import 'package:flutter/material.dart';
import '../models/payment.dart';
import 'payment_tile.dart';

class PaymentList extends StatelessWidget {
  final List<Payment> payments;
  final ValueChanged<Payment> onTab;
  final ValueChanged<Payment> onDelete;

  const PaymentList({
    super.key,
    required this.payments,
    required this.onTab,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (payments.isEmpty) {
      return const Center(
        child: Text('No payments yet'),
      );
    }

    return ListView.separated(
      itemCount: payments.length,
      separatorBuilder: (context, index) =>
    const Divider(
      height: 1,
      indent: 72,
    ),
      itemBuilder: (context, index) {
        final payment = payments[index];

        return Dismissible(
          key: ObjectKey(payment),
          direction: DismissDirection.horizontal,
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 24),
            child: const Icon(
              Icons.delete,
              color: Colors.white,
            ),
          ),
          onDismissed: (_) => onDelete(payment),
          child: PaymentTile(
            payment: payment,
            onTap: () => onTab(payment),
          ),
        );
      },
    );
  }
}