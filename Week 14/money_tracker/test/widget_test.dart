import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:money_tracker/main.dart';

void main() {
  testWidgets('Dashboard menampilkan ringkasan dan transaksi', (tester) async {
    tester.view.physicalSize = const Size(1080, 4000);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MoneyTrackerApp());

    expect(find.text('Money Tracker'), findsOneWidget);
    // Pemasukan 750k+2jt+1jt, pengeluaran 300k+50k+175k+100k+25k.
    expect(find.text('Rp 3.100.000'), findsOneWidget); // saldo
    expect(find.text('Rp 3.750.000'), findsOneWidget); // pemasukan
    expect(find.text('Rp 650.000'), findsOneWidget); // pengeluaran
    expect(find.byType(ListTile), findsNWidgets(8));
    expect(find.byType(NavigationDestination), findsNWidgets(4));
    expect(find.byIcon(Icons.add), findsOneWidget);

    await tester.tap(find.text('Analitik'));
    await tester.pump();
    final bar = tester.widget<NavigationBar>(find.byType(NavigationBar));
    expect(bar.selectedIndex, 1);
  });
}
