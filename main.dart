class Student {
  final String name;
  final List<int> marks;

  Student(this.name, this.marks);

  double get average =>
      marks.isEmpty ? 0 : marks.reduce((a, b) => a + b) / marks.length;

  void showResult() {
    final avg = average;
    final status = avg >= 40 ? 'PASS' : 'FAIL';

    print('Name   : $name');
    print('Marks  : $marks');
    print('Average: ${avg.toStringAsFixed(2)}');
    print('Status : $status');
  }
}

void main() {
  final student = Student('Rahul', [78, 85, 92, 64, 71]);
  student.showResult();
}