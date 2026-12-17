import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gentrack_week02/models/payment.dart';
import 'package:gentrack_week02/screen/categories_screen.dart';
import 'package:gentrack_week02/widgets/payment_list.dart';
import 'package:gentrack_week02/widgets/summary_card.dart';
import 'package:gentrack_week02/widgets/category_chips.dart';
import 'package:gentrack_week02/services/payment_storage.dart';
import 'payment_details_screen.dart';
import 'add_payment_screen.dart';
import 'rate_screen.dart';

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
  final List<Payment> _payments = [];

  final PaymentStorage _storage = PaymentStorage();

  String _category = 'All';

  @override
  void initState() {
    super.initState();
    unawaited(_loadPayments());
  }

  Future<void> _loadPayments() async {
    final payments = await _storage.loadPayments();

    if (!mounted) return;

    setState(() {
      _payments
        ..clear()
        ..addAll(payments);
    });
  }

  Future<void> _savePayments() async {
    await _storage.savePayments(_payments);
  }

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

  Future<void> _addPayment() async {
    final payment = await Navigator.push<Payment>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddPaymentScreen(),
      ),
    );

    if (payment == null || !mounted) return;

    setState(() {
      _payments.insert(0, payment);
    });

    await _savePayments();
  }

  void _selectCategory(String category) {
    setState(() {
      _category = category;
    });
  }

  void _deletePayment(Payment payment) {
    final index = _payments.indexOf(payment);

    if (index == -1) return;

    setState(() {
      _payments.removeAt(index);
    });

    unawaited(_savePayments());

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Deleted: ${payment.title} (${formatIqd(payment.amount)})',
        ),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'BRING BACK',
          onPressed: () {
            setState(() {
              final restoreIndex =
                  index > _payments.length ? _payments.length : index;

              _payments.insert(restoreIndex, payment);
            });

            unawaited(_savePayments());
          },
        ),
      ),
    );
  }

  Future<void> _openCategories() async {
    final picked = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => CategoriesScreen(payments: _payments),
      ),
    );

    if (!mounted) return;

    if (picked != null) {
      _selectCategory(picked);
    }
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
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.help_outline),
          onPressed: () {
            Navigator.pushNamed(context, '/help');
          },
        ),
        title: const Text('GenTrack'),
        actions: [
          IconButton(
            icon: const Icon(Icons.grid_view),
            onPressed: _openCategories,
          ),
          IconButton(
  icon: const Icon(Icons.currency_exchange),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RatesScreen(
          total: totalOf(_payments),
        ),
      ),
    );
  },
),
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.pushNamed(context, '/about');
            },
          ),
          IconButton(
            icon: const Icon(Icons.dark_mode),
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
            onDelete: _deletePayment,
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
        onPressed: _addPayment, // this is for the add payments in flutter 
        child: const Icon(Icons.add),
      ),
    );
  }
}