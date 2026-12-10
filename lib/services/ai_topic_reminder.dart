/// A custom topic with levels still to play, for the "your topic is
/// waiting" reminder.
typedef WaitingTopic = ({String title, int levelsLeft});

/// The topic to remind the player of: the newest of [topics] (given newest
/// first) that is ready and has levels left, or null when there is none.
///
/// [passedByTopic] is how many levels of each the player has passed, by
/// topic id; a topic missing from it hasn't been started.
WaitingTopic? waitingTopic(
  List<Map<String, dynamic>> topics,
  Map<String, int> passedByTopic,
) {
  for (final topic in topics) {
    if (topic['status'] != 'ready') continue;

    final title = (topic['title'] ?? '').toString().trim();
    final id = (topic['topicId'] ?? '').toString();
    final levels = topic['targetLevels'] ?? topic['levelsCount'];
    if (title.isEmpty || id.isEmpty || levels is! num) continue;

    final left = levels.toInt() - (passedByTopic[id] ?? 0);
    if (left > 0) return (title: title, levelsLeft: left);
  }
  return null;
}
