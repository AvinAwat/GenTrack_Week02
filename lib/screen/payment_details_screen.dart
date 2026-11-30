import 'package:flutter/material.dart';
import '../models/payment.dart';
import '../widgets/payment_tile.dart';

class PaymentDetailsScreen extends StatelessWidget {
  final Payment payment;

  const PaymentDetailsScreen({
    super.key,
    required this.payment,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: Text(
    '${payment.title} · ${payment.category}',
  ),
),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: CircleAvatar(
              radius: 40,
              child: Icon(
                iconFor(payment.category),
                size: 40,
              ),
            ),
          ),

          const SizedBox(height: 24),

          ListTile(
            leading: const Icon(Icons.category),
            title: const Text('Category'),
            subtitle: Text(payment.category),
          ),

          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text('Date'),
            subtitle: Text(formatDate(payment.date)),
          ),

          ListTile(
            leading: const Icon(Icons.payments),
            title: const Text('Amount'),
            subtitle: Text(formatIqd(payment.amount)),
          ),

          const SizedBox(height: 24),

          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context, true);
            },
            icon: const Icon(Icons.delete),
            label: const Text('Delete payment'),
          ),
          const SizedBox(height: 12),

OutlinedButton(
  onPressed: () {
    Navigator.pop(context, false);
  },
  child: const Text('Keep it'),
),
        ],
      ),
    );
  }
}