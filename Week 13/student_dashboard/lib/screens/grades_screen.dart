import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import '../widgets/info_tile.dart';
import '../widgets/page_list.dart';

class GradesScreen extends StatelessWidget {
  const GradesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PageList(
      children: [
        Text(
          'Sample data for the lab exercise.',
          style: TextStyle(color: AppColors.muted),
        ),
        InfoTile(
          icon: Icons.phone_android,
          title: 'Mobile Programming',
          subtitle: 'Score 88',
          color: Color(0xFFD6336C),
          trailing: _Grade('A'),
        ),
        InfoTile(
          icon: Icons.language,
          title: 'Web Programming',
          subtitle: 'Score 82',
          color: Color(0xFFD6336C),
          trailing: _Grade('AB'),
        ),
        InfoTile(
          icon: Icons.storage,
          title: 'Database Systems',
          subtitle: 'Score 79',
          color: Color(0xFFD6336C),
          trailing: _Grade('B+'),
        ),
      ],
    );
  }
}

class _Grade extends StatelessWidget {
  const _Grade(this.letter);

  final String letter;

  @override
  Widget build(BuildContext context) {
    return Text(
      letter,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: AppColors.primary,
      ),
    );
  }
}
