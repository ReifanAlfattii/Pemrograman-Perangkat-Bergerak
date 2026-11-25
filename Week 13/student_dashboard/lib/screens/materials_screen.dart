import 'package:material_ui/material_ui.dart';

import '../widgets/info_tile.dart';
import '../widgets/page_list.dart';

class MaterialsScreen extends StatelessWidget {
  const MaterialsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PageList(
      children: [
        InfoTile(
          icon: Icons.slideshow,
          title: 'Introduction to Flutter',
          subtitle: 'Slides',
          color: Colors.green,
        ),
        InfoTile(
          icon: Icons.slideshow,
          title: 'Widget: UI Components in Flutter',
          subtitle: 'Slides · Video',
          color: Colors.green,
        ),
        InfoTile(
          icon: Icons.description_outlined,
          title: 'Student Dashboard Lab',
          subtitle: 'Hands-on lab document',
          color: Colors.green,
        ),
      ],
    );
  }
}
