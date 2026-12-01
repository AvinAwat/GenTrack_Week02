import 'package:flutter/material.dart';
import '../models/payment.dart';
import '../widgets/category_chips.dart';
import '../widgets/payment_tile.dart';

class CategoriesScreen extends StatelessWidget {
  final List<Payment> payments;

  const CategoriesScreen({
    super.key,
    required this.payments,
  });

  int _totalFor(String category) {
    int total = 0;

    for (final e in payments) {
      if (e.category == category) {
        total += e.amount;
      }
    }

    return total;
  }

  int _countFor(String category) {
    int count = 0;

    for (final e in payments) {
      if (e.category == category) {
        count++;
      }
    }

    return count;
  }

  @override
  Widget build(BuildContext context) {
    final names = categories.sublist(1);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: names.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          final name = names[index];

          return Card(
            child: InkWell(
              onTap: () {
                Navigator.pop(context, name);
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(iconFor(name), size: 40),
                  const SizedBox(height: 8),
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(formatIqd(_totalFor(name))),
                  Text('${_countFor(name)} items'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}