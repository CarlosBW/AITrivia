import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../services/filler_rivals.dart';
import '../../services/league_goal.dart';
import '../../services/league_service.dart';
import '../../services/season_service.dart';
import '../../services/weekly_league_service.dart';
import '../../widgets/player_avatar_widget.dart';
import '../../widgets/tier_badge.dart';
import '../../widgets/add_friend_button.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../l10n/user_facing_error.dart';
import '../../l10n/league_names.dart';
import '../../theme/app_theme.dart';
import 'league_goal_banner.dart';
import 'season_rewards_screen.dart';
import '../../widgets/app_bar_title.dart';
import '../../widgets/load_error_view.dart';
import '../../widgets/profile_avatar_button.dart';

class WeeklyLeagueScreen extends StatefulWidget {
  const WeeklyLeagueScreen({super.key});

  @override
  State<WeeklyLeagueScreen> createState() => _WeeklyLeagueScreenState();
}

class _WeeklyLeagueScreenState extends State<WeeklyLeagueScreen>
    with SingleTickerProviderStateMixin {
  final _weeklyService = WeeklyLeagueService.instance;
  final _seasonService = SeasonService.instance;

  late final TabController _tabController;

  Timer? _timer;
  Duration _timeLeft = Duration.zero;
  bool _claiming = false;

  Future<DocumentSnapshot<Map<String, dynamic>>>? _userFuture;
  Future<bool>? _hasPendingRewardsFuture;
  Future<QuerySnapshot<Map<String, dynamic>>>? _leaderboardFuture;

  String? _leaderboardKey;

  /// See [WeeklyLeagueService.weekLeagueId].
  String? _weekLeagueId;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);

    _loadInitialData();
    _updateTimeLeft();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateTimeLeft();
    });
  }

  void _loadInitialData() {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    _userFuture =
        FirebaseFirestore.instance.collection('users').doc(uid).get();

    _hasPendingRewardsFuture =
        _seasonService.hasPendingSeasonRewards(uid: uid);

    _weeklyService
        .weekLeagueId(uid: uid, weekId: _weeklyService.currentWeekId())
        .then((id) {
      if (mounted && id != null) setState(() => _weekLeagueId = id);
    }).catchError((_) {});
  }

  void _updateTimeLeft() {
    if (!mounted) return;

    setState(() {
      _timeLeft = _weeklyService.timeUntilReset();
    });
  }

  Future<void> _claimRewards(String uid) async {
    if (_claiming) return;

    setState(() => _claiming = true);

    try {
      final result =
          await _seasonService.claimAllPendingRewards(uid: uid);

      if (!mounted) return;

      _hasPendingRewardsFuture =
          _seasonService.hasPendingSeasonRewards(uid: uid);

      final l10n = AppLocalizations.of(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.claimedCount == 0
                ? l10n.weeklyRewardsNoPending
                : l10n.weeklyLeagueClaimedRewards(result.claimedCount, result.totalCoins),
          ),
        ),
      );

      setState(() {});
    } catch (_) {
      // Used to fail without a word: the button just stopped spinning.
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).commonConnectionError),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _claiming = false);
      }
    }
  }

  Future<QuerySnapshot<Map<String, dynamic>>> _leaderboardFor({
    required String weekId,
    required LeagueInfo league,
  }) {
    final key = '$weekId|${league.id}';

    if (_leaderboardFuture == null || _leaderboardKey != key) {
      _leaderboardKey = key;

      _leaderboardFuture = _weeklyService
          .weeklyLeaderboardQuery(
            weekId: weekId,
            leagueId: league.id,
          )
          .get();
    }

    return _leaderboardFuture!;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _tabController.dispose();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    final days = duration.inDays;
    final hours = duration.inHours % 24;
    final minutes = duration.inMinutes % 60;

    return '${days}d ${hours}h ${minutes}m';
  }

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        actions: const [ProfileAvatarButton()],
        title: AppBarTitle(l10n.weeklyLeagueScreenTitle),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(
              icon: const Icon(Icons.leaderboard_outlined),
              text: l10n.dailyLeaderboardRankingTitle,
            ),
            Tab(
              icon: const Icon(Icons.card_giftcard_outlined),
              text: l10n.pvpSeasonTabRewards,
            ),
          ],
        ),
      ),
      body: FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        future: _userFuture,
        builder: (context, userSnap) {
          if (userSnap.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (userSnap.hasError) {
            return LoadErrorView(
              message: l10n.weeklyLeagueErrorLoading(userFacingError(AppLocalizations.of(context), userSnap.error!)),
              onRetry: () => setState(_loadInitialData),
            );
          }

          final userData = userSnap.data?.data() ?? {};

          final weekId = _weeklyService.currentWeekId();

          // As it stands this week, not as it was when they last played.
          final leagueScore = LeagueService.decayedLeagueScore(
            ((userData['leagueScore'] ?? 0) as num).toInt(),
            userData['leagueScoreWeekId']?.toString(),
            weekId,
          );

          final scoreLeague =
              LeagueService.instance.getLeagueFromScore(leagueScore);
          final league = LeagueService.leagues.firstWhere(
            (l) => l.id == _weekLeagueId,
            orElse: () => scoreLeague,
          );

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
                child: _LeagueHeader(
                  league: league,
                  leagueScore: leagueScore,
                  resetText: _formatDuration(_timeLeft),
                ),
              ),

              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // =====================================================
                    // RANKING TAB
                    // =====================================================

                    FutureBuilder<
                        QuerySnapshot<Map<String, dynamic>>>(
                      future: _leaderboardFor(
                        weekId: weekId,
                        league: league,
                      ),
                      builder: (context, snap) {
                        if (snap.hasError) {
                          return LoadErrorView(
                            message: l10n.weeklyLeagueErrorLoading(userFacingError(AppLocalizations.of(context), snap.error!)),
                            onRetry: () =>
                                setState(() => _leaderboardFuture = null),
                          );
                        }

                        if (snap.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        final real = snap.data?.docs ?? [];
                        // A league still filling up shows filler rivals
                        // among the real ones (see filler_rivals.dart).
                        final docs = withFillers(
                          [
                            for (final doc in real)
                              (id: doc.id, data: doc.data(), filler: false),
                          ],
                          weeklyFillers(
                            weekId: weekId,
                            leagueId: league.id,
                            now: DateTime.now(),
                            realPlayers: real.length,
                          ),
                          'weeklyScore',
                        );

                        if (docs.isEmpty) {
                          return Center(
                            child: Text(
                              l10n.weeklyLeagueNoScoresYet,
                              textAlign: TextAlign.center,
                            ),
                          );
                        }

                        return ListView(
                          padding: const EdgeInsets.fromLTRB(
                            16,
                            0,
                            16,
                            16,
                          ),
                          children: [
                            Text(
                              l10n.weeklyLeagueRankingTitle,
                              style: context.heading(22),
                            ),

                            const SizedBox(height: 14),

                            // The next step up, before the list it is
                            // read from.
                            if (leagueGoal(
                              [
                                for (final doc in docs)
                                  (
                                    uid: doc.id,
                                    name: (doc.data['username'] ??
                                            doc.data['displayName'] ??
                                            l10n.commonPlayerFallback)
                                        .toString(),
                                    score: ((doc.data['weeklyScore'] ?? 0)
                                            as num)
                                        .toInt(),
                                  ),
                              ],
                              uid,
                            )
                                case final goal?) ...[
                              LeagueGoalBanner(goal: goal),
                              const SizedBox(height: 14),
                            ],

                            ...List.generate(docs.length, (index) {
                              final doc = docs[index];
                              final data = doc.data;

                              final isMe = doc.id == uid;
                              final rank = index + 1;

                              final username = isMe
                                  ? (userData['username'] ??
                                          userData['displayName'] ??
                                          data['username'] ??
                                          data['displayName'] ??
                                          AppLocalizations.of(context).commonPlayerFallback)
                                      .toString()
                                  : (data['username'] ??
                                          data['displayName'] ??
                                          AppLocalizations.of(context).commonPlayerFallback)
                                      .toString();

                              final avatarId = isMe
                                  ? (userData['avatarId'] ??
                                          data['avatarId'] ??
                                          'avatar_1')
                                      .toString()
                                  : (data['avatarId'] ?? 'avatar_1')
                                      .toString();

                              final frameId = isMe
                                  ? (userData['equippedFrame'] ??
                                          data['equippedFrame'])
                                      ?.toString()
                                  : data['equippedFrame']?.toString();

                              final bestLeagueId = isMe
                                  ? (userData['bestLeagueId'] ??
                                          data['bestLeagueId'])
                                      ?.toString()
                                  : data['bestLeagueId']?.toString();

                              final weeklyScore =
                                  ((data['weeklyScore'] ?? 0)
                                          as num)
                                      .toInt();

                              final level =
                                  ((data['level'] ?? 1) as num)
                                      .toInt();

                              final streak =
                                  ((data['streak'] ?? 0) as num)
                                      .toInt();

                              return Padding(
                                padding:
                                    const EdgeInsets.only(bottom: 10),
                                child: _WeeklyLeagueTile(
                                  rank: rank,
                                  targetUid: doc.id,
                                  avatarId: avatarId,
                                  frameId: frameId,
                                  bestLeagueId: bestLeagueId,
                                  username: username,
                                  weeklyScore: weeklyScore,
                                  level: level,
                                  streak: streak,
                                  isMe: isMe,
                                  canBefriend: !doc.filler,
                                ),
                              );
                            }),
                          ],
                        );
                      },
                    ),

                    // =====================================================
                    // REWARDS TAB
                    // =====================================================

                    ListView(
                      padding: const EdgeInsets.fromLTRB(
                        16,
                        0,
                        16,
                        16,
                      ),
                      children: [
                        _RewardsCard(
                          league: league,
                        ),

                        const SizedBox(height: 12),

                        FutureBuilder<bool>(
                          future: _hasPendingRewardsFuture,
                          builder: (context, rewardsSnap) {
                            if (rewardsSnap.connectionState ==
                                ConnectionState.waiting) {
                              return const _PendingRewardsLoadingCard();
                            }

                            final hasPending =
                                rewardsSnap.data == true;

                            if (!hasPending) {
                              return _RewardsHistoryButton(
                                onPressed: () async {
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          const SeasonRewardsScreen(),
                                    ),
                                  );

                                  if (!context.mounted) return;

                                  setState(() {
                                    _hasPendingRewardsFuture =
                                        _seasonService
                                            .hasPendingSeasonRewards(
                                      uid: uid,
                                    );
                                  });
                                },
                              );
                            }

                            return _PendingRewardsCard(
                              claiming: _claiming,
                              onClaim: () => _claimRewards(uid),
                              onOpenRewards: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const SeasonRewardsScreen(),
                                  ),
                                );

                                if (!context.mounted) return;

                                setState(() {
                                  _hasPendingRewardsFuture =
                                      _seasonService
                                          .hasPendingSeasonRewards(
                                    uid: uid,
                                  );
                                });
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ============================================================
// COMPONENTS
// ============================================================

class _LeagueHeader extends StatelessWidget {
  final LeagueInfo league;
  final int leagueScore;
  final String resetText;

  const _LeagueHeader({
    required this.league,
    required this.leagueScore,
    required this.resetText,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = Color(league.colorValue);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(context.radii.lg),
        boxShadow: context.surfaces.shadowsOr(null),
        border: context.surfaces.borderOr(Border.all(
          color: color.withValues(alpha: 0.55),
        )),
      ),
      child: Column(
        children: [
          TierBadge(
            emoji: league.emoji,
            name: l10n.weeklyLeagueTierSuffix(l10n.leagueName(league.id)),
            colorValue: league.colorValue,
          ),
          const SizedBox(height: 8),
          Text(
            l10n.weeklyLeagueScoreLabel(leagueScore),
            style: const TextStyle(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.weeklyLeagueResetIn(resetText),
            style: const TextStyle(fontSize: 13),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.weeklyLeagueDecayNote,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _PendingRewardsLoadingCard extends StatelessWidget {
  const _PendingRewardsLoadingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(context.radii.md),
        border: context.surfaces.borderOr(null),
        boxShadow: context.surfaces.shadowsOr(null),
      ),
      child: Row(
        children: [
          const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
            ),
          ),
          const SizedBox(width: 12),
          Text(AppLocalizations.of(context).weeklyRewardsChecking),
        ],
      ),
    );
  }
}


class _RewardsHistoryButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _RewardsHistoryButton({
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.workspace_premium_outlined),
        label: Text(AppLocalizations.of(context).weeklyLeagueRewardHistoryButton),
      ),
    );
  }
}

class _PendingRewardsCard extends StatelessWidget {
  final bool claiming;
  final VoidCallback onClaim;
  final VoidCallback onOpenRewards;

  const _PendingRewardsCard({
    required this.claiming,
    required this.onClaim,
    required this.onOpenRewards,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.appColors.rewardBg,
        borderRadius: BorderRadius.circular(context.radii.md),
        boxShadow: context.surfaces.shadowsOr(null),
        border: context.surfaces.borderOr(Border.all(color: context.appColors.reward)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.card_giftcard_outlined,
            color: context.appColors.reward,
            size: 36,
          ),
          const SizedBox(height: 8),
          Text(
            l10n.weeklyLeaguePendingSeasonRewards,
            style: context.heading(18),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.weeklyLeagueOpenToSeeDetails,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: claiming
                      ? null
                      : onOpenRewards,
                  icon: const Icon(Icons.visibility_outlined),
                  label: Text(l10n.weeklyLeagueViewDetails),
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: FilledButton.icon(
                  onPressed:
                      claiming ? null : onClaim,
                  icon: claiming
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child:
                              CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.redeem),
                  label: Text(
                    claiming
                        ? l10n.pvpSeasonClaiming
                        : l10n.weeklyLeagueClaim,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RewardsCard extends StatelessWidget {
  final LeagueInfo league;

  const _RewardsCard({
    required this.league,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = Color(league.colorValue);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(context.radii.md),
        border: context.surfaces.borderOr(null),
        boxShadow: context.surfaces.shadowsOr(null),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.card_giftcard_outlined),
              const SizedBox(width: 8),
              Text(
                l10n.weeklyLeagueWeeklyRewardsTitle,
                style: context.heading(18),
              ),
            ],
          ),

          const SizedBox(height: 14),

          _RewardRow(
            medal: '🥇',
            text: l10n.weeklyLeagueTop1Reward(league.top1Reward),
            color: color,
          ),

          const SizedBox(height: 8),

          _RewardRow(
            medal: '🥈',
            text: l10n.weeklyLeagueTop3Reward(league.top3Reward),
            color: color,
          ),

          const SizedBox(height: 8),

          _RewardRow(
            medal: '🥉',
            text: l10n.weeklyLeagueTop10Reward(league.top10Reward),
            color: color,
          ),

          const SizedBox(height: 12),

          Text(
            l10n.weeklyLeagueResetHint,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _RewardRow extends StatelessWidget {
  final String medal;
  final String text;
  final Color color;

  const _RewardRow({
    required this.medal,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          medal,
          style: const TextStyle(fontSize: 22),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontWeight:
                  FontWeight.w600,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class _WeeklyLeagueTile extends StatelessWidget {
  final int rank;
  final String targetUid;
  final String avatarId;
  final String? frameId;
  final String? bestLeagueId;
  final String username;
  final int weeklyScore;
  final int level;
  final int streak;
  final bool isMe;

  /// False for a filler rival: there is nobody to send a request to.
  final bool canBefriend;

  const _WeeklyLeagueTile({
    required this.rank,
    required this.targetUid,
    required this.avatarId,
    this.frameId,
    this.bestLeagueId,
    required this.username,
    required this.weeklyScore,
    required this.level,
    required this.streak,
    required this.isMe,
    this.canBefriend = true,
  });

  Color _rankColor() {
    if (rank == 1) return Colors.amber;
    if (rank == 2) return Colors.blueGrey;
    if (rank == 3) return Colors.brown;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final rankColor = _rankColor();

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isMe
            ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.14)
            : Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(context.radii.md),
        boxShadow: context.surfaces.shadowsOr(null),
        border: context.surfaces.borderOr(Border.all(
          color: isMe
              ? Theme.of(context).colorScheme.primary
              : Colors.transparent,
          width: isMe ? 2 : 1,
        )),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor:
                rankColor.withValues(alpha: 0.18),
            child: Text(
              '#$rank',
              style: TextStyle(
                color: rankColor,
                fontWeight:
                    FontWeight.bold,
                fontSize:
                    rank <= 9 ? 13 : 11,
              ),
            ),
          ),

          const SizedBox(width: 10),

          PlayerAvatarWidget(
            avatarId: avatarId,
            frameId: frameId,
            bestLeagueId: bestLeagueId,
            radius: 20,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  isMe ? l10n.dailyLeaderboardNameWithYou(username) : username,
                  overflow:
                      TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  l10n.weeklyLeagueLevelStreak(level, streak),
                  style:
                      const TextStyle(fontSize: 13),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          Column(
            crossAxisAlignment:
                CrossAxisAlignment.end,
            children: [
              Text(
                l10n.weeklyLeagueWeeklyLabel,
                style: const TextStyle(fontSize: 12),
              ),
              Text(
                '$weeklyScore',
                style: context.heading(20),
              ),
            ],
          ),
          if (!isMe && canBefriend) AddFriendButton(targetUid: targetUid),
        ],
      ),
    );
  }
}
