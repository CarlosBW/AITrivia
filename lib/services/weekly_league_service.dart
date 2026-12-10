import 'package:cloud_firestore/cloud_firestore.dart';

import 'filler_rivals.dart';

class WeeklyLeagueService {
  WeeklyLeagueService._();

  static final instance = WeeklyLeagueService._();

  FirebaseFirestore get _db => FirebaseFirestore.instance;

  String currentWeekId([DateTime? now]) {
    final date = now ?? DateTime.now();
    final monday = date.subtract(Duration(days: date.weekday - 1));

    final y = monday.year.toString().padLeft(4, '0');
    final m = monday.month.toString().padLeft(2, '0');
    final d = monday.day.toString().padLeft(2, '0');

    return '$y-$m-$d';
  }

  DateTime nextResetDate([DateTime? now]) {
    final date = now ?? DateTime.now();
    final monday = date.subtract(Duration(days: date.weekday - 1));
    return DateTime(monday.year, monday.month, monday.day).add(
      const Duration(days: 7),
    );
  }

  Duration timeUntilReset([DateTime? now]) {
    final date = now ?? DateTime.now();
    return nextResetDate(date).difference(date);
  }

  DocumentReference<Map<String, dynamic>> weeklyPlayerRef({
    required String uid,
    required String weekId,
    required String leagueId,
  }) {
    return _db
        .collection('weekly_leagues')
        .doc(weekId)
        .collection(leagueId)
        .doc(uid);
  }

  /// The league [uid] is playing [weekId] in, or null before their first
  /// game of the week. Fixed for the whole week: a promotion takes effect
  /// from the next one, so the board to show is this one, not the league
  /// the player's total score now reaches.
  Future<String?> weekLeagueId({
    required String uid,
    required String weekId,
  }) async {
    final snap = await _db
        .collection('users')
        .doc(uid)
        .collection('weekly_participation')
        .doc(weekId)
        .get();
    return snap.data()?['leagueId'] as String?;
  }

  /// [uid]'s place in the league they are playing [weekId] in, 1 being
  /// first, or null before their first game of the week. Two reads and
  /// two counts, whatever the size of the league.
  ///
  /// It is the place the board shows, filler rivals included (see
  /// filler_rivals.dart); the server ranks for rewards without them.
  Future<int?> myRank({required String uid, required String weekId}) async {
    final leagueId = await weekLeagueId(uid: uid, weekId: weekId);
    if (leagueId == null) return null;

    final row = await weeklyPlayerRef(
      uid: uid,
      weekId: weekId,
      leagueId: leagueId,
    ).get();
    final score = row.data()?['weeklyScore'];
    if (score is! num) return null;

    final board =
        _db.collection('weekly_leagues').doc(weekId).collection(leagueId);
    final ahead = await board
        .where('weeklyScore', isGreaterThan: score)
        .count()
        .get();
    final players = await board.count().get();
    final fillers = weeklyFillers(
      weekId: weekId,
      leagueId: leagueId,
      now: DateTime.now(),
      realPlayers: players.count ?? fillerBoardSize,
    );
    return (ahead.count ?? 0) +
        fillersAhead(fillers, 'weeklyScore', score) +
        1;
  }

  Query<Map<String, dynamic>> weeklyLeaderboardQuery({
    required String weekId,
    required String leagueId,
    int limit = 50,
  }) {
    return _db
        .collection('weekly_leagues')
        .doc(weekId)
        .collection(leagueId)
        .orderBy('weeklyScore', descending: true)
        .limit(limit);
  }
}