import 'package:flutter/material.dart';
import 'package:mental_health_app/models/test_model.dart';
import 'package:mental_health_app/screens/result_screen.dart'; // Will be created next

class TestScreen extends StatefulWidget {
  final Test test;

  const TestScreen({super.key, required this.test});

  @override
  _TestScreenState createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  final List<int?> _answers = [];

  @override
  void initState() {
    super.initState();
    // Initialize answers list with nulls
    _answers.addAll(List<int?>.filled(widget.test.questions.length, null));
  }

  void _calculateAndShowResult() {
    if (_answers.contains(null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('모든 질문에 답변해주세요.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    int totalScore = 0;
    for (int i = 0; i < widget.test.questions.length; i++) {
      totalScore += widget.test.questions[i].scores[_answers[i]!];
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          score: totalScore,
          testId: widget.test.id,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.test.title),
      ),
      body: ListView.builder(
        itemCount: widget.test.questions.length,
        itemBuilder: (context, index) {
          final question = widget.test.questions[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    question.text,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ...question.options.asMap().entries.map((entry) {
                    final optionIndex = entry.key;
                    final optionText = entry.value;
                    return RadioListTile<int>(
                      title: Text(optionText),
                      value: optionIndex,
                      groupValue: _answers[index],
                      onChanged: (value) {
                        setState(() {
                          _answers[index] = value;
                        });
                      },
                    );
                  }),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _calculateAndShowResult,
        label: const Text('결과 분석'),
        icon: const Icon(Icons.check),
      ),
    );
  }
}
