/// Filler rivals for a board that real players haven't filled yet.
///
/// They exist only on the screen: nothing is written to Firestore, so the
/// server, which pays rewards and promotes by place among the rows it
/// holds, never counts them. They are worked out from the week, the league
/// and the clock alone, so every phone shows the same ones with the same
/// scores, and they leave one by one as real players arrive.
library;

/// A board with fewer real players than this is filled up to it.
const int fillerBoardSize = 10;

/// One row of a board: a real player's document or a filler.
typedef BoardRow = ({String id, Map<String, dynamic> data, bool filler});

const List<String> _leagueIds = ['bronze', 'silver', 'gold', 'diamond', 'master'];

/// Handles, not people's names: nobody is being impersonated. Ten per
/// league, dealt again each week.
const List<String> _names = [
  'Lince_23', 'CometaAzul', 'Quizzero', 'ElBuho', 'Nebula', 'Tucan88',
  'PixelGato', 'ZorroVeloz', 'Mente10', 'Capibara_', 'AstroDato', 'DonDato',
  'Sabiondo', 'Colibri7', 'PulpoSabio', 'Trivio', 'Neurona', 'Chispa_',
  'Kiwi_K', 'Orbita', 'Sapiens99', 'Ajolote', 'Faro_', 'Brisa22',
  'Rayo_22', 'PandaPro', 'Lumen', 'Kraken_', 'Vicuna', 'Condor_',
  'Galaxia', 'Enigma_', 'Delfin_D', 'Rubik', 'Quark', 'Yeti_',
  'Mapache', 'Tango7', 'Alfa_7', 'Bongo', 'Cactus_', 'Dinamo',
  'Eco_', 'Fenix_', 'Gecko', 'Halcon', 'Prisma', 'Nopal',
  'Iguana', 'Tapir_',
];

/// FNV-1a over [key], the same on every platform: `String.hashCode` and
/// a seeded `Random` are not promised to be. The multiplication is split
/// so it stays exact where integers are doubles.
int _hash(String key) {
  var h = 0x811c9dc5;
  for (final unit in key.codeUnits) {
    h ^= unit & 0xff;
    final low = (h & 0xffff) * 16777619;
    final high = ((h >> 16) & 0xffff) * 16777619;
    h = (low + ((high & 0xffff) * 0x10000)) % 0x100000000;
  }
  h ^= h >> 15;
  return h;
}

/// A whole number in `[0, n)` decided by [key].
int _roll(String key, int n) => _hash(key) % n;

DateTime? _mondayOf(String weekId) {
  final parts = weekId.split('-').map(int.tryParse).toList();
  if (parts.length != 3 || parts.contains(null)) return null;
  return DateTime(parts[0]!, parts[1]!, parts[2]!);
}

String _dateId(DateTime d) => '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

/// What filler [index] of a league scored on day [day] of the week (0 is
/// Monday), or null on a day it sat out.
///
/// Built the way a Daily Challenge is scored (see `calculateDailyScore`):
/// ten points a correct answer, the accuracy, two per day of streak. The
/// numbers are a casual player's, a little better in each league.
({int score, int correct, int total, int hour})? _play(
  String weekId,
  int tier,
  int index,
  int day,
) {
  final who = '$weekId|$tier|$index';
  // Each has its own habit: from playing about half the days to nearly all.
  final keenness = 45 + _roll('$who|keen', 46);
  if (_roll('$who|$day|plays', 100) >= keenness) return null;

  final correct = 5 + tier * 2 + _roll('$who|$day|correct', 7);
  final wrong = 1 + _roll('$who|$day|wrong', 6);
  final total = correct + wrong;
  final accuracy = (correct / total * 100).round();
  final streak = _roll('$who|streak', 6);

  return (
    score: correct * 10 + accuracy + streak * 2,
    correct: correct,
    total: total,
    hour: 6 + _roll('$who|$day|hour', 16),
  );
}

