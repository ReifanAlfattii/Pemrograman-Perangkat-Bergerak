import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import '../widgets/info_tile.dart';
import '../widgets/page_list.dart';

class AssignmentsScreen extends StatelessWidget {
  const AssignmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PageList(
      children: [
        InfoTile(
          icon: Icons.assignment_outlined,
          title: 'Student Dashboard',
          subtitle: 'Hands-on lab',
          color: Colors.deepPurple,
          trailing: _Status('In progress'),
        ),
        InfoTile(
          icon: Icons.assignment_outlined,
          title: 'Widget exercise',
          subtitle: 'Build a simple UI',
          color: Colors.deepPurple,
          trailing: _Status('Not started'),
        ),
        InfoTile(
          icon: Icons.assignment_turned_in_outlined,
          title: 'Hello World',
          subtitle: 'First Flutter app',
          color: Colors.deepPurple,
          trailing: _Status('Done'),
        ),
      ],
    );
  }
}

class _Status extends StatelessWidget {
  const _Status(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.muted,
      ),
    );
  }
}
