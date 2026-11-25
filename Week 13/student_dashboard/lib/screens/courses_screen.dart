import 'package:material_ui/material_ui.dart';

import '../widgets/info_tile.dart';
import '../widgets/page_list.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PageList(
      children: [
        InfoTile(
          icon: Icons.phone_android,
          title: 'Mobile Programming',
          subtitle: 'Flutter and Dart · 3 credits',
        ),
        InfoTile(
          icon: Icons.language,
          title: 'Web Programming',
          subtitle: 'HTML, CSS, JavaScript · 3 credits',
          color: Colors.orange,
        ),
        InfoTile(
          icon: Icons.storage,
          title: 'Database Systems',
          subtitle: 'SQL and data modeling · 3 credits',
          color: Colors.green,
        ),
        InfoTile(
          icon: Icons.account_tree,
          title: 'Data Structures',
          subtitle: 'Lists, trees, and graphs · 3 credits',
          color: Colors.deepPurple,
        ),
        InfoTile(
          icon: Icons.router,
          title: 'Computer Networks',
          subtitle: 'Protocols and routing · 3 credits',
          color: Color(0xFFD6336C),
        ),
      ],
    );
  }
}
