import 'package:material_ui/material_ui.dart';

import '../models/student.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.radius});

  final double radius;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.white,
      child: CircleAvatar(
        radius: radius - 3,
        backgroundImage: const AssetImage(Student.photoAsset),
      ),
    );
  }
}
