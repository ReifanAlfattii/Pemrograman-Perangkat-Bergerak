import 'package:material_ui/material_ui.dart';

import '../models/transaction.dart';
import '../widgets/header_dashboard.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  // 5 data awal dari HOL (nominal Freelance dan Transportasi diubah: Tugas 3)
  // + 3 transaksi baru (Beasiswa, Langganan Internet, Kopi).
  final List<Transaction> transactions = [
    Transaction(
      id: 1,
      title: 'Belanja Bulanan',
      category: 'Belanja',
      amount: 300000,
      type: 'expense',
      date: DateTime(2026, 11, 21),
    ),
    Transaction(
      id: 2,
      title: 'Makan Siang',
      category: 'Makanan',
      amount: 50000,
      type: 'expense',
      date: DateTime(2026, 11, 21),
    ),
    Transaction(
      id: 3,
      title: 'Freelance',
      category: 'Gaji',
      amount: 750000,
      type: 'income',
      date: DateTime(2026, 11, 20),
    ),
    Transaction(
      id: 4,
      title: 'Transportasi',
      category: 'Transportasi',
      amount: 175000,
      type: 'expense',
      date: DateTime(2026, 11, 19),
    ),
    Transaction(
      id: 5,
      title: 'Uang Saku',
      category: 'Pendidikan',
      amount: 2000000,
      type: 'income',
      date: DateTime(2026, 11, 18),
    ),
    Transaction(
      id: 6,
      title: 'Beasiswa',
      category: 'Pendidikan',
      amount: 1000000,
      type: 'income',
      date: DateTime(2026, 11, 22),
    ),
    Transaction(
      id: 7,
      title: 'Langganan Internet',
      category: 'Tagihan',
      amount: 100000,
      type: 'expense',
      date: DateTime(2026, 11, 22),
    ),
    Transaction(
      id: 8,
      title: 'Kopi',
      category: 'Makanan',
      amount: 25000,
      type: 'expense',
      date: DateTime(2026, 11, 23),
    ),
  ];

  double get totalIncome => transactions
      .where((t) => t.isIncome)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalExpense => transactions
      .where((t) => !t.isIncome)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get balance => totalIncome - totalExpense;

  String rupiah(double value) {
    final digits = value.round().toString();
    final buffer = StringBuffer();

    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(digits[i]);
    }

    return 'Rp ${buffer.toString()}';
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    // Terbaru di atas (FR-01: transaksi terbaru berdasarkan tanggal).
    final sorted = [...transactions]..sort((a, b) => b.date.compareTo(a.date));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Money Tracker'),
        backgroundColor: primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: Center(
        // Batasi lebar agar tetap rapi di layar lebar (tablet/web/desktop).
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HeaderDashboard(
                  greeting: 'Halo, Mahasiswa! 👋',
                  subtitle: 'Kelola keuanganmu dengan lebih baik',
                ),
                const SizedBox(height: 22),

                // SALDO
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        primary,
                        Color.lerp(primary, Colors.black, 0.3)!,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Saldo Saat Ini',
                              style: TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(height: 10),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                rupiah(balance),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(
                        Icons.account_balance_wallet,
                        color: Colors.white70,
                        size: 40,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // RINGKASAN
                Row(
                  children: [
                    SummaryCard(
                      title: 'Pemasukan',
                      amount: rupiah(totalIncome),
                      icon: Icons.arrow_upward,
                      color: Colors.green,
                      backgroundColor: Colors.green.shade50,
                      subtitle:
                          '${transactions.where((t) => t.isIncome).length} transaksi',
                    ),
                    const SizedBox(width: 12),
                    SummaryCard(
                      title: 'Pengeluaran',
                      amount: rupiah(totalExpense),
                      icon: Icons.arrow_downward,
                      color: Colors.red,
                      backgroundColor: Colors.red.shade50,
                      subtitle:
                          '${transactions.where((t) => !t.isIncome).length} transaksi',
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                const Text(
                  'Transaksi Terbaru',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                // DAFTAR TRANSAKSI
                ...sorted.map((t) => TransactionTile(transaction: t)),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Analitik'),
          NavigationDestination(
            icon: Icon(Icons.receipt_long),
            label: 'Transaksi',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
