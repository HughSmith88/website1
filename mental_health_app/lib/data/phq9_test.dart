import 'package:mental_health_app/models/test_model.dart';

final phq9Test = Test(
  id: 'phq9',
  title: 'PHQ-9 (우울증)',
  description: '주요 우울장애 선별검사',
  questions: [
    Question(
      text: '지난 2주 동안, 다음의 문제들이 당신을 얼마나 자주 괴롭혔습니까?',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '매사에 흥미나 즐거움을 거의 느끼지 못함',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '기분이 가라앉거나, 우울하거나, 희망이 없음',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '잠들기 어렵거나, 자주 깨거나, 혹은 잠을 너무 많이 잠',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '피곤하고 기운이 거의 없음',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '식욕이 없거나, 혹은 너무 많이 먹음',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '내 자신이 싫거나, 내가 실패자라고 느끼거나, 가족을 실망시켰다고 느낌',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '신문을 읽거나 TV를 보는 것과 같은 일상적인 일에 집중하기 어려움',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '다른 사람들이 알아챌 정도로 말과 행동이 느리거나, 혹은 너무 안절부절못해서 평소보다 많이 움직임',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
    Question(
      text: '차라리 죽는 것이 낫겠다고 생각하거나, 어떻게든 자해를 하려고 생각함',
      options: ['전혀 없음', '며칠 동안', '일주일 이상', '거의 매일'],
      scores: [0, 1, 2, 3],
    ),
  ],
);
