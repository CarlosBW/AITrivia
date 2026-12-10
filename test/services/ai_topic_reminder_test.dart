import 'package:flutter_test/flutter_test.dart';
import 'package:trivia_ia_flutter/services/ai_topic_reminder.dart';

Map<String, dynamic> topic(
  String id, {
  String status = 'ready',
  Object? levels = 10,
  String? title,
}) =>
    {
      'topicId': id,
      'title': title ?? 'Tema $id',
      'status': status,
      'targetLevels': levels,
    };

void main() {
  test('recuerda el tema más nuevo al que le quedan niveles', () {
    final waiting = waitingTopic(
      [topic('a'), topic('b')],
      {'a': 10, 'b': 4},
    );
    expect(waiting, (title: 'Tema b', levelsLeft: 6));
  });

  test('un tema sin empezar tiene todos sus niveles por jugar', () {
    expect(waitingTopic([topic('a')], const {})!.levelsLeft, 10);
  });

  test('un tema extendido cuenta sus niveles nuevos', () {
    expect(waitingTopic([topic('a', levels: 20)], {'a': 10})!.levelsLeft, 10);
  });

  test('sin temas, o con todos terminados, no hay recordatorio', () {
    expect(waitingTopic(const [], const {}), isNull);
    expect(waitingTopic([topic('a')], {'a': 10}), isNull);
    expect(waitingTopic([topic('a')], {'a': 12}), isNull);
  });

  test('un tema que aún se genera, bloqueado o borrado no se recuerda', () {
    expect(
      waitingTopic(
        [
          topic('a', status: 'pending_generation'),
          topic('b', status: 'blocked'),
          topic('c', status: 'deleted'),
        ],
        const {},
      ),
      isNull,
    );
  });

  test('un tema sin título o sin niveles se salta', () {
    expect(
      waitingTopic(
        [topic('a', title: '  '), topic('b', levels: null), topic('c')],
        const {},
      ),
      (title: 'Tema c', levelsLeft: 10),
    );
  });
}
