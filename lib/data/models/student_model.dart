class Student {
  final String name;
  final Map<String, int> grades; // Fan: Baho

  Student({required this.name, required this.grades});

  double get averageGrade {
    if (grades.isEmpty) return 0.0;
    return grades.values.reduce((a, b) => a + b) / grades.length;
  }
}