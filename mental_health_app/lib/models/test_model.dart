class Question {
  final String text;
  final List<String> options;
  final List<int> scores;

  Question({required this.text, required this.options, required this.scores});
}

class Test {
  final String id;
  final String title;
  final String description;
  final List<Question> questions;

  Test({
    required this.id,
    required this.title,
    required this.description,
    required this.questions,
  });
}
