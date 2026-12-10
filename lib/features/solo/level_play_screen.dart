import 'dart:async';
import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../services/ad_rewards.dart';
import '../../services/answer_streak.dart';
import '../../services/life_check_retry.dart';
import 'level_result_hero.dart';
import '../../services/life_service.dart';
import '../../services/player_level_service.dart';
import '../../services/sfx_service.dart';
import '../../services/economy_service.dart';
import '../../services/function_warmer.dart';
import '../../services/ai_topic_service.dart';
import '../../services/answer_reveal.dart';
import '../../services/progress_celebrations.dart';
import '../../services/answer_service.dart';
import '../../services/question_report_service.dart';
import '../../services/solo_progress_service.dart';
import '../../services/level_session_retry.dart';
import '../review/question_review_screen.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../l10n/localized_content.dart';
import '../../l10n/user_facing_error.dart';
import '../../theme/app_theme.dart';
import '../../widgets/question_answer_card.dart';
import '../../widgets/answer_streak_badge.dart';
import '../../widgets/app_bar_title.dart';
import '../../widgets/load_error_view.dart';
import '../../widgets/category_illustration.dart';
import '../../widgets/circular_timer.dart';
import '../../widgets/count_pill.dart';
import '../../widgets/coins_earned_celebration.dart';
import '../../widgets/segmented_progress.dart';
import '../../widgets/share_result_button.dart';
import '../../widgets/watch_ad_button.dart';
import '../../l10n/lives_format.dart';

/// What the result screen's primary button does.
enum SoloResultAction { next, retry, back }

/// Decides the result screen's primary action so it agrees with the level
/// select screen and with `ensureSoloLevelSession`, which only opens level
/// N+1 once N is in `passedLevels` (>= 40%). Offering the next level after a
/// failed run sent the player into a "level locked" error with a retry that
/// could never succeed.
SoloResultAction soloResultAction({
  required int correct,
  required int total,
  required bool alreadyPassed,
  required int levelNumber,
  required int? levelCount,
}) {
  final passed = total > 0 && correct / total >= 0.4;
  if (!passed && !alreadyPassed) return SoloResultAction.retry;

  final hasNext = levelCount != null && levelNumber + 1 <= levelCount;
  return hasNext ? SoloResultAction.next : SoloResultAction.back;
}

class LevelPlayScreen extends StatefulWidget {
  final String categoryId;

  /// The category's display name for the title; without it the title fell
  /// back to the raw id ("cine - Nivel 3").
  final String? categoryName;
  final int levelNumber;
  final bool isAiTopic;
  final String? aiTopicId;

  const LevelPlayScreen({
    super.key,
    required this.categoryId,
    this.categoryName,
    required this.levelNumber,
    this.isAiTopic = false,
    this.aiTopicId,
  });

  @override
  State<LevelPlayScreen> createState() => _LevelPlayScreenState();
}

