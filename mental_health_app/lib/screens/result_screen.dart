import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mental_health_app/models/result_model.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final String testId;

  const ResultScreen({super.key, required this.score, required this.testId});

  String _getInterpretation(String testId, int score) {
    if (testId == 'gad7') {
      if (score >= 15) {
        return '심한 불안 상태입니다. 전문가의 도움이 필요할 수 있습니다.';
      } else if (score >= 10) {
        return '중간 정도의 불안 상태입니다. 전문가와 상담을 고려해보세요.';
      } else if (score >= 5) {
        return '가벼운 불안 상태입니다. 스트레스 관리가 필요합니다.';
      } else {
        return '불안 증상이 거의 없습니다.';
      }
    } else if (testId == 'phq9') {
      if (score >= 20) {
        return '심한 우울 상태입니다. 전문가의 도움이 반드시 필요합니다.';
      } else if (score >= 15) {
        return '중간 정도의 심한 우울 상태입니다. 전문가와 상담을 권장합니다.';
      } else if (score >= 10) {
        return '중간 정도의 우울 상태입니다. 기분 전환과 휴식이 필요합니다.';
      } else if (score >= 5) {
        return '가벼운 우울 상태입니다. 자신의 기분을 잘 관찰해보세요.';
      } else {
        return '우울 증상이 거의 없습니다.';
      }
    } else if (testId == 'pss10') {
      if (score >= 19) {
        return '심한 스트레스 상태입니다. 전문가의 도움이 필요할 수 있습니다.';
      } else if (score >= 17) {
        return '중간 정도의 스트레스 상태입니다. 스트레스 해소 활동이 필요합니다.';
      } else if (score >= 14) {
        return '가벼운 스트레스 상태입니다. 스트레스의 영향을 받기 시작했습니다.';
      } else {
        return '정상적인 스트레스 상태입니다.';
      }
    } else if (testId == 'isi-k') {
      if (score >= 22) {
        return '심한 불면증입니다. 전문가의 도움이 필요합니다.';
      } else if (score >= 15) {
        return '중등도의 불면증입니다. 전문가와 상담을 고려해보세요.';
      } else if (score >= 8) {
        return '가벼운 불면증입니다. 수면 습관을 개선해보세요.';
      } else {
        return '정상적인 수면 상태입니다.';
      }
    } else if (testId == 'pcl5') {
      if (score >= 33) {
        return '외상 후 스트레스 장애가 의심됩니다. 전문가의 도움이 필요합니다.';
      } else {
        return '외상 후 스트레스 증상이 심각하지 않은 수준입니다.';
      }
    } else if (testId == 'audit-k') {
      if (score >= 20) {
        return '알코올 의존이 심각하게 의심됩니다. 전문가의 도움이 반드시 필요합니다.';
      } else if (score >= 12) {
        return '문제 음주 상태입니다. 음주 습관을 점검하고 줄여나갈 필요가 있습니다.';
      } else if (score >= 9) {
        return '위험 음주 수준입니다. 주의가 필요합니다.';
      } else {
        return '정상적인 음주 습관을 가지고 있습니다.';
      }
    } else if (testId == 'mkpq16') {
      if (score >= 6) {
        return '조기정신증의 위험이 있습니다. 전문가와 상담하여 정확한 평가를 받는 것이 중요합니다.';
      } else {
        return '조기정신증의 위험이 낮은 수준입니다.';
      }
    }
    return '결과를 해석할 수 없습니다.';
  }

  Future<void> _saveResult(BuildContext context) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('로그인이 필요합니다.')),
      );
      return;
    }

    final newResult = TestResult(
      testId: testId,
      userId: user.uid,
      score: score,
      date: DateTime.now(),
    );

    try {
      await FirebaseFirestore.instance.collection('results').add({
        'testId': newResult.testId,
        'userId': newResult.userId,
        'score': newResult.score,
        'date': newResult.date,
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('결과가 저장되었습니다.')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('결과 저장에 실패했습니다: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('검사 결과'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              '당신의 점수는',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(
              '$score',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                _getInterpretation(testId, score),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => _saveResult(context),
              child: const Text('결과 저장하기'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text('홈으로 돌아가기'),
            ),
          ],
        ),
      ),
    );
  }
}
