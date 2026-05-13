class Subject {
  String name;
  double marks;

  Subject({required this.name, required this.marks});

  double get gpa {
    if (marks >= 90) return 4.0;
    if (marks >= 80) return 3.6;
    if (marks >= 70) return 3.2;
    if (marks >= 60) return 2.8;
    if (marks >= 50) return 2.4;
    return 0.0;
  }
}