class _LevelPlayScreenState extends State<LevelPlayScreen>
    with WidgetsBindingObserver {
  int _index = 0;
  int _correct = 0;
  final List<Map<String, dynamic>> _answers = [];

  bool _locked = false;
  int? _selected;

  bool _resumeApplied = false;
  bool _resuming = true;

  /// The current question's right option, in its shuffled order, once the
  /// server has judged the answer; -1 until then. Questions reach the app
  /// without their answers.
  int _revealedAnswerIndex = -1;

  /// Waiting for the server's verdict on the current question. The clock
  /// stands still meanwhile, so the round trip costs the player nothing.
  bool _awaitingVerdict = false;

  /// Each judged question's right option, in stored order, for the review.
  final Map<int, int> _correctIndexByQuestion = {};

  /// The whole key, which the server sends back once the level is saved.
  List<int>? _answerKey;

  /// True when the player already passed this level, so entering is free.
  bool _entryFree = false;
  bool _saved = false;
  bool _saving = false;
  String? _saveError;

  bool _creatingSession = false;
  String? _sessionError;

  /// Whether the app left the foreground while the session was being
  /// created, and how often that has been retried on its own — see
  /// [shouldRetryLevelSession].
  bool _backgroundedWhileCreating = false;
  int _sessionRetries = 0;

  bool _bufferKicked = false;

  /// Around the result card, so "share result" can take its picture.
  final GlobalKey _resultCardKey = GlobalKey();

  int _earnedXp = 0;

  /// The part of [_earnedXp] paid for the longest run of right answers,
  /// and how long that run was; zero when the server paid none.
  int _streakBonusXp = 0;
  int _longestStreak = 0;
  int _earnedCoins = 0;
  bool _rewardGrantedForLevel = false;
  int _userTotalXp = 0;

  int? _levelCount;

  final Map<int, Map<String, dynamic>> _shuffledCache = {};

  int _secondsLeft = 0;
  Timer? _timer;
  int _timerForIndex = -1;

  bool _timedOut = false;
  int? _timeoutAnswerIndex;
  bool _autoNextScheduled = false;
  String? _statusMsg;

  bool _answerSubmitting = false;

  bool _lifeChecked = false;
  bool _lifeLoading = false;
  String? _lifeGateError;

  /// The life check itself failed (no answer from the server), as opposed
  /// to [_lifeGateError], which means there really aren't enough lives.
  String? _lifeCheckError;

  bool _endedByNoLives = false;

  /// Set once the player reaches the end of the level, so the results
  /// screen stops depending on the session document.
  ///
  /// `submitSoloLevelResult` deletes that document, and the widgets below
  /// read it to decide what to render — so after finishing, any rebuild
  /// saw "no session", flashed the "generating questions" placeholder and
  /// called `ensureSoloLevelSession` all over again. That second session
  /// also marked another slate of questions as already seen, quietly
  /// burning content the player never played.
  bool _levelFinished = false;
  int _finishedTotal = 0;

  /// The finished level's questions, kept for the end-of-level review: an
  /// AI level's session is deleted once the result is saved.
  List<dynamic> _finishedQuestions = const [];

  int _lifeUnits = LifeService.defaultMaxLifeUnits;
  int _maxLifeUnits = LifeService.defaultMaxLifeUnits;
  int _lifeRegenSeconds = LifeService.defaultRegenSeconds;
  int? _secondsToNextHalfLife;
  Timestamp? _lastLifeTickAt;
  Timer? _lifeUiTimer;

  bool _isNavigating = false;
  bool _buyingLife = false;

  // Held rather than rebuilt in `build()`: the per-question countdown calls
  // setState once a second, and each of those used to re-subscribe the
  // session document. The ref is the same for the whole screen (it's keyed
  // by the level being played), so the first one wins.
  Stream<DocumentSnapshot<Map<String, dynamic>>>? _session;

  Stream<DocumentSnapshot<Map<String, dynamic>>> _sessionStream(
    DocumentReference<Map<String, dynamic>> ref,
  ) {
    return _session ??= ref.snapshots();
  }

  // Memoized for the same reason as the stream above: a `FutureBuilder`
  // whose `future:` is built inside `build()` gets a brand-new Future on
  // every rebuild, drops back to `hasData == false`, and repaints a
  // spinner over whatever was on screen — while re-reading the document.
  // This screen rebuilds constantly (life ticker every second, every
  // answer), so that was a billed read per rebuild and a spinner flashing
  // over the results screen.
  Future<DocumentSnapshot<Map<String, dynamic>>>? _category;
  Future<DocumentSnapshot<Map<String, dynamic>>>? _sessionExists;

  /// The category/topic doc. Fixed for this screen's lifetime.
  Future<DocumentSnapshot<Map<String, dynamic>>> _categoryDoc(
    DocumentReference<Map<String, dynamic>> ref,
  ) {
    return _category ??= ref.get();
  }

  /// Whether the session doc exists yet.
  ///
  /// Unlike the category doc this one really does change: the session is
  /// created server-side by `_ensureSession` while this screen is open, so
  /// the answer has to be re-read once that lands. Callers invalidate it
  /// through [_recheckSession] rather than by rebuilding, which is what
  /// makes the difference between "re-read because something happened" and
  /// "re-read because the widget repainted".
  Future<DocumentSnapshot<Map<String, dynamic>>> _sessionDoc(
    DocumentReference<Map<String, dynamic>> ref,
  ) {
    return _sessionExists ??= ref.get();
  }

  /// Forgets the cached session lookup so the next build re-reads it.
  void _recheckSession() {
    _sessionExists = null;
  }

  static const int _defaultTimePerQ = 15;
  static const int _buyLifeCost = EconomyService.buyFullLifeCost;
  static const Duration _revealDelay = Duration(seconds: 1);
  static const Duration _switchDuration = Duration(milliseconds: 250);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    FunctionWarmer.instance.warm(const [
      'answerSoloQuestion',
      'submitSoloLevelResult',
    ]);
    _lifeUiTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _refreshLivesUi();
    });
    _startLoadingTogether();
  }

  /// Starts the three things the level needs before its first question —
  /// the category, the life check and the session lookup — at once.
  ///
  /// `build` asks for each only when the one before has answered, so they
  /// ran one after another: three round trips in a row before the session
  /// was even requested. They don't depend on each other. Each is memoized
  /// or guarded, so `build` finds them under way (or done) and starts
  /// nothing twice.
  void _startLoadingTogether() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final db = FirebaseFirestore.instance;
    final userRef = db.collection('users').doc(uid);

    _categoryDoc(
      widget.isAiTopic
          ? userRef.collection('ai_topics').doc(widget.aiTopicId)
          : db.collection('fixed_categories').doc(widget.categoryId),
    ).ignore();
    _sessionDoc(
      userRef
          .collection(widget.isAiTopic ? 'sessions_ai' : 'sessions_fixed')
          .doc(
            widget.isAiTopic
                ? '${widget.aiTopicId}_${widget.levelNumber}'
                : '${widget.categoryId}_${widget.levelNumber}',
          ),
    ).ignore();

    // After the first frame: the check reads the localizations.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _checkAndConsumeLife(uid);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _lifeUiTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_creatingSession &&
        (state == AppLifecycleState.paused ||
            state == AppLifecycleState.hidden)) {
      _backgroundedWhileCreating = true;
    }
  }

  Future<void> _safeNavigate(Future<void> Function() action) async {
    if (_isNavigating) return;

    setState(() => _isNavigating = true);

    try {
      await action();
    } finally {
      if (mounted) {
        setState(() => _isNavigating = false);
      }
    }
  }

  void _refreshLivesUi() {
    if (!mounted) return;

    final localState = LifeService.instance.calculateLocalLifeState({
      'lifeUnits': _lifeUnits,
      'maxLifeUnits': _maxLifeUnits,
      'lifeRegenSeconds': _lifeRegenSeconds,
      'lastLifeTickAt': _lastLifeTickAt,
    });

    setState(() {
      _lifeUnits = (localState['lifeUnits'] ?? _lifeUnits) as int;
      _maxLifeUnits = (localState['maxLifeUnits'] ?? _maxLifeUnits) as int;
      _lifeRegenSeconds =
          (localState['lifeRegenSeconds'] ?? _lifeRegenSeconds) as int;
      _secondsToNextHalfLife = localState['secondsToNextHalfLife'] as int?;
      _lastLifeTickAt = localState['lastLifeTickAt'] as Timestamp?;
    });
  }

  /// Repaints the life bar. Pass [knownState] when a call that just spent
  /// life already returned the server's post-action state — re-fetching it
  /// would be a second callable and a second Firestore transaction for an
  /// answer already in hand.
  Future<void> _syncLivesUiFromFirestore({
    Map<String, dynamic>? knownState,
  }) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final state = knownState ?? await LifeService.instance.refreshLives(uid);

    if (!mounted) return;

    setState(() {
      _lifeUnits = (state['lifeUnits'] ?? _lifeUnits) as int;
      _maxLifeUnits = (state['maxLifeUnits'] ?? _maxLifeUnits) as int;
      _lifeRegenSeconds =
          (state['lifeRegenSeconds'] ?? _lifeRegenSeconds) as int;
      _secondsToNextHalfLife = state['secondsToNextHalfLife'] as int?;
      _lastLifeTickAt = state['lastLifeTickAt'] as Timestamp?;
    });
  }

  /// As [_syncLivesUiFromFirestore], but also ends the level when a miss
  /// leaves the bar at zero — see [runEndsOutOfLives]. [knownState] serves
  /// the same purpose here.
  Future<void> _refreshLivesAndStopIfEmpty({
    Map<String, dynamic>? knownState,
    required bool answeredCorrectly,
  }) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final state = knownState ?? await LifeService.instance.refreshLives(uid);

    if (!mounted) return;

    final lifeUnits = (state['lifeUnits'] ?? 0) as int;

    setState(() {
      _lifeUnits = lifeUnits;
      _maxLifeUnits = (state['maxLifeUnits'] ?? _maxLifeUnits) as int;
      _lifeRegenSeconds =
          (state['lifeRegenSeconds'] ?? _lifeRegenSeconds) as int;
      _secondsToNextHalfLife = state['secondsToNextHalfLife'] as int?;
      _lastLifeTickAt = state['lastLifeTickAt'] as Timestamp?;

      if (runEndsOutOfLives(
        lifeUnits: lifeUnits,
        answeredCorrectly: answeredCorrectly,
      )) {
        _endedByNoLives = true;
        _locked = true;
        _answerSubmitting = false;
        _timer?.cancel();
      }
    });
  }

  Future<void> _buyLifeAndRetryEntry(String uid) async {
    if (_buyingLife) return;

    setState(() => _buyingLife = true);

    try {
      // Kept to say why it failed: every failure used to read as "not
      // enough coins", a dropped connection included.
      Object? failure;
      try {
        await LifeService.instance.buyLife();
      } catch (e) {
        failure = e;
      }
      final success = failure == null;

      await _syncLivesUiFromFirestore();

      if (!mounted) return;

      final l10n = AppLocalizations.of(context);

      if (!success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              userFacingError(
                l10n,
                failure,
                fallback: l10n.coinShopPurchaseFailed,
              ),
            ),
          ),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.soloLifeRecovered),
        ),
      );

      _retryEntryWithLives();
    } finally {
      if (mounted) {
        setState(() => _buyingLife = false);
      }
    }
  }

  /// Lives are back before the level opened: check the entry again.
  void _retryEntryWithLives() {
    setState(() {
      _lifeChecked = false;
      _lifeGateError = null;
      _endedByNoLives = false;
    });
  }

  /// Lives are back in the middle of a level. The answer that emptied the
  /// bar was judged and banked, so play goes on from the next question; a
  /// question that was never answered is played again.
  void _resumeMidLevelWithLives() {
    final answeredCurrent = _answers.any((a) => a['questionIndex'] == _index);
    setState(() {
      _endedByNoLives = false;
      if (answeredCurrent) _index++;
      _timerForIndex = -1;
      _timer = null;
      _resetPerQuestion();
    });
  }

  /// An ad was watched for lives. They come from the server once AdMob
  /// reports it, a few seconds later, so this waits for them to show up
  /// and then carries on exactly as a life bought with coins does. If they
  /// take longer the card stays, and the player's lives catch up on their
  /// own.
  Future<void> _resumeWhenAdLivesArrive({required bool midLevel}) async {
    if (_buyingLife) return;
    final before = _lifeUnits;

    setState(() => _buyingLife = true);
    try {
      for (var attempt = 0; attempt < adLivesPollAttempts; attempt++) {
        await Future<void>.delayed(adLivesPollInterval);
        if (!mounted) return;
        try {
          await _syncLivesUiFromFirestore();
        } catch (_) {
          // A failed check is only a missed look; the next one may land.
        }
        if (!mounted) return;
        if (_lifeUnits > before) {
          // Shown before the level goes on, so it never covers a question
          // whose clock is running.
          SfxService.instance.playReward();
          await showLivesEarned(context, _lifeUnits - before);
          if (!mounted) return;
          midLevel ? _resumeMidLevelWithLives() : _retryEntryWithLives();
          return;
        }
      }
    } finally {
      if (mounted) setState(() => _buyingLife = false);
    }
  }

  Future<void> _buyLifeMidLevel(String uid) async {
    if (_buyingLife) return;

    setState(() => _buyingLife = true);

    try {
      // Kept to say why it failed: every failure used to read as "not
      // enough coins", a dropped connection included.
      Object? failure;
      try {
        await LifeService.instance.buyLife();
      } catch (e) {
        failure = e;
      }
      final success = failure == null;

      await _syncLivesUiFromFirestore();

      if (!mounted) return;

      final l10n = AppLocalizations.of(context);

      if (!success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              userFacingError(
                l10n,
                failure,
                fallback: l10n.coinShopPurchaseFailed,
              ),
            ),
          ),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.soloLifeRecovered),
        ),
      );

      _resumeMidLevelWithLives();
    } finally {
      if (mounted) {
        setState(() => _buyingLife = false);
      }
    }
  }

  String _formatSeconds(int? totalSeconds) {
    if (totalSeconds == null) return '--:--';
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void _resetPerQuestion() {
    _locked = false;
    _selected = null;
    _revealedAnswerIndex = -1;
    _awaitingVerdict = false;
    _timedOut = false;
    _timeoutAnswerIndex = null;
    _autoNextScheduled = false;
    _statusMsg = null;
    _answerSubmitting = false;
  }

  void _startTimerForQuestion(int seconds, int questionIndex) {
    _timer?.cancel();

    _timerForIndex = questionIndex;
    _secondsLeft = seconds;
    _resetPerQuestion();

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_locked || _endedByNoLives) {
        t.cancel();
        return;
      }
      // Paused while the server judges an answer.
      if (_awaitingVerdict) return;

      final next = _secondsLeft - 1;
      if (next > 0) {
        setState(() => _secondsLeft = next);
        return;
      }

      t.cancel();
      setState(() => _secondsLeft = 0);
      SfxService.instance.playTimeout();
      // Letting the clock run out commits to the question like a wrong
      // tap: the server banks it as -1, charges for it, and reveals the
      // right option.
      unawaited(_judgeAnswer(questionIndex: questionIndex, selectedIndex: -1));
    });
  }

  /// Where a stored-order option sits among this question's shuffled ones.
  int _shuffledIndexOf(int questionIndex, int originalIndex) {
    final order =
        (_shuffledCache[questionIndex]?['originalIndexByShuffled'] as List?)
            ?.cast<int>();
    if (order == null) return originalIndex;
    return order.indexOf(originalIndex);
  }

  /// Sends one answer (stored order; -1 when the clock ran out) to the
  /// server, which judges it, banks it — the first answer is final — and
  /// charges the entry and any wrong-answer life in the same step.
  Future<void> _judgeAnswer({
    required int questionIndex,
    required int selectedIndex,
  }) async {
    final timedOut = selectedIndex < 0;

    setState(() {
      _awaitingVerdict = true;
      _answerSubmitting = true;
      _statusMsg = null;
    });

    try {
      final verdict = await AnswerService.instance.answerSolo(
        isAiTopic: widget.isAiTopic,
        categoryId: widget.categoryId,
        aiTopicId: widget.aiTopicId,
        levelNumber: widget.levelNumber,
        questionIndex: questionIndex,
        selectedIndex: selectedIndex,
      );
      if (!mounted || _index != questionIndex) return;

      _timer?.cancel();
      _correctIndexByQuestion[questionIndex] = verdict.correctIndex;
      _answers.removeWhere((a) => a['questionIndex'] == questionIndex);
      _answers.add({
        'questionIndex': questionIndex,
        'selectedIndex': selectedIndex,
      });

      final revealed = _shuffledIndexOf(questionIndex, verdict.correctIndex);
      setState(() {
        _awaitingVerdict = false;
        _locked = true;
        _revealedAnswerIndex = revealed;
        if (timedOut) {
          _timedOut = true;
          _timeoutAnswerIndex = revealed;
        }
        if (verdict.correct) _correct++;
      });

      if (verdict.correct) {
        SfxService.instance.playCorrect();
      } else if (!timedOut) {
        SfxService.instance.playWrong();
      }

      // The run this answer leaves the player on. A step that pays is
      // felt as well as seen.
      final streak = verdict.correct
          ? currentAnswerStreak(
              _questionResults(questionIndex + 1),
            )
          : 0;
      final streakMilestone = AnswerStreak.isMilestone(streak);
      if (streakMilestone) {
        HapticFeedback.heavyImpact();
        SfxService.instance.playReward();
      } else if (streak >= AnswerStreak.shownFrom) {
        HapticFeedback.lightImpact();
      }

      if (verdict.lifeState != null) {
        await _refreshLivesAndStopIfEmpty(
          knownState: verdict.lifeState,
          answeredCorrectly: verdict.correct,
        );
      }
      if (!mounted) return;

      final l10n = AppLocalizations.of(context);
      setState(() {
        _statusMsg = timedOut
            ? (_endedByNoLives
                ? l10n.levelPlayTimeUpNoLives
                : verdict.lifeLost
                    ? l10n.levelPlayTimeUpLostHalfLife
                    : l10n.levelPlayTimeUpNoLifeLoss)
            : verdict.correct
                ? (streakMilestone
                    ? l10n.answerStreakMilestone(streak)
                    : null)
                : (_endedByNoLives
                    ? l10n.levelPlayWrongNoLives
                    : verdict.lifeLost
                        ? l10n.levelPlayWrongLostHalfLife
                        : l10n.levelPlayWrongNoLifeLoss);
      });

      if (_endedByNoLives) return;
      _scheduleNextQuestion(questionIndex, correct: verdict.correct);
    } on NoLivesException {
      if (!mounted) return;
      _timer?.cancel();
      setState(() {
        _awaitingVerdict = false;
        _answerSubmitting = false;
        _endedByNoLives = true;
        _locked = true;
      });
      await _syncLivesUiFromFirestore();
    } catch (e) {
      if (!mounted || _index != questionIndex) return;
      final l10n = AppLocalizations.of(context);
      if (timedOut) {
        // Couldn't reach the server: the question counts as unanswered,
        // and the level moves on rather than stalling on it.
        setState(() {
          _awaitingVerdict = false;
          _locked = true;
          _timedOut = true;
          _statusMsg = l10n.levelPlayTimeUp;
        });
        _scheduleNextQuestion(questionIndex);
      } else {
        // The tap can be tried again; a retried answer the server did get
        // comes back with the same verdict.
        setState(() {
          _awaitingVerdict = false;
          _answerSubmitting = false;
          _selected = null;
          _statusMsg = userFacingError(l10n, e);
        });
      }
    }
  }

  /// [correct] false holds a wrong answer (or a timeout) a little longer,
  /// so the right option can be read. Left true when there was no verdict
  /// and so nothing to read.
  void _scheduleNextQuestion(int questionIndex, {bool correct = true}) {
    if (_autoNextScheduled) return;
    _autoNextScheduled = true;
    final pause = answerRevealPause(correct: correct, base: _revealDelay);
    Future.delayed(pause, () {
      if (!mounted) return;
      if (_index == questionIndex) _goNextQuestion();
    });
  }

  /// Puts the player back on the question after the deepest one already
  /// banked, instead of restarting the level from the first question.
  void _applyBankedAnswers(
    Map<String, dynamic> banked,
    Map<String, dynamic> results,
    List<dynamic> questions,
  ) {
    var correct = 0;
    var nextIndex = 0;
    final restored = <Map<String, dynamic>>[];

    banked.forEach((key, value) {
      final index = int.tryParse(key);
      if (index == null || index < 0 || index >= questions.length) return;
      if (value is! num) return;

      final selected = value.toInt();
      // The server's verdict, stored with each banked answer.
      final verdict = results[key];
      if (verdict is Map) {
        if (verdict['correct'] == true) correct++;
        final correctIndex = verdict['correctIndex'];
        if (correctIndex is num) {
          _correctIndexByQuestion[index] = correctIndex.toInt();
        }
      }
      if (index + 1 > nextIndex) nextIndex = index + 1;

      restored.add({'questionIndex': index, 'selectedIndex': selected});
    });

    if (!mounted) return;

    setState(() {
      _answers
        ..clear()
        ..addAll(restored);
      _correct = correct;
      _index = nextIndex;
      _timerForIndex = -1;
      _timer = null;
      _resetPerQuestion();
      _resuming = false;
    });
  }

  void _goNextQuestion() {
    if (!mounted || _endedByNoLives) return;
    setState(() {
      _index++;
      _timerForIndex = -1;
      _timer = null;
      _resetPerQuestion();
    });
  }

  Future<void> _onTapAnswer({required int tappedIndex}) async {
    if (_endedByNoLives) return;
    if (_answerSubmitting) return;
    if (_locked) return;
    if (_secondsLeft <= 0) return;

    setState(() => _selected = tappedIndex);

    // The server only knows the stored (pre-shuffle) order of the options.
    final originalIndexByShuffled =
        (_shuffledCache[_index]?['originalIndexByShuffled'] as List?)
            ?.cast<int>();
    final originalSelectedIndex = (originalIndexByShuffled != null &&
            tappedIndex < originalIndexByShuffled.length)
        ? originalIndexByShuffled[tappedIndex]
        : tappedIndex;

    await _judgeAnswer(
      questionIndex: _index,
      selectedIndex: originalSelectedIndex,
    );
  }

  /// Checks the player can afford this level without spending anything yet.
  ///
  /// The cost used to be taken here, on open, which meant opening a level and
  /// backing out paid a life for nothing — and that got worse once leaving
  /// stopped rewinding progress. Now the charge happens on the first answer
  /// (see [_chargeLevelEntryIfNeeded]); this only gates and records whether
  /// the level is a free replay.
  Future<void> _checkAndConsumeLife(String uid) async {
    if (_lifeChecked || _lifeLoading) return;

    final l10n = AppLocalizations.of(context);

    setState(() {
      _lifeLoading = true;
      _lifeGateError = null;
      _lifeCheckError = null;
    });

    try {
      // A dropped connection or a cold start gets one quiet second try.
      final entry = await withConnectionRetry(() async {
        return LifeService.instance.tryConsumeLevelEntry(
          uid,
          isAiTopic: widget.isAiTopic,
          categoryId: widget.categoryId,
          aiTopicId: widget.aiTopicId,
          levelNumber: widget.levelNumber,
        );
      });

      await _syncLivesUiFromFirestore(knownState: entry.state);

      _entryFree = entry.replayFree;

      if (!entry.applied) {
        _lifeGateError = l10n.levelPlayNeedFullLife;
      }

      _lifeChecked = true;
    } catch (e) {
      // Not "no lives": the check never got an answer, so say that, with a
      // way to try again.
      _lifeCheckError = userFacingError(l10n, e);
      _lifeChecked = true;
    } finally {
      if (mounted) {
        setState(() {
          _lifeLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final db = FirebaseFirestore.instance;
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final l10n = AppLocalizations.of(context);

    final categoryRef = widget.isAiTopic
        ? db
            .collection('users')
            .doc(uid)
            .collection('ai_topics')
            .doc(widget.aiTopicId)
        : db.collection('fixed_categories').doc(widget.categoryId);

    final sessionId = widget.isAiTopic
        ? '${widget.aiTopicId}_${widget.levelNumber}'
        : '${widget.categoryId}_${widget.levelNumber}';
    final sessionRef = db
        .collection('users')
        .doc(uid)
        .collection(
          widget.isAiTopic ? 'sessions_ai' : 'sessions_fixed',
        )
        .doc(sessionId);

    return Scaffold(
      appBar: AppBar(
        leading: const CloseButton(),
        // A custom topic's title is just the level: "Tema personalizado -
        // Nivel 3" didn't fit, and the topic's own name is right below.
        title: AppBarTitle(
          widget.isAiTopic
              ? l10n.levelSelectLevelNumber(widget.levelNumber)
              : l10n.levelPlayAppBarTitle(
                  widget.categoryName ?? widget.categoryId,
                  widget.levelNumber,
                ),
        ),
        actions: [_buildLivesChip(), const SizedBox(width: 12)],
      ),
      body: Stack(
        children: [
          FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
            future: _categoryDoc(categoryRef),
            builder: (context, catSnap) {
              if (catSnap.hasError) {
                return LoadErrorView(
                  message: userFacingError(l10n, catSnap.error!),
                  onRetry: () => setState(() => _category = null),
                );
              }
              if (!catSnap.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final catData = catSnap.data!.data();
              _levelCount ??= widget.isAiTopic
                  ? ((catData?['targetLevels'] ??
                          catData?['levelsCount'] ??
                          EconomyService.aiLevelsPerTopic) as num)
                      .toInt()
                  : ((catData?['levelCount'] ?? 0) as num).toInt();

              // Before anything that touches the session: it's deleted on
              // submit, and the results are already fully in local state.
              if (_levelFinished) {
                return _buildEnd(context, _finishedTotal);
              }

              if (!_lifeChecked && !_lifeLoading) {
                Future.microtask(() => _checkAndConsumeLife(uid));
              }

              if (_lifeLoading || !_lifeChecked) {
                return const Center(child: CircularProgressIndicator());
              }

              if (_lifeCheckError != null) {
                return LoadErrorView(
                  message: _lifeCheckError!,
                  onRetry: () => setState(() {
                    _lifeCheckError = null;
                    _lifeChecked = false;
                  }),
                );
              }

              if (_lifeGateError != null) {
                return _buildNoLivesGate(context, uid);
              }

              return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                future: _sessionDoc(sessionRef),
                builder: (context, sesGetSnap) {
                  if (sesGetSnap.hasError) {
                    return LoadErrorView(
                      message: userFacingError(l10n, sesGetSnap.error!),
                      onRetry: () => setState(_recheckSession),
                    );
                  }
                  if (!sesGetSnap.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final sesExists = sesGetSnap.data!.exists;

                  if (sesExists) {
                    Future.microtask(_kickAiBuffer);
                  }

                  if (!sesExists) {
                    if (shouldStartLevelSession(
                      creating: _creatingSession,
                      hasError: _sessionError != null,
                    )) {
                      _creatingSession = true;
                      Future.microtask(() async {
                        try {
                          await _ensureSession(
                            sessionRef: sessionRef,
                          );
                          _kickAiBuffer();
                        } catch (e) {
                          final retry = shouldRetryLevelSession(
                            errorCode: e is FirebaseFunctionsException
                                ? e.code
                                : null,
                            wentToBackground: _backgroundedWhileCreating,
                            retriesSoFar: _sessionRetries,
                          );
                          _backgroundedWhileCreating = false;
                          if (retry) {
                            // Asked again by the rebuild in `finally`,
                            // which no longer finds a session.
                            _sessionRetries++;
                            return;
                          }
                          // No life to give back: the entry cost is charged
                          // on the first answer, and there is no answer
                          // without a session.
                          // Just the message: `e.toString()` on a
                          // FirebaseFunctionsException drags the whole
                          // async stack trace onto the screen, which the
                          // player can neither read nor act on.
                          _sessionError = userFacingError(
                            l10n,
                            e,
                            fallback: l10n.levelPlaySessionCreateError,
                          );
                        } finally {
                          if (mounted) {
                            setState(() {
                              // The session now exists (or the attempt
                              // failed and the error view takes over), so
                              // the cached "does it exist?" answer is
                              // stale. Dropping it here is what used to
                              // happen implicitly on every rebuild.
                              _recheckSession();
                              _creatingSession = false;
                            });
                          }
                        }
                      });
                    }

                    if (_sessionError != null) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                l10n.levelPlaySessionCreateErrorTitle,
                                style: context.heading(18),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _sessionError!,
                                textAlign: TextAlign.center,
                                style: TextStyle(color: context.appColors.danger),
                              ),
                              const SizedBox(height: 12),
                              FilledButton(
                                onPressed: () {
                                  setState(() {
                                    _sessionError = null;
                                    _creatingSession = false;
                                    // A fresh start: the automatic
                                    // retries are spent per attempt, not
                                    // once for the whole screen.
                                    _sessionRetries = 0;
                                    // A retry has to look the session up
                                    // again; the cached miss is what sent
                                    // us down this branch.
                                    _recheckSession();
                                    // Refunded above — re-run the life
                                    // gate so retrying charges again
                                    // instead of skipping the life check.
                                    _lifeChecked = false;
                                  });
                                },
                                child: Text(l10n.commonRetry),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircularProgressIndicator(),
                          const SizedBox(height: 12),
                          // Only AI topics generate anything; a fixed
                          // category just loads its bank.
                          Text(
                            widget.isAiTopic
                                ? l10n.levelPlayGeneratingQuestions
                                : l10n.levelPlayPreparingLevel,
                          ),
                        ],
                      ),
                    );
                  }

                  return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                    stream: _sessionStream(sessionRef),
                    builder: (context, snap) {
                      if (snap.hasError) {
                        return LoadErrorView(
                          message: userFacingError(l10n, snap.error!),
                          onRetry: () => setState(() => _session = null),
                        );
                      }
                      if (!snap.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      final data = snap.data!.data();
                      if (data == null) {
                        return Center(
                          child: Text(l10n.levelPlaySessionNotFound),
                        );
                      }

                      final questions =
                          (data['questions'] as List<dynamic>? ?? []);
                      if (questions.isEmpty) {
                        return Center(
                          child: Text(l10n.levelPlaySessionNoQuestions),
                        );
                      }

                      // Resolved before any question renders: answering
                      // while the resume is pending would have the restored
                      // state overwrite the answer a moment later.
                      if (_resuming) {
                        if (!_resumeApplied) {
                          _resumeApplied = true;
                          final banked = Map<String, dynamic>.from(
                            data['answers'] as Map? ?? {},
                          );
                          final results = Map<String, dynamic>.from(
                            data['results'] as Map? ?? {},
                          );
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            _applyBankedAnswers(banked, results, questions);
                          });
                        }
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }

                      if (_endedByNoLives) {
                        _timer?.cancel();
                        return _buildNoLivesMidLevel(context, uid);
                      }

                      if (_index >= questions.length) {
                        _timer?.cancel();

                        // Latched here rather than via setState: the build
                        // above already returns the results screen, and
                        // every later rebuild short-circuits to it before
                        // the session is consulted at all.
                        _levelFinished = true;
                        _finishedTotal = questions.length;
                        _finishedQuestions = questions;

                        if (!_saved && !_saving) {
                          Future.microtask(
                            () => _saveProgress(total: questions.length),
                          );
                        }
                        return _buildEnd(context, questions.length);
                      }

                      final qMap = questions[_index] as Map<String, dynamic>;
                      final localized = localizedQuestion(
                        qMap,
                        Localizations.localeOf(context).languageCode,
                      );
                      final qText = localized.text;

                      List<String> options;

                      final cached = _shuffledCache[_index];
                      if (cached != null) {
                        options = (cached['options'] as List).cast<String>();
                      } else {
                        final rawOptions = localized.options;
                        final order =
                            List.generate(rawOptions.length, (i) => i)
                              ..shuffle();
                        options = [for (final i in order) rawOptions[i]];
                        _shuffledCache[_index] = {
                          'options': options,
                          'originalIndexByShuffled': order,
                        };
                      }

                      if (_timerForIndex != _index) {
                        _startTimerForQuestion(_defaultTimePerQ, _index);
                      }

                      return AnimatedSwitcher(
                        duration: _switchDuration,
                        switchInCurve: Curves.easeOut,
                        switchOutCurve: Curves.easeIn,
                        transitionBuilder: (child, anim) {
                          final slide = Tween<Offset>(
                            begin: const Offset(0.03, 0),
                            end: Offset.zero,
                          ).animate(anim);
                          return FadeTransition(
                            opacity: anim,
                            child: SlideTransition(
                              position: slide,
                              child: child,
                            ),
                          );
                        },
                        child: _buildQuestionView(
                          key: ValueKey('q_$_index'),
                          qText: qText,
                          options: options,
                          answerIndex: _revealedAnswerIndex,
                          total: questions.length,
                        ),
                      );
                    },
                  );
                },
              );
            },
          ),
          if (_isNavigating || _buyingLife)
            Container(
              color: Theme.of(context)
                  .colorScheme
                  .scrim
                  .withValues(alpha: 0.4),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 12),
                    Text(
                      l10n.commonLoading,
                      style: TextStyle(color: context.appColors.onScrim),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNoLivesGate(BuildContext context, String uid) {
    final l10n = AppLocalizations.of(context);
    final lifeText =
        '${AppLocalizations.of(context).lives(_lifeUnits)} / ${AppLocalizations.of(context).lives(_maxLifeUnits)}';

    final nextFullLifeSeconds = _lifeUnits == 1
        ? _secondsToNextHalfLife
        : (_secondsToNextHalfLife == null
            ? null
            : _secondsToNextHalfLife! + 150);

    return _NoLivesCard(
      title: l10n.livesNoLivesTitle,
      message: _lifeGateError ?? l10n.levelPlayNeedFullLife,
      lifeText: lifeText,
      nextHalfLifeText: _lifeUnits >= _maxLifeUnits
          ? l10n.levelPlayLivesMax
          : _formatSeconds(_secondsToNextHalfLife),
      nextFullLifeText: _formatSeconds(nextFullLifeSeconds),
      buyLabel: l10n.livesRecoverButton(_buyLifeCost),
      onBuyLife: _buyingLife ? null : () => _buyLifeAndRetryEntry(uid),
      adOffer: _adForLives(l10n, midLevel: false),
      onBack: _isNavigating || _buyingLife
          ? null
          : () {
              _safeNavigate(() async {
                Navigator.pop(context);
              });
            },
    );
  }

  Widget _adForLives(AppLocalizations l10n, {required bool midLevel}) {
    return WatchAdButton(
      kind: AdRewardKind.lives,
      label: l10n.adWatchForLives(AdRewards.livesPerAd),
      enabled: !_buyingLife,
      onEarned: () => _resumeWhenAdLivesArrive(midLevel: midLevel),
    );
  }

  Widget _buildNoLivesMidLevel(BuildContext context, String uid) {
    final l10n = AppLocalizations.of(context);
    final lifeText =
        '${AppLocalizations.of(context).lives(_lifeUnits)} / ${AppLocalizations.of(context).lives(_maxLifeUnits)}';

    final nextFullLifeSeconds = _lifeUnits == 1
        ? _secondsToNextHalfLife
        : (_secondsToNextHalfLife == null
            ? null
            : _secondsToNextHalfLife! + 150);

    return _NoLivesCard(
      title: l10n.levelPlayOutOfLivesTitle,
      message: l10n.levelPlayOutOfLivesMessage,
      lifeText: lifeText,
      nextHalfLifeText: _lifeUnits >= _maxLifeUnits
          ? l10n.levelPlayLivesMax
          : _formatSeconds(_secondsToNextHalfLife),
      nextFullLifeText: _formatSeconds(nextFullLifeSeconds),
      buyLabel: l10n.livesRecoverButton(_buyLifeCost),
      onBuyLife: _buyingLife ? null : () => _buyLifeMidLevel(uid),
      adOffer: _adForLives(l10n, midLevel: true),
      onBack: _isNavigating || _buyingLife
          ? null
          : () {
              _safeNavigate(() async {
                Navigator.pop(context);
              });
            },
    );
  }

  /// The player's lives, top right, as a heart and a count.
  Widget _buildLivesChip() {
    final l10n = AppLocalizations.of(context);
    const heart = Color(0xFFFF4D5E);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: heart.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(context.radii.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.favorite, size: 18, color: heart),
          const SizedBox(width: 6),
          Text(
            l10n.lives(_lifeUnits),
            style: context.heading(
              15,
              color: readableInk(heart, Theme.of(context).colorScheme.surface),
            ),
          ),
        ],
      ),
    );
  }

  /// Each question's result so far, for [SegmentedProgress].
  List<bool?> _questionResults(int total) {
    final results = List<bool?>.filled(total, null);
    for (final answer in _answers) {
      final q = answer['questionIndex'] as int;
      final correctIndex = _correctIndexByQuestion[q];
      if (q < 0 || q >= total || correctIndex == null) continue;
      results[q] = answer['selectedIndex'] == correctIndex;
    }
    return results;
  }

  Widget _buildQuestionView({
    required Key key,
    required String qText,
    required List<String> options,
    required int answerIndex,
    required int total,
  }) {
    final l10n = AppLocalizations.of(context);
    final absorbing =
        _locked || _answerSubmitting || _isNavigating || _endedByNoLives;

    final colorScheme = Theme.of(context).colorScheme;

    final categoryName = widget.categoryName ??
        (widget.isAiTopic ? l10n.levelPlayAiTopicLabel : widget.categoryId);

    // The whole screen tints with the answer, as in the Daily Challenge
    // and the Weekly Topic: green when it was right, red when it wasn't
    // or the clock ran out.
    final answeredWrong =
        _timedOut || (_selected != null && _selected != answerIndex);
    final flashColor = !_locked
        ? Colors.transparent
        : (answeredWrong ? context.appColors.danger : context.appColors.success)
            .withValues(alpha: 0.18);

    return AnimatedContainer(
      key: key,
      duration: const Duration(milliseconds: 180),
      width: double.infinity,
      height: double.infinity,
      color: flashColor,
      child: AbsorbPointer(
        absorbing: absorbing,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SegmentedProgress(
                results: _questionResults(total),
                current: _index,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  CategoryIllustration(
                    categoryId: widget.categoryId,
                    name: categoryName,
                    isAiTopic: widget.isAiTopic,
                    size: 40,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          categoryName.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.8,
                            color: context.readableOnOwnTint(
                              colorScheme.primary,
                              wash: 0,
                            ),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.levelPlayQuestionOfTotal(_index + 1, total),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  CircularTimer(
                    secondsLeft: _secondsLeft,
                    totalSeconds: _defaultTimePerQ,
                  ),
                ],
              ),
              const SizedBox(height: 22),
              QuestionAnswerCard(
                qText: qText,
                options: options,
                answerIndex: answerIndex,
                selectedIndex: _selected,
                locked: _locked,
                timedOut: _timedOut,
                timeoutAnswerIndex: _timeoutAnswerIndex,
                pending: _awaitingVerdict,
                onTapAnswer: (i) => _onTapAnswer(tappedIndex: i),
              ),
              SizedBox(
                height: 22,
                child: _statusMsg == null
                    ? const SizedBox.shrink()
                    : Center(
                        child: Text(
                          _statusMsg!,
                          style: TextStyle(
                            color: context.appColors.reward,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
              ),
              const SizedBox(height: 12),
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    CountPill(
                      icon: Icons.check_circle_rounded,
                      label: l10n.levelPlayCorrectFooter(_correct),
                      color: context.appColors.success,
                    ),
                    AnswerStreakBadge(
                      streak: currentAnswerStreak(_questionResults(total)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Session creation moved server-side (ensureSoloLevelSession Cloud
  // Function) — the client used to read the real level/pool questions and
  // write its own copy (including answerIndex) straight into
  // sessions_ai/sessions_fixed, which submitSoloLevelResult then trusted
  // as ground truth, letting a modified client farm rewards with
  // self-chosen "correct" answers. firestore.rules now denies client
  // `create` on those collections, so this call is the only way to
  // populate them.
  /// Starts generating the levels ahead of this one, as soon as this level
  /// opens.
  ///
  /// Buffering used to be kicked off only from `_saveProgress`, when a level
  /// was submitted — but players tap "continue" a few seconds later and a
  /// real generation takes ~30s, so the next level was never ready in time
  /// and every level start fell into `ensureSoloLevelSession`'s on-demand
  /// path with the player watching a spinner. Firing it here instead gives
  /// generation the whole time the player spends answering.
  ///
  /// Still fire-and-forget, and still safe to overlap with the submit-time
  /// call: the server takes a per-level lock, so whichever arrives second
  /// waits for the first's questions rather than generating duplicates.
  void _kickAiBuffer() {
    final topicId = widget.aiTopicId;
    if (_bufferKicked || !widget.isAiTopic || topicId == null) return;
    _bufferKicked = true;

    unawaited(
      AiTopicService.instance.ensureAiTopicBuffer(
        topicId: topicId,
        completedLevel: widget.levelNumber,
      ),
    );
  }

  Future<void> _ensureSession({
    required DocumentReference<Map<String, dynamic>> sessionRef,
  }) async {
    final existing = await sessionRef.get();
    if (existing.exists) return;

    await FirebaseFunctions.instance
        .httpsCallable(
          'ensureSoloLevelSession',
          // 15s was fine while this only ever read existing questions, but
          // it now generates the level when its bank was never buffered,
          // which takes a real Claude call. The function is allowed longer
          // than this on purpose: if the wait here runs out, the server
          // still finishes and persists the questions, so the Retry button
          // resolves instantly instead of starting over.
          options: HttpsCallableOptions(timeout: const Duration(seconds: 60)),
        )
        .call({
      'isAiTopic': widget.isAiTopic,
      'categoryId': widget.categoryId,
      'aiTopicId': widget.aiTopicId,
      'levelNumber': widget.levelNumber,
    });
  }

  Future<void> _saveProgress({required int total}) async {
    if (_saved) return;

    setState(() {
      _saving = true;
      _saveError = null;
    });

    try {
      final callable = FirebaseFunctions.instance.httpsCallable(
        'submitSoloLevelResult',
        options: HttpsCallableOptions(timeout: const Duration(seconds: 15)),
      );

      final response = await callable.call({
        'isAiTopic': widget.isAiTopic,
        'categoryId': widget.categoryId,
        'aiTopicId': widget.aiTopicId,
        'levelNumber': widget.levelNumber,
        'correct': _correct,
        'total': total,
      });

      final data = Map<String, dynamic>.from(response.data as Map);

      final grantedXp = ((data['grantedXp'] ?? 0) as num).toInt();
      final grantedCoins = ((data['grantedCoins'] ?? 0) as num).toInt();
      final shouldEnsureAiBuffer = data['shouldEnsureAiBuffer'] == true;
      final key = data['answerKey'];
      if (key is List) {
        _answerKey = [for (final k in key) k is num ? k.toInt() : -1];
      }

      // Guarded: a player who backs out mid-save would otherwise throw here
      // and skip the AI buffer below.
      if (mounted) {
        setState(() {
          _earnedXp = grantedXp;
          _streakBonusXp = ((data['streakBonusXp'] ?? 0) as num).toInt();
          _longestStreak = ((data['longestStreak'] ?? 0) as num).toInt();
          _earnedCoins = grantedCoins;
          _rewardGrantedForLevel = grantedXp > 0 || grantedCoins > 0;
          _userTotalXp = ((data['userTotalXp'] ?? 0) as num).toInt();
        });
      }

      // The solo_levels_10 achievement's progress is now granted
      // server-side, inside submitSoloLevelResult, since completed/
      // progress/claimed are locked against direct client writes for this
      // id in firestore.rules.

      if (shouldEnsureAiBuffer && widget.aiTopicId != null) {
        unawaited(
          AiTopicService.instance.ensureAiTopicBuffer(
            topicId: widget.aiTopicId!,
            completedLevel: widget.levelNumber,
          ),
        );
      }

      _saved = true;
      if (!widget.isAiTopic) SoloProgressService.instance.notifyLevelSaved();
    } catch (e) {
      if (mounted) {
        _saveError = userFacingError(AppLocalizations.of(context), e);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _buildEnd(BuildContext context, int total) {
    final l10n = AppLocalizations.of(context);
    final pct = total == 0 ? 0.0 : (_correct / total);

    String label;
    if (pct >= 0.9) {
      label = l10n.levelPlayRankExpert;
    } else if (pct >= 0.7) {
      label = l10n.levelPlayRankAdvanced;
    } else if (pct >= 0.4) {
      label = l10n.levelPlayRankIntermediate;
    } else {
      label = l10n.levelPlayRankBeginner;
    }

    final starCount = pct >= 0.9
        ? 3
        : pct >= 0.7
            ? 2
            : pct >= 0.4
                ? 1
                : 0;

    final nextLevel = widget.levelNumber + 1;
    // `_entryFree` is the server saying this level was already in
    // passedLevels when it was opened, so the next one stays unlocked even
    // if this replay went badly.
    final action = soloResultAction(
      correct: _correct,
      total: total,
      alreadyPassed: _entryFree,
      levelNumber: widget.levelNumber,
      levelCount: _levelCount,
    );
    final previousXp = (_userTotalXp - _earnedXp).clamp(0, _userTotalXp);
    final milestone = widget.isAiTopic &&
            _levelCount != null &&
            (widget.categoryName ?? '').isNotEmpty
        ? topicMilestone(
            levelNumber: widget.levelNumber,
            levelCount: _levelCount!,
          )
        : null;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RepaintBoundary(
              key: _resultCardKey,
              child: LevelResultHero(
                title: pct >= 0.4
                    ? l10n.levelPlayLevelPassed
                    : l10n.levelPlayLevelFinished,
                stars: starCount,
                correct: _correct,
                total: total,
                rankLabel: label,
                celebration:
                    starCount == 3 ? const _ThreeStarsCelebration() : null,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(context.radii.md),
                border: context.surfaces.borderOr(null),
                boxShadow: context.surfaces.shadowsOr(null),
              ),
              child: Column(
                children: [
                  Text(
                    l10n.levelPlayRewardsTitle,
                    style: context.heading(19),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _RewardCard(
                          icon: Icons.auto_awesome_outlined,
                          label: l10n.homeXp,
                          accent: Theme.of(context).colorScheme.primary,
                          background:
                              Theme.of(context).colorScheme.surfaceContainerHighest,
                          child: _AnimatedRewardNumber(
                            value: _earnedXp,
                            prefix: '+',
                            color: context.onTint(
                              Theme.of(context).colorScheme.primary,
                              0.35,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _RewardCard(
                          icon: Icons.monetization_on_outlined,
                          label: l10n.homeCoins,
                          accent: context.appColors.reward,
                          background: context.appColors.rewardBg,
                          child: _AnimatedRewardNumber(
                            value: _earnedCoins,
                            prefix: '+',
                            color: context.onTint(context.appColors.reward, 0.35),
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (_streakBonusXp > 0) ...[
                    const SizedBox(height: 12),
                    ResultNote(
                      text: l10n.answerStreakBonusNote(
                        _longestStreak,
                        _streakBonusXp,
                      ),
                    ),
                  ],
                  if (!_saving &&
                      (_saved || _saveError != null) &&
                      !_rewardGrantedForLevel) ...[
                    const SizedBox(height: 12),
                    ResultNote(
                      text: pct >= 0.4
                          ? l10n.levelPlayAlreadyPassedBefore
                          : l10n.levelPlayNeed40Percent,
                    ),
                  ],
                ],
              ),
            ),
            // Solo una vez que el guardado resolvió: hasta entonces
            // `_userTotalXp` sigue en 0 y la tarjeta anunciaría "Nivel 1 ·
            // 0 / 100 XP" a cualquier jugador, sin importar su XP real. El
            // hueco ya está justificado por el spinner de "guardando" que
            // viene justo debajo.
            if (_saved && !_saving) ...[
              const SizedBox(height: 18),
              _AnimatedXpProgressCard(
                previousXp: previousXp,
                currentXp: _userTotalXp,
              ),
            ],
            if (_saving) ...[
              const SizedBox(height: 18),
              const CircularProgressIndicator(strokeWidth: 3),
              const SizedBox(height: 8),
              Text(l10n.levelPlaySavingProgress),
            ],
            if (_saveError != null) ...[
              const SizedBox(height: 18),
              Text(
                l10n.levelPlaySaveError(_saveError!),
                style: TextStyle(color: context.appColors.danger),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: _saving ? null : () => _saveProgress(total: total),
                child: Text(l10n.levelPlayRetrySave),
              ),
            ],
            if (_saved && _saveError == null && !_saving) ...[
              const SizedBox(height: 18),
              ProgressSavedChip(label: l10n.levelPlayProgressSaved),
            ],
            // A level passed is worth showing off; one failed isn't.
            if (pct >= 0.4) ...[
              const SizedBox(height: 8),
              ShareResultButton(
                cardKey: _resultCardKey,
                // Half of a custom topic, or all of it, says so instead of
                // reading like one more level.
                prominent: milestone != null,
                label: milestone == null ? null : l10n.shareMilestone,
                message: switch (milestone) {
                  TopicMilestone.halfway =>
                    l10n.shareTopicHalf(widget.categoryName!),
                  TopicMilestone.complete => l10n.shareTopicComplete(
                      _levelCount!,
                      widget.categoryName!,
                    ),
                  null => (widget.categoryName ?? '').isEmpty
                      ? l10n.shareLevelMessageNoTopic(_correct, total)
                      : l10n.shareLevelMessage(
                          _correct,
                          total,
                          widget.categoryName!,
                        ),
                },
              ),
            ],
            const SizedBox(height: 24),
            // The way on first, the way back to the level list under it
            // and always there: after a pass it used to be only the X in
            // the corner.
            if (action != SoloResultAction.back) ...[
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  // Not while the result is still being saved: until
                  // then the server has neither recorded the pass that
                  // unlocks the next level nor cleared this session.
                  onPressed: _isNavigating || _saving
                      ? null
                      : () {
                          _safeNavigate(() async {
                            _timer?.cancel();
                            if (!context.mounted) return;

                            await Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => LevelPlayScreen(
                                  categoryId: widget.categoryId,
                                  categoryName: widget.categoryName,
                                  levelNumber:
                                      action == SoloResultAction.next
                                          ? nextLevel
                                          : widget.levelNumber,
                                  isAiTopic: widget.isAiTopic,
                                  aiTopicId: widget.aiTopicId,
                                ),
                              ),
                            );
                          });
                        },
                  child: Text(
                    action == SoloResultAction.next
                        ? l10n.levelPlayContinueNextLevel(nextLevel)
                        : l10n.commonRetry,
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _isNavigating
                    ? null
                    : () {
                        _safeNavigate(() async {
                          _timer?.cancel();
                          _shuffledCache.clear();
                          Navigator.pop(context);
                        });
                      },
                icon: const Icon(Icons.grid_view_rounded, size: 18),
                label: Text(l10n.levelPlayBackToLevels),
              ),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: _isNavigating ? null : _openReview,
              icon: const Icon(Icons.flag_outlined),
              label: Text(l10n.questionReviewButton),
            ),
          ],
        ),
      ),
    );
  }

  void _openReview() {
    final keyed = [
      for (var i = 0; i < _finishedQuestions.length; i++)
        {
          ...Map<String, dynamic>.from(_finishedQuestions[i] as Map),
          'answerIndex': (_answerKey != null && i < _answerKey!.length)
              ? _answerKey![i]
              : _correctIndexByQuestion[i],
        },
    ];
    final review = reviewedQuestions(
      questions: keyed,
      answers: _answers,
      languageCode: Localizations.localeOf(context).languageCode,
      targetFor: (index, q) => widget.isAiTopic
          ? {
              'mode': 'ai',
              'topicId': widget.aiTopicId,
              'levelNumber': widget.levelNumber,
              'questionId': (q['questionId'] ?? '').toString(),
              'questionText': (q['q'] ?? '').toString(),
            }
          : {
              'mode': 'solo',
              'categoryId': widget.categoryId,
              'levelNumber': widget.levelNumber,
              'questionIndex': index,
            },
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QuestionReviewScreen(questions: review),
      ),
    );
  }
}

class _NoLivesCard extends StatelessWidget {
  final String title;
  final String message;
  final String lifeText;
  final String nextHalfLifeText;
  final String nextFullLifeText;
  final String buyLabel;
  final VoidCallback? onBuyLife;
  final VoidCallback? onBack;

  /// The "watch an ad for lives" button; draws nothing where there are no
  /// ads to offer.
  final Widget adOffer;

  const _NoLivesCard({
    required this.title,
    required this.message,
    required this.lifeText,
    required this.nextHalfLifeText,
    required this.nextFullLifeText,
    required this.buyLabel,
    required this.onBuyLife,
    required this.onBack,
    required this.adOffer,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(context.radii.lg),
            border: context.surfaces.borderOr(null),
            boxShadow: context.surfaces.shadowsOr(null),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 78,
                height: 78,
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.favorite_border,
                  size: 40,
                  color: context.appColors.danger,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: context.heading(24),
              ),
              const SizedBox(height: 10),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(context.radii.md),
                  border: context.surfaces.borderOr(null),
                  boxShadow: context.surfaces.shadowsOr(null),
                ),
                child: Column(
                  children: [
                    _InfoRow(
                      icon: Icons.favorite,
                      label: l10n.livesYourLives,
                      value: lifeText,
                    ),
                    const SizedBox(height: 10),
                    _InfoRow(
                      icon: Icons.timer,
                      label: l10n.livesNextHalf,
                      value: nextHalfLifeText,
                    ),
                    const SizedBox(height: 10),
                    _InfoRow(
                      icon: Icons.hourglass_bottom,
                      label: l10n.livesNextFull,
                      value: nextFullLifeText,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(width: double.infinity, child: adOffer),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onBuyLife,
                  icon: const Icon(Icons.favorite),
                  label: Text(buyLabel),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: onBack,
                  child: Text(l10n.livesGoBack),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _RewardCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color accent;
  final Color background;
  final Widget child;

  const _RewardCard({
    required this.icon,
    required this.label,
    required this.accent,
    required this.background,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final iconColor = context.onTint(accent, 0.25);
    final labelColor = context.onTint(accent, 0.10);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(context.radii.sm),
        border: context.surfaces.borderOr(null),
        boxShadow: context.surfaces.shadowsOr(null),
      ),
      child: Column(
        children: [
          Icon(icon, size: 22, color: iconColor),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(fontWeight: FontWeight.w700, color: labelColor),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _AnimatedRewardNumber extends StatelessWidget {
  final int value;
  final String prefix;
  final Color color;

  const _AnimatedRewardNumber({
    required this.value,
    required this.color,
    this.prefix = '',
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: value),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, animatedValue, _) {
        return Text(
          '$prefix$animatedValue',
          style: context.heading(24, color: color),
        );
      },
    );
  }
}

class _AnimatedXpProgressCard extends StatefulWidget {
  final int previousXp;
  final int currentXp;

  const _AnimatedXpProgressCard({
    required this.previousXp,
    required this.currentXp,
  });

  @override
  State<_AnimatedXpProgressCard> createState() =>
      _AnimatedXpProgressCardState();
}

class _AnimatedXpProgressCardState extends State<_AnimatedXpProgressCard> {
  late List<_XpSegment> _segments;

  int _visibleSegmentIndex = 0;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _segments = _buildSegments(widget.previousXp, widget.currentXp);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() => _started = true);
    });
  }

  // Los segmentos se calculaban solo en initState. Si la tarjeta se monta
  // antes de conocer el XP real — como pasaba en la pantalla de resultados,
  // que se dibuja mientras `submitSoloLevelResult` sigue en vuelo — los XP
  // llegan después como cambio de props y los segmentos quedaban congelados
  // en el estado inicial ("Nivel 1 · 0 / 100"), mientras la cabecera, que sí
  // se recalcula en cada build, ya mostraba el nivel real. La tarjeta se
  // contradecía a sí misma.
  @override
  void didUpdateWidget(covariant _AnimatedXpProgressCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.previousXp == widget.previousXp &&
        oldWidget.currentXp == widget.currentXp) {
      return;
    }

    // Asignación directa: didUpdateWidget ya corre dentro de un rebuild.
    _segments = _buildSegments(widget.previousXp, widget.currentXp);
    _visibleSegmentIndex = 0;
    _started = false;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() => _started = true);
    });
  }

  // Mirrors PlayerLevelService's actual (non-flat) per-level XP cost — used
  // to only assume a flat 100 XP/level here, which silently diverged from
  // the real level/progress shown on the profile screen as soon as XP grew
  // past level 1 (e.g. 500 XP is level 4 for real, but showed as level 6
  // here).
  _XpLevelBounds _levelBoundsForXp(int xp) {
    final info = PlayerLevelService.instance.getLevelInfo(xp);
    final floor = xp - info.currentLevelXp;
    return _XpLevelBounds(
      level: info.level,
      floorXp: floor,
      ceilXp: floor + info.xpRequired,
    );
  }

  List<_XpSegment> _buildSegments(int previousXp, int currentXp) {
    if (currentXp <= previousXp) {
      final bounds = _levelBoundsForXp(currentXp);
      return [
        _XpSegment(
          level: bounds.level,
          startXp: currentXp,
          endXp: currentXp,
          floorXp: bounds.floorXp,
          ceilXp: bounds.ceilXp,
        ),
      ];
    }

    final segments = <_XpSegment>[];
    int cursor = previousXp;

    while (cursor < currentXp) {
      final bounds = _levelBoundsForXp(cursor);
      final segmentEnd = currentXp < bounds.ceilXp ? currentXp : bounds.ceilXp;

      segments.add(
        _XpSegment(
          level: bounds.level,
          startXp: cursor,
          endXp: segmentEnd,
          floorXp: bounds.floorXp,
          ceilXp: bounds.ceilXp,
        ),
      );

      if (segmentEnd == currentXp) break;
      cursor = segmentEnd;
    }

    return segments;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currentLevel = PlayerLevelService.instance
        .getLevelInfo(widget.currentXp)
        .level;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(context.radii.md),
        border: context.surfaces.borderOr(null),
        boxShadow: context.surfaces.shadowsOr(null),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.levelPlayPlayerLevel(currentLevel),
            style: context.heading(18),
          ),
          const SizedBox(height: 8),
          ...List.generate(_segments.length, (i) {
            final segment = _segments[i];
            final isVisible = i <= _visibleSegmentIndex;

            return AnimatedOpacity(
              opacity: isVisible ? 1 : 0,
              duration: const Duration(milliseconds: 200),
              child: Padding(
                padding:
                    EdgeInsets.only(bottom: i == _segments.length - 1 ? 0 : 14),
                child: _XpSegmentView(
                  segment: segment,
                  animate: _started && i == _visibleSegmentIndex,
                  onCompleted: () {
                    if (!mounted) return;
                    if (i == _visibleSegmentIndex && i < _segments.length - 1) {
                      setState(() => _visibleSegmentIndex++);
                    }
                  },
                ),
              ),
            );
          }),
          const SizedBox(height: 12),
          TweenAnimationBuilder<int>(
            tween: IntTween(begin: widget.previousXp, end: widget.currentXp),
            duration: Duration(milliseconds: 700 + (_segments.length * 450)),
            curve: Curves.easeOutCubic,
            builder: (context, animatedXp, _) {
              return Text(
                l10n.levelPlayTotalXp(animatedXp),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _XpLevelBounds {
  final int level;
  final int floorXp;
  final int ceilXp;

  const _XpLevelBounds({
    required this.level,
    required this.floorXp,
    required this.ceilXp,
  });
}

class _XpSegment {
  final int level;
  final int startXp;
  final int endXp;
  final int floorXp;
  final int ceilXp;

  const _XpSegment({
    required this.level,
    required this.startXp,
    required this.endXp,
    required this.floorXp,
    required this.ceilXp,
  });
}

class _XpSegmentView extends StatefulWidget {
  final _XpSegment segment;
  final bool animate;
  final VoidCallback onCompleted;

  const _XpSegmentView({
    required this.segment,
    required this.animate,
    required this.onCompleted,
  });

  @override
  State<_XpSegmentView> createState() => _XpSegmentViewState();
}

class _XpSegmentViewState extends State<_XpSegmentView>
    with SingleTickerProviderStateMixin {
  bool _completedCallbackSent = false;
  bool _showLevelUp = false;

  late final AnimationController _levelUpController;
  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();

    _levelUpController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _scaleAnim = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(
        parent: _levelUpController,
        curve: Curves.easeOutBack,
      ),
    );

    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _levelUpController,
        curve: Curves.easeOut,
      ),
    );
  }

  @override
  void dispose() {
    _levelUpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final span = widget.segment.ceilXp - widget.segment.floorXp;
    final beginProgress = span == 0
        ? 0.0
        : ((widget.segment.startXp - widget.segment.floorXp) / span)
            .clamp(0.0, 1.0);
    final endProgress = span == 0
        ? 0.0
        : ((widget.segment.endXp - widget.segment.floorXp) / span)
            .clamp(0.0, 1.0);

    final crossedLevel = widget.segment.endXp >= widget.segment.ceilXp &&
        widget.segment.startXp < widget.segment.ceilXp;

    final l10n = AppLocalizations.of(context);

    return TweenAnimationBuilder<double>(
      tween: Tween(
        begin: beginProgress,
        end: widget.animate ? endProgress : beginProgress,
      ),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      onEnd: () async {
        if (_completedCallbackSent) return;
        _completedCallbackSent = true;

        if (crossedLevel && mounted) {
          SfxService.instance.playReward();
          setState(() => _showLevelUp = true);
          await _levelUpController.forward();
          await Future.delayed(const Duration(milliseconds: 350));
        }

        if (mounted) {
          widget.onCompleted();
        }
      },
      builder: (context, value, _) {
        final displayedXp = widget.segment.floorXp + (span * value).round();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.levelSelectLevelNumber(widget.segment.level),
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(context.radii.xs),
                  child: LinearProgressIndicator(
                    value: value,
                    minHeight: 12,
                  ),
                ),
                if (_showLevelUp)
                  FadeTransition(
                    opacity: _fadeAnim,
                    child: ScaleTransition(
                      scale: _scaleAnim,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.amber.withValues(alpha: 0.95),
                          borderRadius: BorderRadius.circular(context.radii.pill),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.amber.withValues(alpha: 0.35),
                              blurRadius: 14,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Text(
                          l10n.levelPlayLevelUp(widget.segment.level + 1),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                            color: context.appColors.onReward,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              crossedLevel && value >= 0.999
                  ? l10n.levelPlayLeveledUpTo(widget.segment.level + 1)
                  : l10n.levelPlayXpInLevel(
                      displayedXp - widget.segment.floorXp,
                      span,
                    ),
              style: TextStyle(
                fontSize: 13,
                fontWeight: crossedLevel && value >= 0.999
                    ? FontWeight.w700
                    : FontWeight.normal,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ThreeStarsCelebration extends StatefulWidget {
  const _ThreeStarsCelebration();

  @override
  State<_ThreeStarsCelebration> createState() => _ThreeStarsCelebrationState();
}

class _ThreeStarsCelebrationState extends State<_ThreeStarsCelebration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_SparkleParticle> _particles;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..forward();

    // Starts once the third star has filled in — see LevelResultHero.
    SfxService.instance.playReward();
    HapticFeedback.mediumImpact();

    final rnd = math.Random(42);
    _particles = List.generate(40, (i) {
      // All the way round, not just upward: a burst from behind the stars.
      final angle = rnd.nextDouble() * math.pi * 2;
      final distance = 70 + rnd.nextDouble() * 150;
      final size = 8 + rnd.nextDouble() * 14;
      final dx = math.cos(angle) * distance;
      final dy = math.sin(angle) * distance;
      return _SparkleParticle(
        dx: dx,
        dy: dy,
        size: size,
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = Curves.easeOut.transform(_controller.value);
        // Full for the first half, then fading: it used to start fading at
        // once and was gone before it had been seen.
        final fade = (2 * (1 - _controller.value)).clamp(0.0, 1.0);

        return Stack(
          alignment: Alignment.topCenter,
          children: [
            ..._particles.map((p) {
              return Transform.translate(
                offset: Offset(p.dx * t, 20 + (p.dy * t)),
                child: Opacity(
                  opacity: fade,
                  child: Transform.rotate(
                    angle: _controller.value * math.pi * 2,
                    child: Icon(
                      Icons.star_rounded,
                      size: p.size,
                      color: Colors.amber.withValues(alpha: 0.9),
                    ),
                  ),
                ),
              );
            }),
            Opacity(
              opacity: fade,
              child: Container(
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(context.radii.pill),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.amber.withValues(alpha: 0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  AppLocalizations.of(context).soloPerfectBadge,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.8,
                    color: context.appColors.onReward,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SparkleParticle {
  final double dx;
  final double dy;
  final double size;

  const _SparkleParticle({
    required this.dx,
    required this.dy,
    required this.size,
  });
}
