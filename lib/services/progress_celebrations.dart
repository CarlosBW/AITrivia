/// What is worth stopping the player for, worked out from two readings of
/// their own progress: before and after. Pure, so it can be tested without
/// a user doc.
library;

/// Whether the player went up a level between two readings. A first
/// reading ([before] null) celebrates nothing: it is where they already
/// were.
bool gainedLevel(int? before, int after) => before != null && after > before;

/// Whether going from league [before] to league [after] is a promotion,
/// given the leagues' ids from lowest to highest. An unknown league, or a
/// first reading, is not one.
bool isLeaguePromotion(String? before, String? after, List<String> lowToHigh) {
  if (before == null || after == null) return false;
  final from = lowToHigh.indexOf(before);
  final to = lowToHigh.indexOf(after);
  return from >= 0 && to > from;
}

/// What to say about a place in the weekly league after a game.
class RankChange {
  const RankChange(this.rank, this.previous);

  /// The place now, 1 being first.
  final int rank;

  /// The place before, when it was a lower one in the same week; null for
  /// the first game of a week, which has no "before".
  final int? previous;
}

/// The climb to celebrate after a game, or null when there is none: the
/// place didn't improve, or isn't known.
///
/// [beforeWeekId] and [afterWeekId] say which week each reading is of. A
/// place from another week is not a "before": every week starts empty.
RankChange? rankClimb({
  required int? before,
  required String? beforeWeekId,
  required int? after,
  required String afterWeekId,
}) {
  if (after == null || after < 1) return null;
  final sameWeek = beforeWeekId == afterWeekId;
  if (before == null || !sameWeek) return RankChange(after, null);
  return after < before ? RankChange(after, before) : null;
}

/// The custom-topic milestone reached by passing [levelNumber] of a topic
/// with [levelCount] levels, worth sharing as more than one more level.
enum TopicMilestone { halfway, complete }

TopicMilestone? topicMilestone({
  required int levelNumber,
  required int levelCount,
}) {
  if (levelCount < 2 || levelNumber < 1) return null;
  if (levelNumber == levelCount) return TopicMilestone.complete;
  if (levelNumber * 2 == levelCount) return TopicMilestone.halfway;
  return null;
}
