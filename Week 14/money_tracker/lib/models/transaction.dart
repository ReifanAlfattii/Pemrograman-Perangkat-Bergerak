class Transaction {
  final int id;
  final String title;
  final String category;
  final double amount;
  final String type; // 'income' atau 'expense'
  final DateTime date;

  const Transaction({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.type,
    required this.date,
  });

  bool get isIncome => type == 'income';

  /// Tanggal dalam format dd/mm/yyyy.
  String get dateLabel =>
      '${date.day.toString().padLeft(2, '0')}/'
      '${date.month.toString().padLeft(2, '0')}/${date.year}';
}

// Latihan Langkah 3.
final contohTransaksi = Transaction(
  id: 0,
  title: 'Uang Saku',
  category: 'Pendidikan',
  amount: 1500000,
  type: 'income',
  date: DateTime(2026, 11, 1),
);
