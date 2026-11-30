import 'package:flutter/material.dart';
import 'package:gentrack_week02/models/payment.dart';
import 'package:gentrack_week02/widgets/payment_list.dart';
import 'package:gentrack_week02/widgets/summary_card.dart';
import 'package:gentrack_week02/widgets/category_chips.dart';
import 'payment_details_screen.dart';

class HomeScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Payment> _payments = [...samplePayments];
  String _category = 'All';

  List<Payment> _filtered() {
    if (_category == 'All') return _payments;

    final result = <Payment>[];

    for (final e in _payments) {
      if (e.category == _category) {
        result.add(e);
      }
    }

    return result;
  }

  void _selectCategory(String category) {
    setState(() {
      _category = category;
    });
  }

  void _deletePayment(Payment payment) {
    setState(() {
      _payments.remove(payment);
    });
  }

  void _addPayment() {
    setState(() {
      _payments.insert(
        0,
        Payment(
          title: 'Fuse',
          amount: 2000,
          category: 'Generator',
          date: DateTime.now(),
        ),
      );
    });
  }

  Future<void> _openDetails(Payment payment) async {
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentDetailsScreen(
          payment: payment,
        ),
      ),
    );

    if (deleted == true) {
      _deletePayment(payment);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GenTrack'),
       actions: [
  IconButton(
    icon: const Icon(Icons.help_outline),
    onPressed: () {
      Navigator.pushNamed(context, '/help');
    },
  ),
  IconButton(
    icon: const Icon(Icons.info_outline),
    onPressed: () {
      Navigator.pushNamed(context, '/about');
    },
  ),
  IconButton(
    icon: Icon(
      widget.isDark ? Icons.light_mode : Icons.dark_mode,
    ),
    onPressed: widget.onToggleTheme,
  ),
],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final visible = _filtered();

          final card = SummaryCard(
            total: totalOf(visible),
            count: visible.length,
          );

          final chips = CategoryChips(
            selected: _category,
            onSelected: _selectCategory,
          );

          final list = PaymentList(
            payments: visible,
            onTab: _openDetails,
          );

          if (constraints.maxWidth < 600) {
            return Column(
              children: [
                card,
                chips,
                Expanded(child: list),
              ],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 360,
                child: Column(
                  children: [card, chips],
                ),
              ),
              Expanded(child: list),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addPayment,
        child: const Icon(Icons.add),
      ),
    );
  }
}