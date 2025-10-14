import 'package:mental_health_app/models/test_model.dart';

final isiKTest = Test(
  id: 'isi-k',
  title: 'ISI-K (불면증)',
  description: '불면증 심각도 척도',
  questions: [
    Question(
      text: '잠들기 어려운 정도',
      options: ['없음', '가벼움', '중간', '심함', '매우 심함'],
      scores: [0, 1, 2, 3, 4],
    ),
    Question(
      text: '잠을 유지하기 어려운 정도',
      options: ['없음', '가벼움', '중간', '심함', '매우 심함'],
      scores: [0, 1, 2, 3, 4],
    ),
    Question(
      text: '너무 일찍 깨는 문제',
      options: ['없음', '가벼움', '중간', '심함', '매우 심함'],
      scores: [0, 1, 2, 3, 4],
    ),
    Question(
      text: '현재 수면 양상에 얼마나 만족하십니까?',
      options: ['매우 만족', '만족', '약간 만족', '불만족', '매우 불만족'],
      scores: [0, 1, 2, 3, 4],
    ),
    Question(
      text: '수면 문제가 낮 동안의 기능(예: 피로, 집중력, 기억력)에 어느 정도 지장을 줍니까?',
      options: ['전혀 지장 없음', '약간', '어느 정도', '많이', '매우 많이'],
      scores: [0, 1, 2, 3, 4],
    ),
    Question(
      text: '다른 사람들이 당신의 수면 문제로 인해 삶의 질이 저하되었다고 어느 정도 알아차립니까?',
      options: ['전혀 그렇지 않음', '약간', '어느 정도', '많이', '매우 많이'],
      scores: [0, 1, 2, 3, 4],
    ),
    Question(
      text: '현재의 수면 문제에 대해 얼마나 걱정하거나 괴로워하십니까?',
      options: ['전혀 그렇지 않음', '약간', '어느 정도', '많이', '매우 많이'],
      scores: [0, 1, 2, 3, 4],
    ),
  ],
);
