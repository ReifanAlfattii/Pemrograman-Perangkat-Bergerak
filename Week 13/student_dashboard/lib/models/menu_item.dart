import 'package:material_ui/material_ui.dart';

class MenuItem {
  const MenuItem({
    required this.title,
    required this.icon,
    required this.color,
    required this.iconColor,
    required this.page,
  });

  final String title;
  final IconData icon;
  final Color color;
  final Color iconColor;
  final Widget page;
}
