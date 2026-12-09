

// A single money payment in GenTrack.
class Payment {
  final String title;
  final int amount;
  final String category;
  final DateTime date;

  Payment({
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });

  // Convert payment to a Map.
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
    };
  }

  // Create payment from a Map.
  factory Payment.fromMap(Map<String, dynamic> map) {
    return Payment(
      title: map['title'],
      amount: map['amount'],
      category: map['category'],
      date: DateTime.parse(map['date']),
    );
  }

  @override
  String toString() => '$title ($category): ${formatIqd(amount)}';
}

// Sample data until users can add their own payments.
final List<Payment> samplePayments = [
  Payment(
    title: 'Ampere fee',
    amount: 8000,
    category: 'Generator',
    date: DateTime(2026, 10, 12),
  ),
  Payment(
    title: 'Mains bill',
    amount: 1500,
    category: 'Mains',
    date: DateTime(2026, 10, 12),
  ),
  Payment(
    title: 'Diesel',
    amount: 35000,
    category: 'Fuel',
    date: DateTime(2026, 10, 10),
  ),
  Payment(
    title: 'Electrician',
    amount: 12000,
    category: 'Repairs',
    date: DateTime(2026, 10, 9),
  ),
];

int totalOf(List<Payment> payments) {
  int total = 0;
  for (final e in payments) {
    total += e.amount;
  }
  return total;
}

String formatIqd(int amount) {
  final digits = amount.toString();
  String result = '';
  for (int i = 0; i < digits.length; i++) {
    final left = digits.length - i;
    if (i > 0 && left % 3 == 0) {
      result += ',';
    }
    result += digits[i];
  }
  return 'IQD $result';
}

String formatDate(DateTime date) =>
    '${date.day}/${date.month}/${date.year}';