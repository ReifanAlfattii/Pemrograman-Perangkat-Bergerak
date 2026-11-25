import 'package:material_ui/material_ui.dart';

import '../models/menu_item.dart';
import '../models/student.dart';
import '../theme.dart';
import '../widgets/counter_card.dart';
import '../widgets/menu_card.dart';
import '../widgets/page_list.dart';
import '../widgets/profile_card.dart';
import 'assignments_screen.dart';
import 'courses_screen.dart';
import 'flutter_screen.dart';
import 'grades_screen.dart';
import 'materials_screen.dart';

const menus = [
  MenuItem(
    title: 'Flutter',
    icon: Icons.code,
    color: Color(0xFFDCEEFF),
    iconColor: Colors.blue,
    page: DetailPage(title: 'Flutter', child: FlutterScreen()),
  ),
  MenuItem(
    title: 'Courses',
    icon: Icons.school,
    color: Color(0xFFFFEFD9),
    iconColor: Colors.orange,
    page: DetailPage(title: 'Courses', child: CoursesScreen()),
  ),
  MenuItem(
    title: 'Materials',
    icon: Icons.menu_book,
    color: Color(0xFFDCF9DF),
    iconColor: Colors.green,
    page: DetailPage(title: 'Materials', child: MaterialsScreen()),
  ),
  MenuItem(
    title: 'Assignments',
    icon: Icons.assignment,
    color: Color(0xFFEDE1FF),
    iconColor: Colors.deepPurple,
    page: DetailPage(title: 'Assignments', child: AssignmentsScreen()),
  ),
  MenuItem(
    title: 'Grades',
    icon: Icons.grading,
    color: Color(0xFFFFE3EA),
    iconColor: Color(0xFFD6336C),
    page: DetailPage(title: 'Grades', child: GradesScreen()),
  ),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int counter = 0;
  bool isFavorite = false;

  void incrementCounter() => setState(() => counter++);

  void decrementCounter() {
    if (counter > 0) setState(() => counter--);
  }

  void resetCounter() => setState(() => counter = 0);

  void toggleFavorite() => setState(() => isFavorite = !isFavorite);

  @override
  Widget build(BuildContext context) {
    // shortcut: the 5th menu (Grades) gets its own full-width row so the grid
    // has no empty slot; revisit if the menu count changes.
    final gridMenus = menus.take(4);
    final lastMenu = menus.last;

    return PageList(
      children: [
        const Text(
          'Hello, Reifan!',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.ink,
          ),
        ),
        const Text(
          'Welcome to Mobile Programming',
          style: TextStyle(fontSize: 16, color: AppColors.muted),
        ),
        const SizedBox(height: 4),
        ProfileCard(
          student: student,
          isFavorite: isFavorite,
          onToggleFavorite: toggleFavorite,
        ),
        CounterCard(
          value: counter,
          onDecrement: decrementCounter,
          onIncrement: incrementCounter,
          onReset: resetCounter,
        ),
        const SizedBox(height: 8),
        const Text(
          'Learning Menu',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.ink,
          ),
        ),
        // shrinkWrap + no scrolling: the grid sits inside the page's ListView.
        GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.35,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [for (final m in gridMenus) MenuCard(item: m)],
        ),
        SizedBox(height: 84, child: MenuCard(item: lastMenu)),
      ],
    );
  }
}
