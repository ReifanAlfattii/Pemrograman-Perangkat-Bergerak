import 'package:material_ui/material_ui.dart';

import 'screens/app_shell.dart';
import 'theme.dart';

void main() {
  runApp(const StudentDashboardApp());
}

class StudentDashboardApp extends StatelessWidget {
  const StudentDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Dashboard',
      theme: buildTheme(),
      home: const AppShell(),
    );
  }
}