/// The fillers of [leagueId]'s board in [weekId], with what they have
/// scored by [now]. As many as it takes to reach [fillerBoardSize] with
/// [realPlayers]; one that hasn't played yet this week isn't listed.
///
/// Each is a row shaped like a real one: `username`, `avatarId`, `level`,
/// `streak`, `weeklyScore`, plus its `id`.
List<Map<String, dynamic>> weeklyFillers({
  required String weekId,
  required String leagueId,
  required DateTime now,
  required int realPlayers,
}) {
  final tier = _leagueIds.indexOf(leagueId);
  final monday = _mondayOf(weekId);
  final wanted = fillerBoardSize - realPlayers;
  if (tier < 0 || monday == null || wanted <= 0) return const [];

  final fillers = <Map<String, dynamic>>[];
  for (var index = 0; index < wanted; index++) {
    var score = 0;
    var played = 0;
    for (var day = 0; day < 7; day++) {
      final date = DateTime(monday.year, monday.month, monday.day + day);
      final play = _play(weekId, tier, index, day);
      if (play == null) continue;
      if (now.isBefore(date.add(Duration(hours: play.hour)))) continue;
      score += play.score;
      played++;
    }
    if (score == 0) continue;
    fillers.add({
      ..._identity(weekId, tier, index),
      'weeklyScore': score,
      'streak': played,
    });
  }
  return fillers;
}

/// The fillers of the Daily Challenge board of [dateId]: two from each
/// league, with the same score that day adds to their weekly one.
///
/// Rows are shaped like the real ones: `username`, `avatarId`, `leagueId`,
/// `score`, `correct`, `totalAnswered`, `streak`, plus `id`.
List<Map<String, dynamic>> dailyFillers({
  required String dateId,
  required DateTime now,
  required int realPlayers,
}) {
  final date = _mondayOf(dateId);
  final wanted = fillerBoardSize - realPlayers;
  if (date == null || wanted <= 0) return const [];

  final day = date.weekday - 1;
  final weekId = _dateId(DateTime(date.year, date.month, date.day - day));

  final fillers = <Map<String, dynamic>>[];
  for (var n = 0; n < wanted; n++) {
    final tier = n % _leagueIds.length;
    final index = n ~/ _leagueIds.length;
    final play = _play(weekId, tier, index, day);
    if (play == null) continue;
    if (now.isBefore(date.add(Duration(hours: play.hour)))) continue;
    fillers.add({
      ..._identity(weekId, tier, index),
      'leagueId': _leagueIds[tier],
      'score': play.score,
      'correct': play.correct,
      'totalAnswered': play.total,
      'streak': 1 + _roll('$weekId|$tier|$index|streak', 6),
    });
  }
  return fillers;
}

Map<String, dynamic> _identity(String weekId, int tier, int index) {
  // The week's deal of the names: each league takes its own ten, so no
  // handle shows up in two leagues, or twice on the daily board.
  final offset = _roll('$weekId|names', _names.length);
  final name = _names[(offset + tier * fillerBoardSize + index) % _names.length];
  final who = '$weekId|$tier|$index';
  return {
    'id': 'filler_${tier}_$index',
    'username': name,
    'avatarId': 'avatar_${1 + _roll('$who|avatar', 8)}',
    'level': 2 + tier * 3 + _roll('$who|level', 6),
  };
}

/// [real] rows, best first as the query gives them, with [fillers] slotted
/// in by [scoreField]. Level on points, the real player goes ahead.
List<BoardRow> withFillers(
  List<BoardRow> real,
  List<Map<String, dynamic>> fillers,
  String scoreField,
) {
  num score(Map<String, dynamic> data) =>
      data[scoreField] is num ? data[scoreField] as num : 0;

  final rows = <BoardRow>[
    ...real,
    for (final filler in fillers)
      (id: filler['id'] as String, data: filler, filler: true),
  ];
  // A stable sort, so real players keep the query's order among themselves
  // and stay ahead of a filler they are level with.
  final indexed = [for (var i = 0; i < rows.length; i++) (i, rows[i])];
  indexed.sort((a, b) {
    final byScore = score(b.$2.data).compareTo(score(a.$2.data));
    return byScore != 0 ? byScore : a.$1.compareTo(b.$1);
  });
  return [for (final entry in indexed) entry.$2];
}

/// How many of [fillers] are ahead of a real player with [score].
int fillersAhead(
  List<Map<String, dynamic>> fillers,
  String scoreField,
  num score,
) =>
    fillers.where((f) => (f[scoreField] as num) > score).length;
