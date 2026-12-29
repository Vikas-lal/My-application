class Student {
  final String name;
  final List<int> marks;

  Student(this.name, this.marks);

  double get average =>
      marks.isEmpty ? 0 : marks.reduce((a, b) => a + b) / marks.length;

  void showResult() {
    final avg = average;
    final status = avg >= 40 ? 'PASS' : 'FAIL';

    log('Name   : $name');
    log('Marks  : $marks');
    log('Average: ${avg.toStringAsFixed(2)}');
    log('Status : $status');
  }
}

void main() {
  final student = Student('Rahul', [78, 85, 92, 64, 71]);
  student.showResult();
}
