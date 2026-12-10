import 'package:flutter_test/flutter_test.dart';
import 'package:trivia_ia_flutter/services/filler_rivals.dart';

void main() {
  const week = '2026-12-07'; // lunes
  final sunday = DateTime(2026, 12, 13, 23, 30);

  List<Map<String, dynamic>> weekly({
    String league = 'bronze',
    DateTime? now,
    int real = 0,
    String weekId = week,
  }) =>
      weeklyFillers(
        weekId: weekId,
        leagueId: league,
        now: now ?? sunday,
        realPlayers: real,
      );

  group('liga semanal', () {
    test('rellena hasta diez filas y se retira al llegar jugadores', () {
      expect(weekly().length, fillerBoardSize);
      expect(weekly(real: 4).length, 6);
      expect(weekly(real: 10), isEmpty);
      expect(weekly(real: 37), isEmpty);
    });

    test('los que se quedan son los mismos, no otros', () {
      final all = weekly();
      expect(weekly(real: 4), all.take(6).toList());
    });

    test('todos los teléfonos ven lo mismo', () {
      expect(weekly(), weekly());
    });

    test('cada liga y cada semana tiene los suyos', () {
      Set<Object?> names(List<Map<String, dynamic>> rows) =>
          rows.map((r) => r['username']).toSet();
      expect(names(weekly()).intersection(names(weekly(league: 'gold'))),
          isEmpty);
      expect(weekly(), isNot(weekly(weekId: '2026-12-14',
          now: DateTime(2026, 12, 20, 23, 30))));
    });

    test('los nombres valen como nombres de usuario y no se repiten', () {
      for (final league in ['bronze', 'silver', 'gold', 'diamond', 'master']) {
        final names = weekly(league: league).map((r) => r['username']);
        expect(names.toSet().length, fillerBoardSize);
        for (final name in names) {
          expect(RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(name as String), isTrue);
        }
      }
    });

    test('el puntaje solo crece a lo largo de la semana', () {
      var before = <String, int>{};
      for (var hours = 0; hours <= 7 * 24; hours += 3) {
        final now = DateTime(2026, 12, 7).add(Duration(hours: hours));
        final scores = {
          for (final row in weekly(now: now))
            row['id'] as String: row['weeklyScore'] as int,
        };
        for (final entry in before.entries) {
          expect(scores[entry.key], greaterThanOrEqualTo(entry.value));
        }
        before = scores;
      }
    });

    test('el lunes de madrugada nadie ha jugado aún', () {
      expect(weekly(now: DateTime(2026, 12, 7, 5)), isEmpty);
    });

    test('puntajes que un jugador casual alcanza', () {
      // Un Reto Diario flojo ronda los 150 puntos; siete buenos, 2000.
      for (final row in weekly()) {
        expect(row['weeklyScore'], inInclusiveRange(100, 1500));
      }
      for (final row in weekly(league: 'master')) {
        expect(row['weeklyScore'], inInclusiveRange(150, 2300));
      }
    });

    test('una liga o una semana que no existe no tiene relleno', () {
      expect(weekly(league: 'platino'), isEmpty);
      expect(weekly(weekId: 'semana-uno'), isEmpty);
    });
  });

  group('reto diario', () {
    List<Map<String, dynamic>> daily({int real = 0, DateTime? now}) =>
        dailyFillers(
          dateId: '2026-12-10',
          now: now ?? DateTime(2026, 12, 10, 23, 30),
          realPlayers: real,
        );

    test('rellena con los que jugaron ese día, y se retira', () {
      expect(daily().length, inInclusiveRange(3, fillerBoardSize));
      expect(daily(real: 10), isEmpty);
      expect(daily(now: DateTime(2026, 12, 10, 5)), isEmpty);
    });

    test('es el mismo puntaje que ese día suma en la liga semanal', () {
      for (final row in daily()) {
        final league = row['leagueId'] as String;
        int at(DateTime now) => weekly(league: league, now: now)
            .where((r) => r['id'] == row['id'])
            .fold(0, (sum, r) => sum + (r['weeklyScore'] as int));

        expect(
          at(DateTime(2026, 12, 11)) - at(DateTime(2026, 12, 10)),
          row['score'],
        );
      }
    });

    test('se puntúa como un Reto Diario', () {
      for (final row in daily()) {
        final correct = row['correct'] as int;
        final total = row['totalAnswered'] as int;
        expect(total, greaterThan(correct));
        expect(
          row['score'],
          inInclusiveRange(
            correct * 10 + (correct / total * 100).round(),
            correct * 10 + (correct / total * 100).round() + 10,
          ),
        );
      }
    });
  });

  group('en el tablero', () {
    BoardRow real(String id, int score) =>
        (id: id, data: {'weeklyScore': score}, filler: false);

    test('se intercalan por puntaje', () {
      final rows = withFillers(
        [real('a', 500), real('b', 100)],
        [
          {'id': 'f1', 'weeklyScore': 700},
          {'id': 'f2', 'weeklyScore': 300},
        ],
        'weeklyScore',
      );
      expect(rows.map((r) => r.id), ['f1', 'a', 'f2', 'b']);
      expect(rows.map((r) => r.filler), [true, false, true, false]);
    });

    test('empatado, el jugador real va delante', () {
      final rows = withFillers(
        [real('a', 300)],
        [
          {'id': 'f1', 'weeklyScore': 300},
        ],
        'weeklyScore',
      );
      expect(rows.map((r) => r.id), ['a', 'f1']);
    });

    test('cuenta los que un jugador tiene delante', () {
      final fillers = [
        {'id': 'f1', 'weeklyScore': 700},
        {'id': 'f2', 'weeklyScore': 300},
      ];
      expect(fillersAhead(fillers, 'weeklyScore', 300), 1);
      expect(fillersAhead(fillers, 'weeklyScore', 800), 0);
      expect(fillersAhead(const [], 'weeklyScore', 0), 0);
    });
  });
}
