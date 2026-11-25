import 'package:material_ui/material_ui.dart';

import '../models/student.dart';
import '../theme.dart';
import '../widgets/info_tile.dart';
import '../widgets/page_list.dart';
import '../widgets/profile_avatar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageList(
      children: [
        const SizedBox(height: 8),
        const Center(
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.fromBorderSide(
                BorderSide(color: AppColors.border),
              ),
            ),
            child: ProfileAvatar(radius: 56),
          ),
        ),
        Text(
          student.name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: 8),
        InfoTile(
          icon: Icons.badge_outlined,
          title: student.nrp,
          subtitle: 'NRP',
        ),
        InfoTile(
          icon: Icons.school_outlined,
          title: student.major,
          subtitle: 'Study program',
        ),
        InfoTile(
          icon: Icons.apartment_outlined,
          title: student.department,
          subtitle: 'Department',
        ),
        InfoTile(
          icon: Icons.groups_outlined,
          title: student.className,
          subtitle: 'Class',
        ),
      ],
    );
  }
}
