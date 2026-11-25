import 'package:material_ui/material_ui.dart';

import '../widgets/info_tile.dart';
import '../widgets/page_list.dart';

class FlutterScreen extends StatelessWidget {
  const FlutterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PageList(
      children: [
        InfoTile(
          icon: Icons.widgets_outlined,
          title: 'Widgets',
          subtitle: 'Everything on screen is a widget',
        ),
        InfoTile(
          icon: Icons.account_tree_outlined,
          title: 'Widget tree',
          subtitle: 'Parents wrap children to build the UI',
        ),
        InfoTile(
          icon: Icons.lock_outline,
          title: 'StatelessWidget',
          subtitle: 'Static UI with no changing data',
        ),
        InfoTile(
          icon: Icons.sync,
          title: 'StatefulWidget',
          subtitle: 'UI that rebuilds when state changes',
        ),
        InfoTile(
          icon: Icons.bolt,
          title: 'setState()',
          subtitle: 'Updates state and triggers a rebuild',
        ),
      ],
    );
  }
}
