import 'package:material_ui/material_ui.dart';

import '../models/student.dart';
import '../theme.dart';
import 'profile_avatar.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.student,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  final Student student;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    const onBlue = TextStyle(color: Colors.white);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 18, 8, 18),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const ProfileAvatar(radius: 36),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.name,
                  style: onBlue.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'NRP ${student.nrp} · ${student.className}',
                  style: onBlue.copyWith(fontSize: 14),
                ),
                Text(student.major, style: onBlue.copyWith(fontSize: 14)),
              ],
            ),
          ),
          IconButton(
            onPressed: onToggleFavorite,
            tooltip: isFavorite ? 'Remove favorite' : 'Add favorite',
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.white,
              size: 28,
            ),
          ),
        ],
      ),
    );
  }
}
