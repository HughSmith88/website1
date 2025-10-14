import 'package:mental_health_app/models/test_model.dart';

final gad7Test = Test(
  id: 'gad7',
  title: 'GAD-7 (불안)',
  description: '범불안장애 선별검사',
  questions: [
    Question(
      text: '지난 2주 동안, 다음의 문제들이 당신을 얼마나 자주 괴롭혔습니까?',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '초조하거나 불안하거나 조마조마한 느낌',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '걱정을 멈추거나 조절할 수 없음',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '다양한 것들에 대해 너무 많이 걱정함',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '편안하게 있기가 어려움',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '안절부절못해서 가만히 앉아 있기가 힘듦',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '쉽게 짜증이 나거나 예민해짐',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '마치 끔찍한 일이 일어날 것처럼 두려움을 느낌',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
  ],
);
