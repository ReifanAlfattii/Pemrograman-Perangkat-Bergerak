class Student {
  const Student({
    required this.name,
    required this.nrp,
    required this.major,
    required this.department,
    required this.className,
  });

  final String name;
  final String nrp;
  final String major;
  final String department;
  final String className;

  /// Swap this file for a real photo (same name) to replace the placeholder.
  static const photoAsset = 'assets/images/profile.png';
}

const student = Student(
  name: 'Reifan Al-fattii Cahyadewa',
  nrp: '5053251046',
  major: 'Rekayasa Perangkat Lunak',
  department: 'Teknik Informatika',
  className: 'Kelas M',
);
