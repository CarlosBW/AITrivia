import 'package:flutter_test/flutter_test.dart';
import 'package:trivia_ia_flutter/services/progress_celebrations.dart';

void main() {
  group('gainedLevel', () {
    test('subir de nivel se celebra', () {
      expect(gainedLevel(4, 5), isTrue);
      expect(gainedLevel(4, 6), isTrue);
    });

    test('la primera lectura, o seguir igual, no', () {
      expect(gainedLevel(null, 5), isFalse);
      expect(gainedLevel(5, 5), isFalse);
      expect(gainedLevel(5, 4), isFalse);
    });
  });

  group('isLeaguePromotion', () {
    const leagues = ['bronze', 'silver', 'gold'];

    test('pasar a una liga más alta es un ascenso', () {
      expect(isLeaguePromotion('bronze', 'silver', leagues), isTrue);
      expect(isLeaguePromotion('bronze', 'gold', leagues), isTrue);
    });

    test('quedarse, bajar o no saber de dónde se viene no lo es', () {
      expect(isLeaguePromotion('silver', 'silver', leagues), isFalse);
      expect(isLeaguePromotion('gold', 'silver', leagues), isFalse);
      expect(isLeaguePromotion(null, 'gold', leagues), isFalse);
      expect(isLeaguePromotion('silver', null, leagues), isFalse);
      expect(isLeaguePromotion('otra', 'gold', leagues), isFalse);
      expect(isLeaguePromotion('silver', 'otra', leagues), isFalse);
    });
  });

  group('rankClimb', () {
    test('subir puestos en la misma semana dice de cuál a cuál', () {
      final climb = rankClimb(
        before: 8,
        beforeWeekId: '2026-12-07',
        after: 5,
        afterWeekId: '2026-12-07',
      );
      expect(climb!.rank, 5);
      expect(climb.previous, 8);
    });

    test('quedarse o bajar no se celebra', () {
      expect(
        rankClimb(
          before: 5,
          beforeWeekId: 'w',
          after: 5,
          afterWeekId: 'w',
        ),
        isNull,
      );
      expect(
        rankClimb(
          before: 5,
          beforeWeekId: 'w',
          after: 9,
          afterWeekId: 'w',
        ),
        isNull,
      );
    });

    test('el primer juego de la semana solo dice el puesto', () {
      final first = rankClimb(
        before: null,
        beforeWeekId: null,
        after: 12,
        afterWeekId: 'w2',
      );
      expect(first!.rank, 12);
      expect(first.previous, isNull);

      final newWeek = rankClimb(
        before: 2,
        beforeWeekId: 'w1',
        after: 12,
        afterWeekId: 'w2',
      );
      expect(newWeek!.previous, isNull);
    });

    test('sin puesto conocido no hay nada que decir', () {
      expect(
        rankClimb(
          before: 3,
          beforeWeekId: 'w',
          after: null,
          afterWeekId: 'w',
        ),
        isNull,
      );
    });
  });

  group('topicMilestone', () {
    test('la mitad y el final de un tema son hitos', () {
      expect(
        topicMilestone(levelNumber: 5, levelCount: 10),
        TopicMilestone.halfway,
      );
      expect(
        topicMilestone(levelNumber: 10, levelCount: 10),
        TopicMilestone.complete,
      );
      expect(
        topicMilestone(levelNumber: 20, levelCount: 20),
        TopicMilestone.complete,
      );
    });

    test('los demás niveles no', () {
      expect(topicMilestone(levelNumber: 4, levelCount: 10), isNull);
      expect(topicMilestone(levelNumber: 6, levelCount: 10), isNull);
      expect(topicMilestone(levelNumber: 1, levelCount: 1), isNull);
      expect(topicMilestone(levelNumber: 0, levelCount: 10), isNull);
    });
  });
}
