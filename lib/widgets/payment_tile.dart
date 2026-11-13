import 'package:flutter/material.dart';
import '../models/payment.dart';

class PaymentTile extends StatelessWidget {
  final Payment payment;
  final VoidCallback onDelete;

  const PaymentTile({
    super.key,
    required this.payment,
    required this.onDelete,
  });

  IconData _iconForCategory(String category) {
    switch (category) {
      case 'Generator':
        return Icons.power;
      case 'Mains':
        return Icons.bolt;
      case 'Fuel':
        return Icons.local_gas_station;
      case 'Repairs':
        return Icons.build;
      default:
        return Icons.receipt;
    }
  }

  Color _colorForCategory(BuildContext context, String category) {
    final colors = Theme.of(context).colorScheme;

    switch (category) {
      case 'Generator':
        return colors.primaryContainer;
      case 'Mains':
        return colors.secondaryContainer;
      case 'Fuel':
        return colors.tertiaryContainer;
      case 'Repairs':
        return colors.surfaceContainerHighest;
      default:
        return colors.primaryContainer;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: _colorForCategory(context, payment.category),
        child: Icon(
          _iconForCategory(payment.category),
          color: Theme.of(context).colorScheme.onSurface,
          size: 18,
        ),
      ),
      title: Text(payment.title),
      subtitle: Text(
        '${payment.category} • ${payment.date.day}/${payment.date.month}/${payment.date.year}',
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            formatIqd(payment.amount),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}