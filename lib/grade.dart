// Lab L2 - Grade Logic
// COE67-332

// Step 1: Calculate grade from score.
String gradeFor(double score) {
  if (score < 0 || score > 100) {
    throw RangeError.range(score, 0, 100, 'score');
  }

  if (score >= 80) return 'A';
  if (score >= 75) return 'B+';
  if (score >= 70) return 'B';
  if (score >= 65) return 'C+';
  if (score >= 60) return 'C';
  if (score >= 55) return 'D+';
  if (score >= 50) return 'D';

  return 'F';
}

// Step 2: Student class.
class Student {
  const Student({
    required this.name,
    required this.score,
    this.nickname,
  });

  final String name;
  final double score;
  final String? nickname;

  // Use nickname if available, otherwise use name.
  String get displayName => nickname ?? name;

  // Calculate student's grade.
  String get grade => gradeFor(score);
}

// Step 2: Calculate average score.
double average(List<Student> students) {
  if (students.isEmpty) return 0;

  double total = 0;

  for (final s in students) {
    total += s.score;
  }

  return total / students.length;
}