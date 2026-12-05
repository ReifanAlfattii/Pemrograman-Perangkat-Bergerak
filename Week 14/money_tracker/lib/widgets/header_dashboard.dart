import 'package:material_ui/material_ui.dart';

class HeaderDashboard extends StatelessWidget {
  final String greeting;
  final String subtitle;

  const HeaderDashboard({
    super.key,
    required this.greeting,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          greeting,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 5),
        Text(subtitle),
      ],
    );
  }
}
