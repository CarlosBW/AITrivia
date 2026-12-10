// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navChallengeAcceptedTitle => 'Challenge accepted';

  @override
  String get navChallengeAcceptedBodyFallback => 'Your invite was accepted.';

  @override
  String get navLater => 'Later';

  @override
  String get navPlayNow => 'Play now';

  @override
  String get navNewNotificationTitle => 'New notification';

  @override
  String get navNewNotificationSubtitle => 'Check the bell';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonGenericError => 'Something went wrong. Please try again.';

  @override
  String get commonConnectionError =>
      'We couldn\'t connect. Check your connection and try again.';

  @override
  String get notificationChannelName => 'TriviaIA notifications';

  @override
  String get notificationChannelDescription =>
      'Daily Challenge reminders, challenges and rewards';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonLoading => 'Loading...';

  @override
  String get commonSaving => 'Saving...';

  @override
  String get homeActionTimeout => 'The action took too long.';

  @override
  String get homeCoins => 'Coins';

  @override
  String get homeXp => 'XP';

  @override
  String get homeAlreadyPlayedDaily =>
      'You already played today\'s Daily Challenge.';

  @override
  String get homeMoreWaysToPlay => 'More ways to play';

  @override
  String get homeWeeklyChallengeReward => 'Weekly Challenge • Reward!';

  @override
  String get homeWeeklyChallenge => 'Weekly Challenge';

  @override
  String homeWeeklyResetsIn(String time) {
    return 'Ends in $time';
  }

  @override
  String get homeTabsHint =>
      'Use the tabs below to play Solo, compete in PvP, challenge your friends and visit the shop. Your profile opens from your avatar at the top.';

  @override
  String get homeStreakUpTitle => '🔥 STREAK UP!';

  @override
  String get homeStreakUpSubtitle => 'Keep coming back daily';

  @override
  String get homeWelcomeBackTitle => '📅 Welcome back!';

  @override
  String homeLoginStreakLabel(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Login streak: $days days',
      one: 'Login streak: 1 day',
    );
    return '$_temp0';
  }

  @override
  String get homeAchievementUnlockedTitle => '🏆 Achievement unlocked!';

  @override
  String homeAchievementUnlockedSubtitle(String icon, String title) {
    return '$icon $title';
  }

  @override
  String homeAchievementUnlockedRewards(int coins, int xp) {
    return 'Reward ready: +$coins coins · +$xp XP — claim it in Achievements';
  }

  @override
  String get homeAvatarUnlockedTitle => '🎁 New avatar unlocked!';

  @override
  String homeAvatarUnlockedSubtitle(String emoji, String name) {
    return '$emoji $name';
  }

  @override
  String homeLoginStreakCoins(int coins) {
    return '+$coins coins';
  }

  @override
  String homeLivesSuffix(String lives) {
    String _temp0 = intl.Intl.selectLogic(
      lives,
      {
        '1': '1 life',
        'other': '$lives lives',
      },
    );
    return '$_temp0';
  }

  @override
  String get homeLivesFull => 'Lives at max';

  @override
  String get homeAiTopicTitle => 'Custom Topic';

  @override
  String get homeAiTopicSubtitle =>
      'Create your own topic and play with your coins';

  @override
  String homeStatsErrorLoading(String error) {
    return 'Error loading your coins and XP:\n$error';
  }

  @override
  String get homeWeeklyTopicUnavailable => 'Weekly Topic unavailable';

  @override
  String get homeWeeklyTopicNoneAvailable => 'No Weekly Topic available';

  @override
  String get homeWeeklyTopicCheckBack =>
      'Check back soon for a featured challenge.';

  @override
  String get homeWeeklyTopicLoading => 'Loading Weekly Topic...';

  @override
  String get homeOpenWeeklyTopic => 'Open Weekly Topic';

  @override
  String get aiTopicPromoTitle => 'Create your own topic';

  @override
  String get aiTopicPromoBody =>
      'Type anything — your show, your team, your field — and AI builds levels of questions just for you.';

  @override
  String get aiTopicPromoWhere => 'It\'s on Home, in the “Custom topic” card.';

  @override
  String get aiTopicPromoCta => 'Create a topic';

  @override
  String get aiTopicPromoLater => 'Not now';

  @override
  String homeWeeklyTopicDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days left',
      one: '1 day left',
      zero: 'Last day',
    );
    return '$_temp0';
  }

  @override
  String homeWeeklyTopicRewardCoins(int coins) {
    return '+$coins coins';
  }

  @override
  String get homeWeeklyTopicDefaultDescription =>
      'Complete levels and earn rewards.';

  @override
  String get homeDailyChallengeTitle => 'Daily Challenge';

  @override
  String homeDailyChallengeStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Streak: $days days',
      one: 'Streak: 1 day',
    );
    return '$_temp0';
  }

  @override
  String get profileTitle => 'Player Profile';

  @override
  String get profileUsernameHelper => 'Must be unique. Use 3 to 20 characters.';

  @override
  String get profileUsernameLengthError =>
      'The username must be between 3 and 20 characters.';

  @override
  String get profileUsernameCharsError =>
      'Use only letters, numbers, and underscore.';

  @override
  String get profileUsernameTaken => 'That username already exists.';

  @override
  String get usernamePickerTitle => 'Choose your username';

  @override
  String get usernamePickerSubtitle =>
      'Friends will find you by this name. You won\'t be able to change it later.';

  @override
  String get usernamePickerHint => 'Username';

  @override
  String get usernamePickerContinue => 'Continue';

  @override
  String get profileAvatarCollection => 'Avatar Collection';

  @override
  String profileUnlockedCount(int count, int total) {
    return 'Unlocked $count / $total';
  }

  @override
  String get profileCurrentlyEquipped => 'Currently equipped';

  @override
  String get profileChooseFrame => 'Choose Frame';

  @override
  String get profileFramesUnlocked => 'Unlocked';

  @override
  String get profileFramesLocked => 'Locked';

  @override
  String profileEquippedNotice(String emoji, String name) {
    return '$emoji $name equipped';
  }

  @override
  String profileAvatarUpdateError(String error) {
    return 'Error updating avatar: $error';
  }

  @override
  String profileLevel(int level) {
    return 'Level $level';
  }

  @override
  String profileWeeklyScore(int score) {
    return 'Weekly Score: $score';
  }

  @override
  String profileXpToNextLevel(int current, int required) {
    return '$current / $required XP to next level';
  }

  @override
  String get profileAchievements => 'Achievements';

  @override
  String get saveProgressTitle => 'Save your progress';

  @override
  String get saveProgressBody =>
      'Right now your game only exists on this device. Link it to your account to get it back if you switch phones or reinstall the app.';

  @override
  String get saveProgressRecoverTitle => 'Sign in';

  @override
  String get saveProgressRecoverBody =>
      'Sign in to recover your game. If you don\'t have one saved yet, the one you start now will be saved under that account.';

  @override
  String get saveProgressSignIn => 'Sign in';

  @override
  String get saveProgressGuestLine => 'You\'re playing as a guest';

  @override
  String get levelPlayBackToLevels => 'Back to levels';

  @override
  String get saveProgressWithGoogle => 'Continue with Google';

  @override
  String get saveProgressWithApple => 'Continue with Apple';

  @override
  String get saveProgressWithFacebook => 'Continue with Facebook';

  @override
  String get saveProgressSaved => 'Done, your progress is saved.';

  @override
  String get saveProgressNoSavedGame =>
      'That account had no saved game. The one you start now will be saved under it.';

  @override
  String get saveProgressError =>
      'That didn\'t go through. Check your connection and try again.';

  @override
  String get saveProgressSwitchTitle => 'That account already has a game';

  @override
  String get saveProgressSwitchBody =>
      'You can open that saved game, but the one on this device will be deleted and can\'t be recovered.';

  @override
  String get saveProgressSwitchConfirm => 'Open the saved game';

  @override
  String get saveProgressNotNow => 'Not now';

  @override
  String get saveProgressReminderBody =>
      'Link your account so you don\'t lose your progress.';

  @override
  String get saveProgressReminderAction => 'Save';

  @override
  String get profileAccountSectionTitle => 'Account';

  @override
  String get profileAccountGuestTitle => 'Your progress isn\'t saved';

  @override
  String get profileAccountGuestBody =>
      'It only exists on this device. Lose it or reinstall the app and it\'s gone.';

  @override
  String get profileAccountSaveAction => 'Save my progress';

  @override
  String get profileAccountSavedGoogle => 'Progress saved with Google';

  @override
  String get profileAccountSavedApple => 'Progress saved with Apple';

  @override
  String get profileAccountSavedFacebook => 'Progress saved with Facebook';

  @override
  String get usernamePickerHaveAccount => 'Sign in';

  @override
  String get usernamePickerRecoverPrompt => 'Already have an account?';

  @override
  String get usernamePickerTakenRecover =>
      'That username already exists. If it\'s yours, tap \"Sign in\" below.';

  @override
  String get profileLegalSectionTitle => 'Legal';

  @override
  String get profilePrivacyPolicy => 'Privacy Policy';

  @override
  String get profileTermsOfService => 'Terms of Service';

  @override
  String get profileLicenses => 'Open-source licenses';

  @override
  String get profileLinkOpenFailed => 'Couldn\'t open the link.';

  @override
  String get profileDangerZoneTitle => 'Danger zone';

  @override
  String get profileDeleteAccount => 'Delete account';

  @override
  String get profileDeleteAccountConfirmTitle => 'Delete your account?';

  @override
  String get profileDeleteAccountConfirmBody =>
      'This permanently erases your profile, progress, coins, friends, and created topics. This can\'t be undone.';

  @override
  String get profileDeleteAccountConfirmAction => 'Permanently delete';

  @override
  String get profileAchievementsSubtitle => 'Check your progress and rewards';

  @override
  String get profileCoins => 'Coins';

  @override
  String get profileFreeTopics => 'Free topics';

  @override
  String get profileStreak => 'Streak';

  @override
  String get profileBestStreak => 'Best streak';

  @override
  String get profileStats => 'Stats';

  @override
  String get profileGamesPlayed => 'Games played';

  @override
  String get profileCorrectAnswers => 'Correct answers';

  @override
  String get profileWrongAnswers => 'Wrong answers';

  @override
  String get profileAccuracy => 'Accuracy';

  @override
  String get profileBestDailyScore => 'Best Daily score';

  @override
  String profilePvpLeague(String league) {
    return '$league PvP League';
  }

  @override
  String get profileRankedHint =>
      'Ranked first searches for rivals in your league and widens the range if no players are available.';

  @override
  String get profile1v1Stats => '1 vs 1 Stats';

  @override
  String get profileRankedMmr => 'Ranked MMR';

  @override
  String get profileVictories => 'Victories';

  @override
  String get profileDefeats => 'Defeats';

  @override
  String get profileDraws => 'Draws';

  @override
  String get profileMatchesPlayed => 'Matches played';

  @override
  String get profileWinrate => 'Winrate';

  @override
  String get profileCurrentStreak => 'Current streak';

  @override
  String get profileRecentMatches => 'Recent PvP matches';

  @override
  String get profileNoMatches => 'No PvP matches yet.';

  @override
  String profileVsOpponent(String opponent) {
    return 'vs $opponent';
  }

  @override
  String get profileRanked => 'Ranked';

  @override
  String get profileCasual => 'Casual';

  @override
  String profileErrorLoading(String error) {
    return 'Error loading profile:\n$error';
  }

  @override
  String get matchResultVictory => 'Victory';

  @override
  String get matchResultDefeat => 'Defeat';

  @override
  String get matchResultDraw => 'Draw';

  @override
  String get matchResultMatch => 'Match';

  @override
  String get avatarCategoryBase => 'BASE';

  @override
  String get avatarCategoryPvp => 'PVP';

  @override
  String get avatarCategoryWeekly => 'WEEKLY';

  @override
  String get avatarCategoryAchievement => 'ACHIEVEMENT';

  @override
  String get avatarCategoryAi => 'OWN TOPIC';

  @override
  String get avatarCategoryAiUnique => 'UNIQUE TOPIC';

  @override
  String get avatarNameBrain => 'Brain';

  @override
  String get avatarNameRocket => 'Rocket';

  @override
  String get avatarNameGamer => 'Gamer';

  @override
  String get avatarNameFire => 'Fire';

  @override
  String get avatarNameStar => 'Star';

  @override
  String get avatarNameCat => 'Cat';

  @override
  String get avatarNameRobot => 'Robot';

  @override
  String get avatarNameTrophy => 'Trophy';

  @override
  String get avatarUnlockDefault => 'Default avatar';

  @override
  String get avatarNamePvpBronze => 'Bronze Challenger';

  @override
  String get avatarNamePvpSilver => 'Silver Challenger';

  @override
  String get avatarNamePvpGold => 'Gold Champion';

  @override
  String get avatarNamePvpPlatinum => 'Platinum Elite';

  @override
  String get avatarNamePvpDiamond => 'Diamond Elite';

  @override
  String get avatarNamePvpMaster => 'Master Champion';

  @override
  String get avatarUnlockReachBronze => 'Reach Bronze League';

  @override
  String get avatarUnlockReachSilver => 'Reach Silver League';

  @override
  String get avatarUnlockReachGold => 'Reach Gold League';

  @override
  String get avatarUnlockReachPlatinum => 'Reach Platinum League';

  @override
  String get avatarUnlockReachDiamond => 'Reach Diamond League';

  @override
  String get avatarUnlockReachMaster => 'Reach Master League';

  @override
  String get avatarNameWeeklyCine => 'Cinema Expert';

  @override
  String get avatarNameWeeklyHistory => 'History Scholar';

  @override
  String get avatarNameWeeklyScience => 'Science Mind';

  @override
  String get avatarNameWeeklySports => 'Sports Champion';

  @override
  String get avatarNameWeeklyMusic => 'Music Maestro';

  @override
  String get avatarNameWeeklyArt => 'Art Connoisseur';

  @override
  String get avatarNameWeeklyGeography => 'Globe Trotter';

  @override
  String get avatarNameWeeklyVideogames => 'Game Master';

  @override
  String get avatarNameWeeklyBooks => 'Bookworm';

  @override
  String get avatarUnlockWeeklyCine => 'Complete a Cinema Weekly Topic';

  @override
  String get avatarUnlockWeeklyHistory => 'Complete a History Weekly Topic';

  @override
  String get avatarUnlockWeeklyScience => 'Complete a Science Weekly Topic';

  @override
  String get avatarUnlockWeeklySports => 'Complete a Sports Weekly Topic';

  @override
  String get avatarUnlockWeeklyMusic => 'Complete a Music Weekly Topic';

  @override
  String get avatarUnlockWeeklyArt => 'Complete an Art Weekly Topic';

  @override
  String get avatarUnlockWeeklyGeography => 'Complete a Geography Weekly Topic';

  @override
  String get avatarUnlockWeeklyVideogames => 'Complete a Gaming Weekly Topic';

  @override
  String get avatarUnlockWeeklyBooks => 'Complete a Books Weekly Topic';

  @override
  String get avatarName100Questions => '100 Answers';

  @override
  String get avatarUnlock100Questions => 'Answer 100 questions';

  @override
  String get avatarName1000Questions => 'Trivia Legend';

  @override
  String get avatarUnlock1000Questions => 'Answer 1000 questions';

  @override
  String get avatarNameAiTopicMaster => 'Custom Topic Master';

  @override
  String get avatarUnlockAiTopicMaster => 'Complete a custom topic';

  @override
  String get frameNameBronze => 'Bronze Frame';

  @override
  String get frameNameSilver => 'Silver Frame';

  @override
  String get frameNameGold => 'Gold Frame';

  @override
  String get frameNamePlatinum => 'Platinum Frame';

  @override
  String get frameNameDiamond => 'Diamond Frame';

  @override
  String get frameNameMaster => 'Master Frame';

  @override
  String get livesNoLivesTitle => 'Not enough lives';

  @override
  String get livesNoLivesMessage =>
      'You need at least 1 full life to enter a level.';

  @override
  String get livesYourLives => 'Your lives';

  @override
  String get livesNextHalf => 'Next half life';

  @override
  String get livesNextFull => 'For 1 full life';

  @override
  String get livesGoBack => 'Back';

  @override
  String get livesWait => 'Wait';

  @override
  String livesRecoverButton(int cost) {
    return 'Recover 1 life ($cost coins)';
  }

  @override
  String get soloTabTitle => 'Solo';

  @override
  String soloErrorLoadingCategories(String error) {
    return 'Error loading categories:\n$error';
  }

  @override
  String get soloNoCategoriesAvailable => 'No categories available yet.';

  @override
  String get soloFixedTopics => 'Fixed Topics';

  @override
  String get soloAllCompletedTitle => 'You completed all of Solo mode!';

  @override
  String get soloAllCompletedBody =>
      'Keep earning coins and XP in the Daily Challenge or by challenging other players in PvP.';

  @override
  String get soloAllCompletedDailyButton => 'Go to Daily Challenge';

  @override
  String get soloAllCompletedPvpButton => 'Go to PvP';

  @override
  String get soloLifeRecovered => '❤️ Life recovered';

  @override
  String get soloNotEnoughCoins => '❌ Not enough coins';

  @override
  String get soloStatusCompleted => 'Completed';

  @override
  String get soloStatusInProgress => 'In progress';

  @override
  String get soloStatusNew => 'New';

  @override
  String get levelSelectNoLevelsYet =>
      'This category doesn\'t have levels available yet.';

  @override
  String get levelSelectPlayLastLevel => 'Play last level';

  @override
  String levelSelectContinueAtLevel(int level) {
    return 'Continue at level $level';
  }

  @override
  String get levelSelectAvailable => 'Available';

  @override
  String get levelSelectLocked => 'Locked';

  @override
  String levelSelectLevelNumber(int level) {
    return 'Level $level';
  }

  @override
  String levelSelectPathTitle(String name) {
    return 'Your path in $name';
  }

  @override
  String levelSelectPassedOfTotal(int passed, int total) {
    return '$passed of $total levels passed';
  }

  @override
  String levelSelectStarsOfTotal(int stars, int total) {
    return '$stars/$total stars';
  }

  @override
  String get levelSelectNextChallenge => 'Your next challenge';

  @override
  String get levelSelectAllDone => 'You\'ve completed every level!';

  @override
  String get levelSelectUnlockHint => 'Pass each level to unlock the next one.';

  @override
  String levelPlayCorrectFooter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count correct',
      one: '1 correct',
    );
    return '$_temp0';
  }

  @override
  String get levelSelectNextBadge => 'Next';

  @override
  String get levelSelectLoadFailedTitle => 'Couldn\'t load the category.';

  @override
  String get levelPlayAiTopicLabel => 'Custom Topic';

  @override
  String levelPlayAppBarTitle(String name, int level) {
    return '$name - Level $level';
  }

  @override
  String get levelPlayTimeUp => '⏰ Time\'s up';

  @override
  String get levelPlayTimeUpNoLives => '⏰ Time\'s up - you ran out of lives';

  @override
  String get levelPlayTimeUpLostHalfLife =>
      '⏰ Time\'s up - you lost half a life';

  @override
  String get levelPlayTimeUpNoLifeLoss =>
      '⏰ Time\'s up - you didn\'t lose any life';

  @override
  String get levelPlayWrongNoLives => '❌ Wrong - you ran out of lives';

  @override
  String get levelPlayWrongLostHalfLife => '❌ Wrong - you lost half a life';

  @override
  String get levelPlayWrongNoLifeLoss => '❌ Wrong - you didn\'t lose any life';

  @override
  String get levelPlayNeedFullLife =>
      'You need 1 full life to enter this level.';

  @override
  String get levelPlaySessionCreateError =>
      'This level could not be prepared. Please try again.';

  @override
  String get levelPlaySessionCreateErrorTitle => 'Error creating session';

  @override
  String get levelPlayPreparingLevel => 'Getting the level ready...';

  @override
  String get questionReviewButton => 'Review questions';

  @override
  String get questionReviewHint =>
      'Was a question wrong? Report it and we\'ll check it.';

  @override
  String questionReviewNumber(int number) {
    return 'Question $number';
  }

  @override
  String get questionReviewCorrect => 'Correct';

  @override
  String get questionReviewYourAnswer => 'Your answer';

  @override
  String get questionReviewUnanswered => 'You didn\'t answer this question.';

  @override
  String get questionReviewReport => 'Report';

  @override
  String get questionReviewReported => 'Reported';

  @override
  String get questionReviewEmpty => 'You didn\'t answer any questions.';

  @override
  String get questionReportDialogTitle => 'What\'s wrong with this question?';

  @override
  String get questionReportDetailsHint => 'Details (optional)';

  @override
  String get questionReportSubmit => 'Send report';

  @override
  String get questionReportReasonWrongAnswer => 'The marked answer is wrong';

  @override
  String get questionReportReasonConfusing => 'Confusing or ambiguous question';

  @override
  String get questionReportReasonTypo => 'Spelling or translation mistake';

  @override
  String get questionReportReasonInappropriate => 'Inappropriate content';

  @override
  String get questionReportReasonOther => 'Other reason';

  @override
  String get questionReportSent => 'Thanks, we\'ll check the question.';

  @override
  String get questionReportFailed => 'We couldn\'t send the report.';

  @override
  String get levelPlayGeneratingQuestions => 'Preparing level questions...';

  @override
  String get levelPlaySessionNotFound => 'Session not found.';

  @override
  String get levelPlaySessionNoQuestions => 'This session has no questions.';

  @override
  String get levelPlayLivesMax => 'MAX';

  @override
  String get levelPlayOutOfLivesTitle => 'You ran out of lives';

  @override
  String get levelPlayOutOfLivesMessage =>
      'You can\'t continue this level until you recover lives.';

  @override
  String levelPlayQuestionOfTotal(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get levelPlayRankExpert => 'Expert';

  @override
  String get levelPlayRankAdvanced => 'Advanced';

  @override
  String get levelPlayRankIntermediate => 'Intermediate';

  @override
  String get levelPlayRankBeginner => 'Beginner';

  @override
  String get levelPlayLevelPassed => 'Level passed!';

  @override
  String get levelPlayLevelFinished => 'Level finished';

  @override
  String get levelPlayRewardsTitle => 'Rewards';

  @override
  String get levelPlayAlreadyPassedBefore =>
      'This level had already been passed before.';

  @override
  String get levelPlayNeed40Percent =>
      'You need at least 40% correct to pass this level.';

  @override
  String get levelPlaySavingProgress => 'Saving progress...';

  @override
  String levelPlaySaveError(String error) {
    return 'Error saving: $error';
  }

  @override
  String get levelPlayRetrySave => 'Retry save';

  @override
  String get levelPlayProgressSaved => 'Progress saved';

  @override
  String levelPlayContinueNextLevel(int level) {
    return 'Continue (Level $level)';
  }

  @override
  String levelPlayPlayerLevel(int level) {
    return 'Player level $level';
  }

  @override
  String levelPlayTotalXp(int xp) {
    return 'Total XP: $xp';
  }

  @override
  String levelPlayLevelUp(int level) {
    return 'LEVEL UP! $level';
  }

  @override
  String levelPlayLeveledUpTo(int level) {
    return 'You leveled up to $level!';
  }

  @override
  String levelPlayXpInLevel(int current, int total) {
    return '$current / $total XP in this level';
  }

  @override
  String get pvpHubTitle => 'PvP';

  @override
  String pvpRankTitle(String league) {
    return '$league league';
  }

  @override
  String pvpRankSubtitle(int rating, int wins, int losses) {
    return '$rating MMR · $wins W · $losses L';
  }

  @override
  String get pvpSeasonAction => 'View season';

  @override
  String get pvpFindAction => 'Find';

  @override
  String get pvpActiveMatchesTitle => 'Active Matches';

  @override
  String get pvpActiveMatchesTitleAlert => 'Active matches • Your turn!';

  @override
  String get pvpActiveMatchesSubtitle =>
      'Pending turns, live games, and recent results.';

  @override
  String get pvpActiveMatchesSubtitleAlert =>
      'You have pending matches waiting for your move.';

  @override
  String get pvpRealtimeInvitesTitle => 'Realtime Invites';

  @override
  String get pvpRealtimeInvitesTitleAlert => 'Realtime Invites • New!';

  @override
  String get pvpRealtimeInvitesSubtitle =>
      'Accept or decline live challenges. To challenge a friend, go to the Friends tab.';

  @override
  String get pvpRealtimeInvitesSubtitleAlert =>
      'You have live challenges waiting.';

  @override
  String get pvpFindOpponentTitle => 'Find Opponent';

  @override
  String get pvpFindOpponentSubtitle =>
      'Play against any available challenger.';

  @override
  String get pvpSeasonTitle => 'PvP Season';

  @override
  String get activeMatchesTitle => 'Active Matches';

  @override
  String get activeMatchesReconnecting => 'Reconnecting...';

  @override
  String get activeMatchesYourTurn => 'Your Turn';

  @override
  String get activeMatchesLoadingYourMatches => 'Loading your matches...';

  @override
  String get activeMatchesNoneWaitingForYou =>
      'No async matches waiting for you.';

  @override
  String get activeMatchesWaitingForOpponent => 'Waiting for opponent';

  @override
  String get activeMatchesLoadingMatches => 'Loading matches...';

  @override
  String get activeMatchesNoneWaitingForOpponent =>
      'No matches waiting for your opponent.';

  @override
  String get activeMatchesRecentlyFinished => 'Recently Finished';

  @override
  String get activeMatchesLoadingResults => 'Loading results...';

  @override
  String get activeMatchesNoneFinished => 'No recent finished matches.';

  @override
  String activeMatchesYourTurnSubtitle(String category) {
    return 'Your turn • $category';
  }

  @override
  String activeMatchesWaitingSubtitle(int score) {
    return 'Waiting • Your score: $score';
  }

  @override
  String activeMatchesDrawSubtitle(int a, int b) {
    return 'Draw • $a-$b';
  }

  @override
  String activeMatchesVictorySubtitle(int a, int b) {
    return 'Victory • $a-$b';
  }

  @override
  String activeMatchesDefeatSubtitle(int a, int b) {
    return 'Defeat • $a-$b';
  }

  @override
  String get activeMatchesPlay => 'Play';

  @override
  String get activeMatchesView => 'View';

  @override
  String get activeMatchesResult => 'Result';

  @override
  String get findOpponentTitle => 'Find Opponent';

  @override
  String get findOpponentLiveTab => 'Live';

  @override
  String get findOpponentAsyncTab => 'Async';

  @override
  String get leagueBronze => 'Bronze';

  @override
  String get leagueSilver => 'Silver';

  @override
  String get leagueGold => 'Gold';

  @override
  String get leaguePlatinum => 'Platinum';

  @override
  String get leagueDiamond => 'Diamond';

  @override
  String get leagueMaster => 'Master';

  @override
  String liveMenuLeagueTitle(String name) {
    return '$name League';
  }

  @override
  String get liveMenuMmrHint1 =>
      'Finding an opponent affects your MMR and PvP league.';

  @override
  String get liveMenuFixedTopicLabel => 'Fixed topic';

  @override
  String get liveMenuPublicMatchmaking => 'Public matchmaking';

  @override
  String get liveMenuMmrHint2 =>
      'Finding an opponent affects your MMR, league, and PvP stats.';

  @override
  String get liveMenuPrivateMatches => 'Private matches';

  @override
  String get liveMenuCreatePrivateRoom => 'Create private room';

  @override
  String get liveMenuJoinWithCode => 'Join with code';

  @override
  String get liveMenuPrivateMatchesHint =>
      'Private matches are friendly and don\'t affect your ranking.';

  @override
  String get asyncMenuSelectTopicFirst => 'Select a fixed topic first.';

  @override
  String get asyncMenuConfigTitle => 'Configuration';

  @override
  String get asyncMenuFixedTopicsLabel => 'Fixed topics';

  @override
  String get asyncMenuNoActiveCategories => 'No active categories.';

  @override
  String get asyncMenuSelectTopicLabel => 'Select a fixed topic';

  @override
  String get asyncMenuFindPlayerButton => 'Find a player to challenge';

  @override
  String get asyncMenuTip =>
      'Tip: You challenge someone, play immediately, and your opponent can play later. Check Active Matches to see your pending challenges.';

  @override
  String get createMatchTitle => 'Create Room (Live)';

  @override
  String get createMatchCategory => 'Category';

  @override
  String get createMatchDifficulty => 'Difficulty';

  @override
  String get createMatchDiffEasy => '1 (Easy)';

  @override
  String get createMatchDiffMedium => '2 (Medium)';

  @override
  String get createMatchDiffHard => '3 (Hard)';

  @override
  String get createMatchTimePerQuestion => 'Time/Question';

  @override
  String get createMatchQuestions => 'Questions';

  @override
  String get createMatchAutoSearch => 'Find player automatically';

  @override
  String get createMatchCreateRoom => 'Create Room';

  @override
  String get joinMatchTitle => 'Join';

  @override
  String get joinMatchCodeLabel => 'Room code (e.g: A7KQ2)';

  @override
  String get liveMatchmakingRankedTitle => 'Ranked Matchmaking';

  @override
  String get liveMatchmakingCasualTitle => 'Casual Matchmaking';

  @override
  String liveMatchmakingTypeLine(String type) {
    return 'Type: $type';
  }

  @override
  String liveMatchmakingCategoryLine(String category) {
    return 'Category: $category';
  }

  @override
  String liveMatchmakingDifficultyLine(String difficulty) {
    return 'Difficulty: $difficulty';
  }

  @override
  String liveMatchmakingQuestionsLine(int total) {
    return 'Questions: $total';
  }

  @override
  String liveMatchmakingTimePerQuestionLine(int seconds) {
    return 'Time/Question: ${seconds}s';
  }

  @override
  String get liveMatchmakingSettingsMayVary =>
      'Questions and time are your preference — the match may use your opponent\'s instead.';

  @override
  String get liveMatchmakingNoOpponentFound =>
      'No opponent found right now. Try again.';

  @override
  String get liveMatchmakingTryAsyncInstead => 'Play async instead';

  @override
  String get liveMatchmakingSearchButton => 'Search';

  @override
  String get liveMatchmakingOpponentFound => 'Opponent found!';

  @override
  String get matchLobbyRoomClosed => 'The room was closed.';

  @override
  String get matchLobbyStarting => 'Starting the match…';

  @override
  String get liveMatchmakingSearching => 'Searching...';

  @override
  String get liveMatchmakingSearchingOpponent => 'Searching for opponent...';

  @override
  String get liveMatchmakingRankedHint =>
      'First searches for rivals close to your MMR; if it takes too long, it widens the range automatically.';

  @override
  String get liveMatchmakingCasualHint =>
      'Casual doesn\'t affect your MMR. Finding an opponent fast is prioritized.';

  @override
  String get liveMatchmakingCancelSearch => 'Cancel search';

  @override
  String get asyncFindPlayersCannotChallengeSelf =>
      'You can\'t challenge yourself.';

  @override
  String get asyncFindPlayersTitle => 'Find player (async)';

  @override
  String get asyncFindPlayersSearchLabel => 'Search by name';

  @override
  String get asyncFindPlayersSearchPrompt =>
      'Type a username to search for players.';

  @override
  String get asyncFindPlayersNoneToShow => 'No players to show.';

  @override
  String get asyncFindPlayersChallengeButton => 'Challenge';

  @override
  String get realtimeInvitesDeclined => 'Invite declined';

  @override
  String realtimeInvitesErrorLoading(String error) {
    return 'Error loading invites:\n$error';
  }

  @override
  String realtimeInvitesInvitedYou(String name) {
    return '$name invited you';
  }

  @override
  String realtimeInvitesSubtitle(String category) {
    return 'Realtime 1 vs 1 • Category: $category';
  }

  @override
  String get realtimeInvitesDecline => 'Decline';

  @override
  String get realtimeInvitesAccept => 'Accept';

  @override
  String get realtimeInvitesChallengeFriend => 'Challenge a friend';

  @override
  String get realtimeInvitesEmpty => 'No realtime invites right now.';

  @override
  String get realtimeInvitesReceivedTab => 'Received';

  @override
  String get realtimeInvitesSentTab => 'Sent';

  @override
  String realtimeInvitesSentTo(String name) {
    return 'You invited $name';
  }

  @override
  String get realtimeInvitesWaitingResponse => 'Waiting for response...';

  @override
  String get realtimeInvitesCancel => 'Cancel';

  @override
  String get realtimeInvitesCancelled => 'Invite canceled';

  @override
  String get realtimeInvitesSentEmpty =>
      'You haven\'t sent any invites right now.';

  @override
  String get friendChallengeNotOnline =>
      'Your friend isn\'t connected to play in real time.';

  @override
  String friendChallengeRealtimeSent(String name) {
    return 'Realtime challenge sent to $name';
  }

  @override
  String get friendChallengeOnline => 'Online';

  @override
  String get friendChallengeOffline => 'Offline';

  @override
  String get friendChallengeSendRealtime => 'Send realtime challenge';

  @override
  String get friendChallengeCreateAsync => 'Create async challenge';

  @override
  String get friendChallengeTitle => 'Set up challenge';

  @override
  String get friendChallengeTypeLabel => 'Challenge type';

  @override
  String get friendChallengeNeedOnlineHint =>
      'Your friend must be online to play in real time.';

  @override
  String get friendChallengeMatchConfig => 'Match settings';

  @override
  String get friendChallengeCategoryRandom => 'Random';

  @override
  String get friendChallengeDiffEasy => 'Easy';

  @override
  String get friendChallengeDiffMedium => 'Medium';

  @override
  String get friendChallengeDiffHard => 'Hard';

  @override
  String get friendChallengeQuestionCountLabel => 'Number of questions';

  @override
  String friendChallengeQuestionsCount(int count) {
    return '$count questions';
  }

  @override
  String get friendChallengeTimePerQuestionLabel => 'Time per question';

  @override
  String friendChallengeSeconds(int seconds) {
    return '$seconds seconds';
  }

  @override
  String get friendChallengeRealtimeHint =>
      'Realtime requires both players online. Matches with friends are casual and don\'t affect MMR.';

  @override
  String get friendChallengeAsyncHint =>
      'Async lets your friend play whenever they can. Doesn\'t affect MMR.';

  @override
  String get friendChallengeCustomTopicHint =>
      'New questions on this topic are written just for this challenge. It uses part of your daily custom topic limit.';

  @override
  String get friendChallengePreparingQuestions => 'Preparing the questions…';

  @override
  String get matchLobbyWaitingFriendJoin =>
      'Waiting for your friend to join the room.';

  @override
  String get matchLobbyAllReadyStarting => 'All set. The match is starting...';

  @override
  String get matchLobbyReadyWaitingOpponent =>
      'Ready. Waiting for your opponent to confirm.';

  @override
  String get matchLobbyOpponentReadyConfirm =>
      'Your opponent is already ready. Confirm to start.';

  @override
  String get matchLobbyWaitingBothReady =>
      'Waiting for both players to be ready.';

  @override
  String get matchLobbyTitle => '1 vs 1 Room';

  @override
  String get matchLobbyNotFound => 'Room not found';

  @override
  String get matchLobbyNoLongerAvailable => 'The room is no longer available.';

  @override
  String get matchLobbyHeading => '1 vs 1 Match';

  @override
  String get matchLobbyTopicLabel => 'Topic';

  @override
  String get matchLobbyModeLabel => 'Mode';

  @override
  String get matchLobbyModeFixed => 'Fixed topics';

  @override
  String get matchLobbyModeAi => 'Custom topic';

  @override
  String get matchLobbyTimeLabel => 'Time';

  @override
  String matchLobbySecondsPerQuestion(int seconds) {
    return '${seconds}s per question';
  }

  @override
  String get matchLobbyCodeCopied => 'Code copied';

  @override
  String get matchLobbyWaitingOpponentButton => 'Waiting for opponent';

  @override
  String get matchLobbyWaitingOpponentEllipsis => 'Waiting for opponent...';

  @override
  String get matchLobbyImReady => 'I\'m ready';

  @override
  String get matchLobbyCancelReady => 'Cancel ready';

  @override
  String get matchLobbyPlayer1 => 'Player 1';

  @override
  String get matchLobbyPlayer2 => 'Player 2';

  @override
  String get matchLobbyReadyLabel => 'Ready';

  @override
  String get matchLobbyWaitingLabel => 'Waiting...';

  @override
  String get matchLobbyRoomCodeLabel => 'Room code';

  @override
  String get matchLobbyCopyCodeButton => 'Copy code';

  @override
  String get pvpResultPerfectDraw => 'Perfect draw';

  @override
  String pvpResultWonByPoints(int diff) {
    String _temp0 = intl.Intl.pluralLogic(
      diff,
      locale: localeName,
      other: 'You won by +$diff points',
      one: 'You won by +1 point',
    );
    return '$_temp0';
  }

  @override
  String pvpResultLostByPoints(int diff) {
    String _temp0 = intl.Intl.pluralLogic(
      diff,
      locale: localeName,
      other: 'You lost by $diff points',
      one: 'You lost by 1 point',
    );
    return '$_temp0';
  }

  @override
  String get pvpResultFinalResult => 'Final result';

  @override
  String get pvpResultVs => 'VS';

  @override
  String get pvpResultBefore => 'Before';

  @override
  String get pvpResultNow => 'Now';

  @override
  String pvpResultCurrentStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '🔥 Current streak: $count wins',
      one: '🔥 Current streak: 1 win',
    );
    return '$_temp0';
  }

  @override
  String get matchPlayRematchRequestTitle => 'Rematch request';

  @override
  String matchPlayRematchRequestBody(String name) {
    return '$name wants to play a rematch.';
  }

  @override
  String get matchPlayTitle => '1 vs 1';

  @override
  String get matchPlayNotFound => 'Match not found';

  @override
  String get matchPlayWaitingToStart => 'Waiting for it to start...';

  @override
  String get matchPlayNoQuestions => 'This match has no questions.';

  @override
  String get matchPlayYourScoreLabel => 'Your score';

  @override
  String get matchPlayWaitingFinalResult => 'Waiting for final result...';

  @override
  String get matchPlayOpponentStillAnswering =>
      'Your opponent is still answering questions.';

  @override
  String matchPlayYourScoreLine(int score) {
    return 'Your score: $score';
  }

  @override
  String get matchPlayDrawTitle => 'Draw';

  @override
  String get matchPlayDrawSubtitle => 'Both finished with the same score.';

  @override
  String get matchPlayVictoryTitle => 'You won!';

  @override
  String get matchPlayVictoryRankedSubtitle =>
      'Good match. Your competitive rating was updated.';

  @override
  String get matchPlayVictoryCasualSubtitle =>
      'Good match. You earned a 1 vs 1 win.';

  @override
  String get matchPlayDefeatTitle => 'You lost';

  @override
  String get matchPlayDefeatRankedSubtitle =>
      'So close. Your competitive rating was updated.';

  @override
  String get matchPlayDefeatCasualSubtitle => 'So close. Try a rematch.';

  @override
  String get matchPlayRematch => 'Rematch';

  @override
  String get matchPlaySendingRequest => 'Sending request...';

  @override
  String get matchPlayRequestSent => 'Request sent ✓';

  @override
  String get matchPlayCreatingRematch => 'Creating rematch...';

  @override
  String get matchPlayExit => 'Exit';

  @override
  String get asyncMatchPlayTitle => 'Async Challenge';

  @override
  String get asyncMatchPlayNotFound => 'Challenge not found';

  @override
  String get asyncMatchPlayNoQuestions => 'This challenge has no questions.';

  @override
  String get commonPlayerFallback => 'Player';

  @override
  String get asyncMatchPlayYouFallback => 'You';

  @override
  String get asyncMatchPlayOpponentFallback => 'Opponent';

  @override
  String get asyncMatchPlayCorrectLabel => 'Correct';

  @override
  String get asyncMatchPlayChallengeCompletedTitle => 'Challenge completed';

  @override
  String get asyncMatchPlaySendingResultSubtitle =>
      'Sending your result. Then we\'ll wait for your opponent.';

  @override
  String get asyncMatchPlayAlreadyPlayedTitle =>
      'You already played this challenge';

  @override
  String get asyncMatchPlayCalculatingFinal =>
      'Your result was sent. Calculating final result.';

  @override
  String get asyncMatchPlayWaitingOpponentPlay =>
      'Your result was sent. Waiting for your opponent to play.';

  @override
  String get asyncMatchPlaySendingRematch => 'Sending rematch...';

  @override
  String get asyncMatchPlayConnectionError =>
      'We couldn\'t reach the match. Check your connection and try again.';

  @override
  String get asyncMatchPlayLeaveTitle => 'Leave the challenge?';

  @override
  String get asyncMatchPlayLeaveBody =>
      'The clock keeps running while you\'re away. If you leave now, the question on screen will count as wrong once its time is up.';

  @override
  String get asyncMatchPlayLeaveStay => 'Keep playing';

  @override
  String get asyncMatchPlayLeaveConfirm => 'Leave';

  @override
  String get pvpSeasonTabSeason => 'Season';

  @override
  String get pvpSeasonTabLeaderboard => 'Leaderboard';

  @override
  String get pvpSeasonTabRewards => 'Rewards';

  @override
  String pvpSeasonToNextLeague(int points, String league) {
    return '$points MMR to $league';
  }

  @override
  String get pvpSeasonTopLeague => 'You\'re in the top league';

  @override
  String get pvpSeasonEndsLabel => 'Ends in';

  @override
  String get pvpSeasonRewardLabel => 'Reward';

  @override
  String pvpSeasonLabel(String id) {
    return 'Season: $id';
  }

  @override
  String pvpSeasonEndsIn(String time) {
    return 'Ends in: $time';
  }

  @override
  String pvpSeasonProjectedReward(int coins) {
    return 'Projected reward: +$coins coins';
  }

  @override
  String get pvpSeasonRankedHint =>
      'Ranked uses flexible matchmaking: first it looks near your league, then expands the range so players are not left waiting.';

  @override
  String get pvpSeasonHowItWorksTitle => 'How PvP Seasons work';

  @override
  String get pvpSeasonHowItWorksBullet1 =>
      '• Play Ranked Matches to increase your MMR.';

  @override
  String get pvpSeasonHowItWorksBullet2 =>
      '• Your league is calculated from your current MMR.';

  @override
  String get pvpSeasonHowItWorksBullet3 =>
      '• Leaderboards rank players by MMR.';

  @override
  String get pvpSeasonHowItWorksBullet4 =>
      '• Rewards are based on the best league you reached during the season.';

  @override
  String get pvpSeasonFriendsTab => 'Friends';

  @override
  String get pvpSeasonGlobalTab => 'Global';

  @override
  String get pvpSeasonAllTab => 'All';

  @override
  String pvpSeasonErrorLoadingFriends(String error) {
    return 'Error loading friends leaderboard:\n$error';
  }

  @override
  String get pvpSeasonNoFriendsTitle => 'No friends in leaderboard yet';

  @override
  String get pvpSeasonNoFriendsEmptyHint =>
      'Play Ranked Matches and add friends to compare your PvP rating.';

  @override
  String get pvpSeasonNoFriendsHint =>
      'Add friends to compare your PvP rating with people you know.';

  @override
  String pvpSeasonYouSuffix(String name) {
    return '$name (You)';
  }

  @override
  String pvpSeasonMatchesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches',
      one: '1 match',
    );
    return '$_temp0';
  }

  @override
  String pvpSeasonWinLossDraw(int wins, int losses, int draws) {
    return '$wins W / $losses L / $draws D';
  }

  @override
  String pvpSeasonErrorLoadingLeaderboard(String error) {
    return 'Error loading leaderboard:\n$error';
  }

  @override
  String get pvpSeasonNoRankedPlayers =>
      'No ranked players yet.\nPlay Ranked Match to enter this leaderboard.';

  @override
  String get pvpSeasonRewardsTitle => 'Season Rewards';

  @override
  String get pvpSeasonRewardsSubtitle =>
      'Rewards are based on your best PvP league from each finished season.';

  @override
  String get pvpSeasonCurrentProjectedReward => 'Current projected reward';

  @override
  String pvpSeasonEndsInLine(String time) {
    return 'Season ends in $time';
  }

  @override
  String get pvpSeasonCheckingRewards =>
      'Checking pending PvP season rewards...';

  @override
  String get pvpSeasonCouldNotLoad => 'Could not load rewards';

  @override
  String get pvpSeasonNoRewardYetTitle => 'No reward available yet';

  @override
  String get pvpSeasonNoRewardYetHint =>
      'Play Ranked Matches this season. When the season ends, your PvP reward will appear here.';

  @override
  String pvpSeasonPendingSingle(int count) {
    return '$count pending season reward';
  }

  @override
  String pvpSeasonPendingMultiple(int count) {
    return '$count pending season rewards';
  }

  @override
  String pvpSeasonMorePending(int count) {
    return '+$count more pending season(s)';
  }

  @override
  String pvpSeasonPendingCoins(int coins) {
    return '+$coins coins';
  }

  @override
  String pvpSeasonPendingRewardLine(String season, String league, int rating) {
    return '$season • $league • best $rating MMR';
  }

  @override
  String get pvpSeasonClaiming => 'Claiming...';

  @override
  String get pvpSeasonClaimAllButton => 'Claim all rewards';

  @override
  String get pvpSeasonNoPendingRewards =>
      'No pending PvP season rewards available.';

  @override
  String pvpSeasonClaimedRewards(int count, int coins) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Claimed $count PvP season rewards: +$coins coins!',
      one: 'Claimed 1 PvP season reward: +$coins coins!',
    );
    return '$_temp0';
  }

  @override
  String get dailyResultComplete => 'Daily Challenge Complete!';

  @override
  String get dailyResultCorrectAnswers => 'Correct answers';

  @override
  String get dailyResultTotalAnswered => 'Total answered';

  @override
  String get dailyResultCoinsEarned => 'Coins earned';

  @override
  String get dailyResultStreakLabel => 'Daily streak';

  @override
  String dailyResultDaysValue(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get dailyResultStreakBonus => 'Streak bonus';

  @override
  String get dailyResultAlreadyPlayed =>
      'You already played today. Coins were not awarded again.';

  @override
  String get dailyResultBackHome => 'Back to Home';

  @override
  String get dailyReminderTitle => '🔥 Daily Challenge ready!';

  @override
  String get dailyReminderBody => 'Play today and keep your streak alive.';

  @override
  String get soloPerfectBadge => 'PERFECT!';

  @override
  String dailyResultNextChallengeIn(String time) {
    return 'Next challenge in $time';
  }

  @override
  String get dailyResultViewLeaderboard => 'View today\'s ranking';

  @override
  String get weeklyRewardsTitle => 'Weekly Rewards';

  @override
  String get weeklyRewardsNoPending => 'No pending weekly rewards.';

  @override
  String weeklyRewardsClaimed(int count, int coins) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Claimed $count rewards: +$coins coins!',
      one: 'Claimed 1 reward: +$coins coins!',
    );
    return '$_temp0';
  }

  @override
  String get weeklyRewardsChecking => 'Checking pending weekly rewards...';

  @override
  String get weeklyRewardsNoPendingTitle => 'No pending weekly rewards';

  @override
  String get weeklyRewardsKeepPlayingHint =>
      'Keep playing Weekly Challenge to earn weekly rewards.';

  @override
  String weeklyRewardsPendingSingle(int count) {
    return '$count pending reward';
  }

  @override
  String weeklyRewardsPendingMultiple(int count) {
    return '$count pending rewards';
  }

  @override
  String weeklyRewardsTotalAvailable(int coins) {
    return 'Total available: +$coins coins';
  }

  @override
  String weeklyRewardsMiniTile(
      String seasonId, String leagueName, int rank, String message) {
    return '$seasonId • $leagueName • Rank #$rank • $message';
  }

  @override
  String get weeklyRewardsHistoryTitle => 'Weekly rewards history';

  @override
  String get weeklyRewardsNoHistory => 'No weekly rewards claimed yet.';

  @override
  String weeklyRewardsHistoryTitleLine(String seasonId, String leagueName) {
    return '$seasonId • $leagueName';
  }

  @override
  String weekOfLabel(String date) {
    return 'Week of $date';
  }

  @override
  String pvpLeagueRatingFrom(int min) {
    return '$min+ MMR';
  }

  @override
  String weeklyRewardsHistorySubtitle(int rank, int score, String message) {
    return 'Rank #$rank • Score $score • $message';
  }

  @override
  String get weeklyRewardsLeagueFallback => 'League';

  @override
  String get weeklyRewardsMessageFallback => 'Weekly reward claimed';

  @override
  String weeklyRewardsErrorLoadingHistory(String error) {
    return 'Error loading history:\n$error';
  }

  @override
  String get dailyLeaderboardTitle => 'Daily Leaderboard';

  @override
  String dailyLeaderboardErrorLoading(String error) {
    return 'Error loading leaderboard:\n$error';
  }

  @override
  String get dailyLeaderboardNoData => 'No leaderboard data available.';

  @override
  String get dailyLeaderboardNoScoresYet =>
      'No scores yet today.\nPlay the Daily Challenge first!';

  @override
  String get dailyLeaderboardRankingTitle => 'Ranking';

  @override
  String dailyLeaderboardPtsSuffix(int score) {
    return '$score pts';
  }

  @override
  String dailyLeaderboardNameWithYou(String name) {
    return '$name  (You)';
  }

  @override
  String dailyLeaderboardCorrectStreakLine(int correct, int total, int streak) {
    return 'Correct: $correct / $total  •  Streak: $streak';
  }

  @override
  String get dailyLeaderboardScoreLabel => 'Score';

  @override
  String get dailyChallengeCoinsPopup => '+5 Coins 🎉';

  @override
  String get dailyChallengeLeaveTitle => 'Leave the Daily Challenge?';

  @override
  String get dailyChallengeLeaveBody =>
      'The clock keeps running while you\'re away. Your answers are kept, but the time you spend away doesn\'t come back.';

  @override
  String get dailyChallengeNoQuestions => 'No questions available';

  @override
  String get dailyChallengeTimeLabel => 'Time';

  @override
  String dailyChallengeDifficultyLine(String level) {
    return 'Difficulty: $level';
  }

  @override
  String dailyChallengeAnsweredCount(int count) {
    return 'Answered: $count';
  }

  @override
  String get dailyChallengeCompletedTitle => 'Daily completed!';

  @override
  String get dailyChallengeSavingResults => 'Saving your results...';

  @override
  String get weeklyTopicScreenTitle => 'Weekly Topic';

  @override
  String weeklyTopicCoinsClaimed(int coins) {
    return '+$coins coins claimed!';
  }

  @override
  String get weeklyTopicRewardUnavailable =>
      'Reward already claimed or not available yet.';

  @override
  String get weeklyTopicNoExclusiveReward =>
      'No exclusive reward configured for this week.';

  @override
  String weeklyTopicAvatarUnlocked(String emoji, String name) {
    return '$emoji $name unlocked!';
  }

  @override
  String get weeklyTopicFeaturedBadge => 'Weekly Featured Topic';

  @override
  String get weeklyTopicProgressTitle => 'Progress';

  @override
  String get weeklyTopicRewardsTitle => 'Rewards';

  @override
  String get weeklyTopicCoinRewardClaimed => 'Coin reward claimed';

  @override
  String get weeklyTopicExclusiveClaimed => 'Exclusive reward claimed.';

  @override
  String get weeklyTopicExclusiveReady => 'Exclusive reward ready to claim.';

  @override
  String get weeklyTopicExclusiveClaimedButton => 'Exclusive reward claimed';

  @override
  String get weeklyTopicCategoryMissing => 'Weekly Topic category is missing.';

  @override
  String get weeklyTopicPlayButton => 'Play Weekly Topic';

  @override
  String weeklyTopicCorrectAnswersProgress(int correct, int total) {
    return '$correct / $total correct answers';
  }

  @override
  String weeklyTopicCoinRewardDescription(int threshold, int coins) {
    return '$threshold correct answers: +$coins coins';
  }

  @override
  String get weeklyTopicClaimCoinReward => 'Claim coin reward';

  @override
  String weeklyTopicCompletionRewardDescription(
      int threshold, String emoji, String name) {
    return '$threshold correct answers: $emoji $name';
  }

  @override
  String get weeklyTopicClaimCompletionReward => 'Claim exclusive reward';

  @override
  String weeklyTopicExclusiveLockedRounds(int threshold) {
    return 'Get $threshold correct answers to unlock this reward.';
  }

  @override
  String get weeklyTopicRoundResultTitle => 'Round complete';

  @override
  String weeklyTopicRoundResultBody(int correct, int total) {
    return 'You answered $correct out of $total questions correctly.';
  }

  @override
  String get weeklyTopicRoundResultButton => 'Continue';

  @override
  String weeklyTopicRoundQuestionCount(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String playCorrectCount(int correct) {
    return 'Correct: $correct';
  }

  @override
  String get weeklyLeagueScreenTitle => 'Weekly Challenge';

  @override
  String weeklyLeagueErrorLoading(String error) {
    return 'Error loading weekly challenge:\n$error';
  }

  @override
  String get weeklyLeagueNoScoresYet =>
      'No weekly scores yet.\nPlay a Daily Challenge to enter this weekly ranking.';

  @override
  String get weeklyLeagueRankingTitle => 'Weekly Ranking';

  @override
  String weeklyLeagueTierSuffix(String name) {
    return '$name Tier';
  }

  @override
  String weeklyLeagueScoreLabel(int score) {
    return 'Weekly Score: $score';
  }

  @override
  String get weeklyLeagueDecayNote =>
      'Your score drops 25% each week. Play 3 Daily Challenges a week to earn your league\'s full reward.';

  @override
  String weeklyLeagueResetIn(String time) {
    return 'Weekly reset in $time';
  }

  @override
  String get weeklyLeagueRewardHistoryButton => 'Reward history';

  @override
  String get weeklyLeaguePendingSeasonRewards => 'Pending weekly rewards';

  @override
  String get weeklyLeagueOpenToSeeDetails =>
      'Open Weekly Rewards to see exact rank and coins.';

  @override
  String get weeklyLeagueViewDetails => 'View details';

  @override
  String get weeklyLeagueClaim => 'Claim';

  @override
  String get weeklyLeagueWeeklyRewardsTitle => 'Weekly Rewards';

  @override
  String weeklyLeagueTop1Reward(int coins) {
    return 'Top 1: $coins coins + promotion bonus';
  }

  @override
  String weeklyLeagueTop3Reward(int coins) {
    return 'Top 2-3: $coins coins';
  }

  @override
  String weeklyLeagueTop10Reward(int coins) {
    return 'Top 10: $coins coins';
  }

  @override
  String get weeklyLeagueResetHint =>
      'At the end of the week, rankings reset and rewards become claimable.';

  @override
  String weeklyLeagueLevelStreak(int level, int streak) {
    return 'Level $level  •  Streak $streak';
  }

  @override
  String get weeklyLeagueWeeklyLabel => 'Weekly';

  @override
  String weeklyLeagueClaimedRewards(int count, int coins) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Claimed $count rewards: +$coins coins!',
      one: 'Claimed 1 reward: +$coins coins!',
    );
    return '$_temp0';
  }

  @override
  String get authGateConnectionError =>
      'We couldn\'t reach TriviaIA. Check your connection and try again.';

  @override
  String get achievementsTitle => 'Achievements';

  @override
  String achievementsRewardClaimed(int coins, int xp) {
    return '🎉 Reward claimed: +$coins coins, +$xp XP';
  }

  @override
  String achievementsErrorLoading(String error) {
    return 'Error loading achievements:\n$error';
  }

  @override
  String get achievementsProgressTitle => 'Achievements Progress';

  @override
  String achievementsCompletedCount(int completed, int total) {
    return '$completed / $total completed';
  }

  @override
  String get achievementsClaimed => 'Claimed';

  @override
  String get achievementsClaimReward => 'Claim Reward';

  @override
  String get achievementsInProgress => 'In progress';

  @override
  String achievementsCoinsPill(int coins) {
    return '+$coins coins';
  }

  @override
  String get aiTopicsStatusReady => 'Ready';

  @override
  String get aiTopicsStatusFailed => 'Failed';

  @override
  String get aiTopicsStatusDeleted => 'Deleted';

  @override
  String get aiTopicsStatusInvalid => 'Needs repair';

  @override
  String get aiTopicsStatusBlocked => 'Blocked';

  @override
  String get aiTopicsStatusPreparing => 'Preparing';

  @override
  String get aiTopicsTitle => 'Custom Topics';

  @override
  String get aiTopicsCreateTopic => 'Create Topic';

  @override
  String aiTopicsErrorLoading(String error) {
    return 'Error loading your topics:\n$error';
  }

  @override
  String get aiTopicsUntitled => 'Untitled topic';

  @override
  String get aiTopicsDeleteTitle => 'Delete topic?';

  @override
  String aiTopicsDeleteBody(String title) {
    return 'Do you want to remove \"$title\" from your custom topics?';
  }

  @override
  String get aiTopicsCancel => 'Cancel';

  @override
  String get aiTopicsDelete => 'Delete';

  @override
  String aiTopicsLevelsQuestions(int levels, int questions) {
    return '$levels levels • $questions questions';
  }

  @override
  String get aiTopicsUnavailableSubtitle =>
      'This topic couldn\'t be generated. Swipe to delete it and get your cost back.';

  @override
  String get aiTopicsFree => 'Free';

  @override
  String aiTopicsCoinsCost(int cost) {
    return '$cost coins';
  }

  @override
  String get aiTopicsExpandMenuItem => 'Expand topic (+10 levels)';

  @override
  String get aiTopicsRegenerateMenuItemPlain => 'Add more questions';

  @override
  String get aiTopicsRegenerateAllFull =>
      'You have already added the maximum number of questions to this topic.';

  @override
  String get aiTopicsRegenerateDialogTitle => 'Add more questions';

  @override
  String aiTopicsRegenerateDialogBody(String title, int cost, int coins) {
    return 'This generates new questions for \"$title\" and adds them to the ones it already has, so replaying each level gives you different questions.\n\nCost: $cost coins\nYou have: $coins coins';
  }

  @override
  String get aiTopicsRegenerateSuccess => 'Questions added';

  @override
  String get aiTopicsExpandDialogTitle => 'Expand topic';

  @override
  String aiTopicsExpandDialogBody(String title, int cost, int coins) {
    return 'Adds 10 more levels to \"$title\".\n\nCost: $cost coins\nYou have: $coins coins';
  }

  @override
  String get aiTopicsExpandSuccess => 'Topic expanded';

  @override
  String get aiTopicsConfirm => 'Confirm';

  @override
  String get aiTopicsEmptyTitle => 'Create your own trivia topic';

  @override
  String get aiTopicsEmptySubtitle =>
      'Pick any topic you like and we\'ll put together a trivia just for you.';

  @override
  String get aiTopicsEmptyButton => 'Create Custom Topic';

  @override
  String get createAiTopicEnterTopic => 'Enter a topic';

  @override
  String get createAiTopicCreated => 'Topic created';

  @override
  String get createAiTopicSubtitle => 'Create your own trivia category';

  @override
  String get createAiTopicExamplesLabel => 'Examples:';

  @override
  String get createAiTopicExamplesList =>
      '• Formula 1\n• Harry Potter\n• Marvel Movies\n• Ancient Egypt\n• Space Exploration';

  @override
  String get createAiTopicFieldLabel => 'Topic';

  @override
  String get createAiTopicFieldHint => 'Example: Formula 1';

  @override
  String createAiTopicYouHaveCoins(int coins) {
    return 'You have $coins coins';
  }

  @override
  String get createAiTopicFirstFree => '🎉 Your first topic is free';

  @override
  String createAiTopicCosts(int cost) {
    return 'This topic costs $cost coins';
  }

  @override
  String createAiTopicMissingCoins(int amount) {
    String _temp0 = intl.Intl.pluralLogic(
      amount,
      locale: localeName,
      other: 'You\'re missing $amount coins',
      one: 'You\'re missing 1 coin',
    );
    return '$_temp0';
  }

  @override
  String get createAiTopicIncludesHint =>
      'Includes 10 levels with 10 questions each, prepared gradually as you play.';

  @override
  String get createAiTopicCreatingButton => 'Creating...';

  @override
  String get createAiTopicPopularSectionTitle => 'Popular Topics';

  @override
  String get createAiTopicPopularSectionHint =>
      'Pick a topic other players already created and save coins';

  @override
  String createAiTopicPopularUsedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Used $count times',
      one: 'Used once',
    );
    return '$_temp0';
  }

  @override
  String createAiTopicPopularCostLabel(int cost) {
    return '$cost coins';
  }

  @override
  String get createAiTopicPopularSelectedHint =>
      '🔥 Popular topic selected: discounted cost';

  @override
  String get createAiTopicExistingSelectedHint =>
      '🏷️ Existing topic: discounted cost';

  @override
  String get createAiTopicPopularBadgeTooltip => 'Popular topic';

  @override
  String get createAiTopicExistingBadgeTooltip => 'Existing topic, discounted';

  @override
  String get createAiTopicNewBadgeTooltip =>
      'New topic, we\'ll prepare it for you';

  @override
  String get createAiTopicFreeLabel => 'Free';

  @override
  String get homeLivesLabel => 'Lives';

  @override
  String homeResumeTitle(String name) {
    return 'Keep going in $name';
  }

  @override
  String homeResumeSubtitle(int level) {
    return 'Your next challenge: level $level';
  }

  @override
  String homeResumeAction(int level) {
    return 'Play level $level';
  }

  @override
  String get homeRetryTitle => 'Try again';

  @override
  String homeRetrySubtitle(String name, int level, int correct, int total) {
    return '$name · Level $level: $correct/$total correct';
  }

  @override
  String get homeDailySubtitle => 'Beat the clock: answer as many as you can';

  @override
  String get homePlayAction => 'Play';

  @override
  String get homeFindRivalTitle => 'Find a rival';

  @override
  String get homeFindRivalSubtitle => 'Live or turn-based 1v1 matches';

  @override
  String homeFreeTopicPasses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count free topics',
      one: '1 free topic',
    );
    return '$_temp0';
  }

  @override
  String soloCategoryLevels(int passed, int total) {
    return '$passed/$total levels';
  }

  @override
  String get dailyAnswerSendFailed =>
      'Your answer didn\'t go through. Tap it again.';

  @override
  String get homeLivesUnavailable => 'Couldn\'t load your lives.';

  @override
  String get createAiTopicSearchingButton => 'Searching similar topics...';

  @override
  String get createAiTopicSuggestingButton => 'Finding suggestions...';

  @override
  String get createAiTopicBlockedMessage =>
      'Couldn\'t generate that topic. Try another title.';

  @override
  String get createAiTopicMatchesFoundTitle => 'We found similar topics';

  @override
  String get createAiTopicMatchesFoundHint =>
      'Pick one to play it instantly, or create yours as a new topic.';

  @override
  String get createAiTopicNoneOfTheseButton =>
      'None of these, create a new topic';

  @override
  String get createAiTopicBackButton => 'Back';

  @override
  String get createAiTopicAiSuggestionsTitle => 'Suggestions for you';

  @override
  String get createAiTopicAiSuggestionsHint =>
      'Pick one of these to create your topic — this avoids typos or topics too vague to generate good questions from.';

  @override
  String get createAiTopicSuggestionsUnavailableTitle =>
      'We couldn\'t suggest topics';

  @override
  String get createAiTopicSuggestionsUnavailableHint =>
      'You can create your topic exactly as you wrote it, or try suggestions again.';

  @override
  String get createAiTopicRetrySuggestionsButton => 'Retry suggestions';

  @override
  String get coinShopTitle => 'Buy coins';

  @override
  String get storeTabTitle => 'Store';

  @override
  String coinShopPurchaseSuccess(int coins) {
    return '+$coins coins';
  }

  @override
  String get coinShopPurchaseFailed => 'The purchase didn\'t complete.';

  @override
  String get coinShopPurchaseCanceled => 'Purchase canceled.';

  @override
  String get coinShopUnavailableTitle => 'Store unavailable';

  @override
  String get coinShopUnavailableBody =>
      'We couldn\'t reach your phone\'s store. Please try again later.';

  @override
  String get coinShopPurchasePending =>
      'Your payment is pending. You\'ll get the coins once it clears.';

  @override
  String coinShopCoinsAmount(int coins) {
    return '$coins coins';
  }

  @override
  String get coinShopBuyButton => 'Buy';

  @override
  String get coinShopCoinsSectionTitle => 'Coins';

  @override
  String get lifeShopHint =>
      'They refill on their own over time, or top one up right now.';

  @override
  String get lifeShopBuyOne => '+1 life';

  @override
  String get dailyGiftTitle => '🎁 Daily gift';

  @override
  String get dailyGiftDetail =>
      'For coming by today. Come back tomorrow for another!';

  @override
  String dailyGiftStreakBonus(int gift, int bonus, int days) {
    return '$gift for coming by today + $bonus for your $days-day streak';
  }

  @override
  String get levelUpTitle => 'You levelled up!';

  @override
  String levelUpLabel(int level) {
    return 'Level $level';
  }

  @override
  String get leagueUpTitle => 'You moved up a league!';

  @override
  String leagueUpRank(int rank) {
    return 'You\'re in place $rank of your league';
  }

  @override
  String get pvpLeagueUpTitle => 'You moved up a PvP league!';

  @override
  String pvpLeagueUpDetail(int rating) {
    return '$rating MMR';
  }

  @override
  String get rankUpTitle => 'You climbed the ranking!';

  @override
  String rankUpLabel(int rank) {
    return 'Place $rank';
  }

  @override
  String rankUpFrom(int previous) {
    return 'You were in place $previous';
  }

  @override
  String get rankUpFirst => 'Your first place this week';

  @override
  String get purchaseDoneTitle => 'Purchase complete!';

  @override
  String purchaseStarterDetail(int freezes) {
    return '+$freezes streak protectors';
  }

  @override
  String get purchaseStreakFreezeLabel => '+1 streak protector';

  @override
  String get purchaseStreakFreezeDetail =>
      'Your streak survives a day without playing';

  @override
  String get purchaseThemeDetail => 'Theme unlocked';

  @override
  String sharePvpWin(int mine, int theirs, String opponent) {
    return 'I beat $opponent $mine to $theirs on TriviaIA! Who\'s next?';
  }

  @override
  String sharePvpDraw(int mine, int theirs, String opponent) {
    return 'I drew $mine all with $opponent on TriviaIA. Who breaks the tie?';
  }

  @override
  String sharePvpLoss(String opponent, int theirs, int mine) {
    return '$opponent beat me $theirs to $mine on TriviaIA. I want a rematch!';
  }

  @override
  String shareTopicHalf(String topic) {
    return 'I\'m halfway through my topic \"$topic\" on TriviaIA!';
  }

  @override
  String shareTopicComplete(int levels, String topic) {
    return 'I finished all $levels levels of my topic \"$topic\" on TriviaIA!';
  }

  @override
  String get shareMilestone => 'Share my achievement';

  @override
  String get aiTopicReminderTitle => 'Your topic is waiting';

  @override
  String aiTopicReminderBody(int levels, String topic) {
    String _temp0 = intl.Intl.pluralLogic(
      levels,
      locale: localeName,
      other: 'You have $levels levels left of \"$topic\".',
      one: 'You have 1 level left of \"$topic\".',
    );
    return '$_temp0';
  }

  @override
  String get aiTopicCompleteTitle => 'You finished this topic!';

  @override
  String get aiTopicCompleteBody =>
      'Extend it with 10 new levels and keep playing.';

  @override
  String get offlineTitle => 'No connection';

  @override
  String get offlineBody =>
      'Until you\'re back online you can only play practice rounds. They cost no lives and give no coins, experience or level progress.';

  @override
  String get offlineAutoReturn =>
      'When the connection is back, the game picks up where you left it.';

  @override
  String get offlinePractise => 'Play a practice round';

  @override
  String get offlineNoPack =>
      'There are no practice questions on this phone yet. They download by themselves the next time you open TriviaIA with a connection.';

  @override
  String get practiceTitle => 'Practice';

  @override
  String get practiceBadge => 'PRACTICE ROUND';

  @override
  String get practiceResultTitle => 'Round finished';

  @override
  String practiceResultScore(int correct, int total) {
    return '$correct of $total correct';
  }

  @override
  String get practiceResultNote =>
      'Practice gives no coins, experience or progress.';

  @override
  String get practiceAgain => 'Another round';

  @override
  String get practiceExit => 'Leave';

  @override
  String get practiceBackOnline => 'You\'re back online.';

  @override
  String get practiceBackToGame => 'Back to the game';

  @override
  String get licensesIntro =>
      'TriviaIA is built with open-source software and fonts. Thanks to the people who make and maintain them.';

  @override
  String licensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licenses',
      one: '1 license',
    );
    return '$_temp0';
  }

  @override
  String get coinsEarnedTitle => 'You earned';

  @override
  String get coinPackBestValue => 'BEST VALUE';

  @override
  String coinPackBonus(int percent) {
    return '+$percent%';
  }

  @override
  String coinPackAiTopics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enough for $count AI topics',
      one: 'Enough for 1 AI topic',
    );
    return '$_temp0';
  }

  @override
  String get starterPackTitle => 'Starter pack';

  @override
  String get starterPackOnce => 'ONE-TIME OFFER';

  @override
  String starterPackContents(int coins, int freezes) {
    return '$coins coins + $freezes streak protectors';
  }

  @override
  String starterPackBuy(String price) {
    return 'Buy for $price';
  }

  @override
  String starterPackPurchaseSuccess(int coins, int freezes) {
    return 'Starter pack! +$coins coins and +$freezes streak protectors';
  }

  @override
  String get shareResult => 'Share result';

  @override
  String shareLevelMessage(int correct, int total, String topic) {
    return 'I got $correct of $total right on $topic in TriviaIA 🧠 Can you beat me?';
  }

  @override
  String shareLevelMessageNoTopic(int correct, int total) {
    return 'I got $correct of $total right in TriviaIA 🧠 Can you beat me?';
  }

  @override
  String leagueGoalPass(int points, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points points to pass $name',
      one: '1 point to pass $name',
    );
    return '$_temp0';
  }

  @override
  String leagueGoalFirstLead(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'You\'re first, $points points ahead',
      one: 'You\'re first, 1 point ahead',
    );
    return '$_temp0';
  }

  @override
  String get leagueGoalFirstTied =>
      'You\'re first, but tied. One more challenge pulls you clear.';

  @override
  String get leagueGoalFirstAlone =>
      'You\'re first. Keep scoring so nobody catches you.';

  @override
  String get notificationsViewLeague => 'View the league';

  @override
  String get streakFreezeTitle => 'Streak protector';

  @override
  String streakFreezeHeld(int held, int max) {
    return 'You have $held of $max';
  }

  @override
  String get streakFreezeHint =>
      'If you miss a day of the Daily Challenge, a protector is spent on its own and your streak carries on.';

  @override
  String get streakFreezeFull =>
      'You hold the most allowed. They are spent on their own on a day you miss the Daily Challenge.';

  @override
  String get streakFreezeBought => '🛡️ Streak protector bought';

  @override
  String streakFreezeUsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '🛡️ $count protectors saved your streak',
      one: '🛡️ A protector saved your streak',
    );
    return '$_temp0';
  }

  @override
  String get missionsTitle => 'Today\'s missions';

  @override
  String missionCorrect(int count) {
    return 'Get $count answers right';
  }

  @override
  String missionSoloLevels(int count) {
    return 'Complete $count levels';
  }

  @override
  String get missionPlayDaily => 'Play the Daily Challenge';

  @override
  String get missionWeeklyRound => 'Play a Weekly Topic round';

  @override
  String missionStreakLevel(int count) {
    return 'Get $count answers right in a row in a level';
  }

  @override
  String missionGreatLevel(int percent) {
    return 'Finish a level with $percent% or more right';
  }

  @override
  String get missionsOpenChest => 'Open the chest';

  @override
  String missionsChestHint(int coins, int xp) {
    return 'Complete all three and open the chest: +$coins coins and +$xp XP.';
  }

  @override
  String get missionsChestOpened => 'Chest opened! New missions tomorrow.';

  @override
  String missionsChestReward(int coins, int xp) {
    return '🎁 Chest opened: +$coins coins and +$xp XP';
  }

  @override
  String answerStreakMilestone(int streak) {
    return '🔥 $streak in a row!';
  }

  @override
  String answerStreakBonusNote(int streak, int xp) {
    return '🔥 $streak right in a row: +$xp XP included';
  }

  @override
  String adWatchForLives(int lives) {
    return 'Watch an ad: +$lives lives';
  }

  @override
  String get adFreeCoinsTitle => 'Free coins';

  @override
  String adFreeCoinsSubtitle(int coins, int left) {
    return '+$coins coins per ad · $left left today';
  }

  @override
  String get adWatchShort => 'Watch ad';

  @override
  String get adRewardOnItsWay =>
      '🎁 Done! Your reward arrives in a few seconds.';

  @override
  String get adUnavailable => 'No ads available right now. Try again later.';

  @override
  String get adCapReached =>
      'You\'ve used today\'s ads. They\'re back tomorrow.';

  @override
  String get themeShopSectionTitle => 'Themes';

  @override
  String get themeShopSectionSubtitle => 'Change how the whole game looks.';

  @override
  String get themeShopEquip => 'Use';

  @override
  String get themeShopEquipped => 'In use';

  @override
  String themeShopPriceButton(int coins) {
    return '$coins';
  }

  @override
  String get themeShopNotEnoughCoins => 'Not enough coins for this theme.';

  @override
  String themeShopConfirmTitle(String theme) {
    return 'Buy $theme?';
  }

  @override
  String themeShopConfirmBody(int price, int coins) {
    return 'It costs $price coins. You have $coins.';
  }

  @override
  String get themeShopConfirmBuy => 'Buy';

  @override
  String themeShopPurchased(String theme) {
    return '$theme unlocked!';
  }

  @override
  String get themeNameDefault => 'Classic';

  @override
  String get themeDescriptionDefault => 'TriviaIA\'s original look.';

  @override
  String get themeNamePlayful => 'Playful';

  @override
  String get themeDescriptionPlayful =>
      'Bold outlines and solid shadows — everything feels like a game piece.';

  @override
  String get themeNameOcean => 'Ocean';

  @override
  String get themeDescriptionOcean => 'Teal and coral on a cool background.';

  @override
  String get themeNameSunset => 'Sunset';

  @override
  String get themeDescriptionSunset => 'Rose and orange on a warm background.';

  @override
  String get themeNameForest => 'Forest';

  @override
  String get themeDescriptionForest => 'Green and gold on a soft background.';

  @override
  String get themeNameNight => 'Night';

  @override
  String get themeDescriptionNight =>
      'A dark background with the usual colors, for playing at night without the glare.';

  @override
  String get themeNameSpace => 'Space';

  @override
  String get themeDescriptionSpace =>
      'A starry sky behind every screen, space icons and panels with a neon glow.';

  @override
  String get themeNameVintage => 'Vintage';

  @override
  String get themeDescriptionVintage =>
      'Aged paper, sepia ink and old-press headlines.';

  @override
  String get themeNameApocalypse => 'Apocalypse';

  @override
  String get themeDescriptionApocalypse =>
      'Cracked concrete, rust and stencilled lettering. Icons for surviving the end of the world.';

  @override
  String get themeNameCyberpunk => 'Cyberpunk';

  @override
  String get themeDescriptionCyberpunk =>
      'Neon over a city at night, glitching panels and a futuristic display face.';

  @override
  String get themeNameSteampunk => 'Steampunk';

  @override
  String get themeDescriptionSteampunk =>
      'Brass, copper and gears, with riveted plates and the engraved lettering of a Victorian workshop.';

  @override
  String get themeNameChristmas => 'Christmas';

  @override
  String get themeDescriptionChristmas =>
      'Snow falling on a night among the pines, in red, gold and green, with Christmas icons.';

  @override
  String get themeNameSketch => 'Sketch';

  @override
  String get themeDescriptionSketch =>
      'The whole game in black and white, as if drawn in pencil in a sketchbook.';

  @override
  String get themePreviewButton => 'Preview';

  @override
  String get themePreviewIntro => 'This is how the game looks with this theme.';

  @override
  String get themePreviewLevel => 'Level 3 · Astronomy';

  @override
  String get themePreviewQuestion => 'Which planet is known as the Red Planet?';

  @override
  String get themePreviewAnswerVenus => 'Venus';

  @override
  String get themePreviewAnswerMars => 'Mars';

  @override
  String get themePreviewAnswerJupiter => 'Jupiter';

  @override
  String get themePreviewAnswerSaturn => 'Saturn';

  @override
  String get themePreviewNext => 'Next';

  @override
  String get themePreviewClose => 'Close';

  @override
  String get notificationsChallengeDeclined => 'Challenge declined';

  @override
  String get notificationsFriendRequestAccepted => 'Request accepted';

  @override
  String get notificationsFriendRequestRejected => 'Request declined';

  @override
  String get notificationsContinue => 'Continue';

  @override
  String get notificationsViewResult => 'View result';

  @override
  String get notificationsView => 'View';

  @override
  String get notificationsOpen => 'Open';

  @override
  String get notificationsOpenLobby => 'Open lobby';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsReadAll => 'Read all';

  @override
  String notificationsErrorLoading(String error) {
    return 'Error loading notifications:\n$error';
  }

  @override
  String get notificationsFallbackTitle => 'Notification';

  @override
  String notificationsChallengerPrefix(String name) {
    return '👤 $name';
  }

  @override
  String notificationsCategoryLine(String category) {
    return '🎯 Category: $category';
  }

  @override
  String notificationsQuestionsLine(String count) {
    return '❓ Questions: $count';
  }

  @override
  String notificationsTimeLine(String seconds) {
    return '⏱ Time: $seconds sec';
  }

  @override
  String get notificationsEmptyState => 'No notifications yet.';

  @override
  String get presenceStatusOnline => 'Online';

  @override
  String get presenceStatusInMatch => 'In match';

  @override
  String get presenceStatusSearching => 'Searching match';

  @override
  String get friendsOfflineLabel => 'Offline';

  @override
  String get friendsLastSeenJustNow => 'Last seen just now';

  @override
  String friendsLastSeenMinutes(int minutes) {
    return 'Last seen ${minutes}m ago';
  }

  @override
  String friendsLastSeenHours(int hours) {
    return 'Last seen ${hours}h ago';
  }

  @override
  String get friendsEnterUsername => 'Enter a username to search.';

  @override
  String get friendsRequestSent => 'Request sent';

  @override
  String get friendsActionCompleted => 'Action completed';

  @override
  String get friendsTitle => 'Friends';

  @override
  String get friendsSearchTab => 'Search';

  @override
  String get friendsFriendsTab => 'Friends';

  @override
  String get friendsSentTab => 'Sent';

  @override
  String get friendsReceivedTab => 'Received';

  @override
  String get friendsUsernameLabel => 'Username';

  @override
  String get friendsNoPlayersFound => 'No players found with that username.';

  @override
  String friendsErrorLoadingFriends(String error) {
    return 'Error loading friends:\n$error';
  }

  @override
  String get friendsLoadingFriends => 'Loading friends...';

  @override
  String get friendsNoFriendsYet => 'You don\'t have any friends added yet.';

  @override
  String get friendsChallengeLaterHint => 'They\'ll play when online';

  @override
  String friendsTodayScore(int score) {
    return 'Today: $score pts';
  }

  @override
  String get friendsNotPlayedToday => 'Hasn\'t played today';

  @override
  String friendsErrorLoadingSent(String error) {
    return 'Error loading sent requests:\n$error';
  }

  @override
  String get friendsLoadingSent => 'Loading sent requests...';

  @override
  String get friendsNoSentRequests => 'You have no pending sent requests.';

  @override
  String get friendsPending => 'Pending';

  @override
  String get friendsSentStatus => 'Sent';

  @override
  String friendsErrorLoadingReceived(String error) {
    return 'Error loading requests:\n$error';
  }

  @override
  String get friendsLoadingReceived => 'Loading requests...';

  @override
  String get friendsNoReceivedRequests =>
      'You don\'t have any pending requests.';

  @override
  String get friendsWantsToAddYou => 'Wants to add you';

  @override
  String get friendsReject => 'Reject';

  @override
  String get friendsAccept => 'Accept';

  @override
  String get friendsAlreadyFriend => 'Already your friend';

  @override
  String get friendsWantsToAddYouTile => 'Wants to add you';

  @override
  String get friendsPlayerFound => 'Player found';

  @override
  String get friendsAddButton => 'Add';

  @override
  String get onboardingWelcomeTitle => 'Welcome to TriviaIA!';

  @override
  String get onboardingWelcomeBody =>
      'Answer trivia questions, compete against other players, and level up every day.';

  @override
  String get onboardingLivesTitle => 'Your lives';

  @override
  String get onboardingLivesBody =>
      'You have 10 lives. Each one refills on its own every 3 minutes, or you can buy it instantly with coins if you don\'t want to wait.';

  @override
  String get onboardingCoinsTitle => 'Coins and daily streak';

  @override
  String get onboardingCoinsBody =>
      'Earn coins and XP by playing. Come back every day to the Daily Challenge to keep your streak and earn extra rewards.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingPlayFirstDaily => 'Play my first Daily Challenge';

  @override
  String get spotlightGotIt => 'Got it';

  @override
  String navTourTapPrompt(String tab) {
    return 'Tap $tab to open this section';
  }

  @override
  String navTourProgress(int step, int total) {
    return '$step of $total';
  }

  @override
  String get navTourNext => 'Next';

  @override
  String get navTourDone => 'Let\'s play!';

  @override
  String get navTourSkip => 'Skip tour';

  @override
  String get navTourHomeName => 'Home';

  @override
  String get navTourHomeTitle => 'Home: your very own topic';

  @override
  String get navTourHomeBody =>
      'This is what makes TriviaIA unique: ✨ Custom Topics. Type any topic — your favorite show, your team, your field — and we build a trivia just for you. Your first topic is free! You\'ll also find the Daily Challenge here: 2 minutes, once a day.';

  @override
  String get navTourSoloTitle => 'Solo: levels by category';

  @override
  String get navTourSoloBody =>
      'Play levels in Movies, History, Sports and many more categories. Every level you pass unlocks the next one and earns you coins and XP. Wrong answers cost you lives, which refill on their own over time.';

  @override
  String get navTourPvpTitle => 'PvP: duels against other players';

  @override
  String get navTourPvpBody =>
      'Take on other players live or turn by turn. Every win raises your rating and moves you up to higher leagues, with better rewards.';

  @override
  String get navTourFriendsTitle => 'Friends: challenge them!';

  @override
  String get navTourFriendsBody =>
      'Find your friends by username, add them and challenge them to a trivia duel. If they\'re offline, you play turn by turn whenever they can. Show them who knows more!';

  @override
  String get navTourStoreTitle => 'Store: your coins';

  @override
  String get navTourStoreBody =>
      'Everything you play earns you coins. Save them to create more custom topics once you\'ve used your free one, or spend them here on visual themes for the app. If you want more, you can also buy them.';

  @override
  String get spotlightPvpTitle => '1v1 Duels';

  @override
  String get spotlightPvpBody =>
      'Challenge other players in real time or asynchronously. Winning raises your rating and gets you closer to the next league, with bigger rewards.';

  @override
  String get spotlightWeeklyTopicTitle => 'Weekly Topic';

  @override
  String get spotlightWeeklyTopicBody =>
      'A special category rotates every week. Answer rounds to earn coins and an exclusive avatar before the week ends.';

  @override
  String get spotlightAchievementsTitle => 'Achievements';

  @override
  String get spotlightAchievementsBody =>
      'Complete goals by playing and claim their coin and XP reward by tapping the card once it\'s done.';

  @override
  String get spotlightFramesTitle => 'Profile frames';

  @override
  String get spotlightFramesBody =>
      'Customize your avatar with frames you unlock by climbing PvP leagues.';

  @override
  String get spotlightAiTopicsGuidedTitle => 'We search before creating';

  @override
  String get spotlightAiTopicsGuidedBody =>
      'When you create a topic we first look for a similar one: picking it costs less, because we reuse its questions. If there\'s none, we suggest well-formed options for you to choose from.';

  @override
  String get spotlightAiTopicsPopularTitle => 'Popular Topics';

  @override
  String get spotlightAiTopicsPopularBody =>
      'These topics were already created by other players, so you can play them at a discount instead of paying full price for a new topic.';

  @override
  String get notificationBellTooltip => 'Notifications';

  @override
  String get buyCoinsButtonLabel => 'Buy coins';

  @override
  String profileErrorLoadingMatchHistory(String error) {
    return 'Error loading match history:\n$error';
  }

  @override
  String get serviceEnterUsername => 'Enter a username.';

  @override
  String get serviceConnectionTimeout =>
      'Couldn\'t connect. Check your connection and try again.';

  @override
  String get serviceInvalidUser => 'Invalid user.';

  @override
  String get serviceCannotAddSelf => 'You can\'t add yourself.';

  @override
  String get serviceInvalidRequest => 'Invalid request.';

  @override
  String get serviceCouldNotAcceptRequest => 'Couldn\'t accept the request.';

  @override
  String get serviceCouldNotRejectRequest => 'Couldn\'t reject the request.';

  @override
  String get serviceInvalidFriend => 'Invalid friend.';

  @override
  String get serviceCouldNotRemoveFriend => 'Couldn\'t remove the friend.';

  @override
  String get serviceFriendRequestNotifTitle => 'New friend request';

  @override
  String serviceFriendRequestNotifBody(String name) {
    return '$name wants to add you as a friend.';
  }

  @override
  String serviceRankedCooldown(String remaining) {
    return 'You have a ranked cooldown from abandoning. Try again in $remaining.';
  }

  @override
  String get serviceRoomNotFound => 'Room doesn\'t exist';

  @override
  String get serviceNotInRoom => 'You\'re not in this room';

  @override
  String get serviceMatchNotFound => 'Match not found';

  @override
  String get serviceChallengedUidEmpty => 'Couldn\'t pick that player.';

  @override
  String get serviceCannotChallengeSelfNoPeriod =>
      'You can\'t challenge yourself';

  @override
  String get serviceChallengeNotFound => 'Challenge not found';

  @override
  String get serviceNotYourChallenge => 'This challenge isn\'t yours';

  @override
  String servicePoolEmptyForCategory(String categoryId) {
    return 'Empty pool for $categoryId';
  }

  @override
  String get serviceNoActiveCategories => 'No active categories';

  @override
  String get serviceRematchRequestedTitle => 'Rematch requested';

  @override
  String serviceRematchRequestedBody(String name) {
    return '$name wants a rematch.';
  }

  @override
  String get serviceNewAsyncChallengeTitle => 'New async challenge';

  @override
  String serviceNewAsyncChallengeBody(String name) {
    return '$name challenged you to a 1 vs 1 match.';
  }

  @override
  String get serviceYourTurnTitle => 'Your turn';

  @override
  String serviceYourTurnBody(String name) {
    return '$name finished their async match. Now it is your turn.';
  }

  @override
  String get serviceCannotChallengeSelfPeriod =>
      'You can\'t challenge yourself.';

  @override
  String get serviceInviteNotFound => 'The invite no longer exists.';

  @override
  String get serviceCannotAcceptInvite => 'You can\'t accept this invite.';

  @override
  String get serviceInviteNoLongerAvailable =>
      'This invite is no longer available.';

  @override
  String get serviceNoQuestionsForCategory =>
      'No questions available for this category.';

  @override
  String get serviceNoActiveCategoriesAvailable =>
      'No active categories available.';

  @override
  String get serviceSeasonRewardNotificationTitle => 'Weekly reward available';

  @override
  String get serviceSeasonRewardNotificationBody =>
      'Your weekly league reward is ready to claim.';

  @override
  String get serviceRealtimeChallengeTitle => 'Realtime challenge';

  @override
  String serviceRealtimeChallengeBody(String name) {
    return '$name invited you to a realtime 1 vs 1 match.';
  }

  @override
  String get serviceRealtimeInviteAcceptedTitle => 'Realtime invite accepted';

  @override
  String serviceRealtimeInviteAcceptedBody(String name) {
    return '$name accepted your realtime challenge.';
  }

  @override
  String get achievementFirstPvpWinTitle => 'First Duel Win';

  @override
  String get achievementFirstPvpWinDescription =>
      'Win your first 1 vs 1 match.';

  @override
  String get achievementPvpWins10Title => 'Duelist';

  @override
  String get achievementPvpWins10Description => 'Win 10 1 vs 1 matches.';

  @override
  String get achievementPvpStreak5Title => 'On Fire';

  @override
  String get achievementPvpStreak5Description =>
      'Reach a 5-win streak in 1 vs 1.';

  @override
  String get achievementSoloLevels10Title => 'Solo Explorer';

  @override
  String get achievementSoloLevels10Description => 'Complete 10 solo levels.';

  @override
  String get achievementDailyStreak7Title => 'Weekly Habit';

  @override
  String get achievementDailyStreak7Description =>
      'Reach a 7-day Daily Challenge streak.';

  @override
  String get achievementFriends5Title => 'Social Player';

  @override
  String get achievementFriends5Description => 'Add 5 friends.';

  @override
  String get achievementPvpWins25Title => 'Duel Veteran';

  @override
  String get achievementPvpWins25Description => 'Win 25 1v1 matches.';

  @override
  String get achievementSoloLevels25Title => 'Solo Master';

  @override
  String get achievementSoloLevels25Description => 'Pass 25 Solo mode levels.';

  @override
  String get achievementDailyStreak21Title => 'Iron Consistency';

  @override
  String get achievementDailyStreak21Description =>
      'Reach a 21-day Daily Challenge streak.';

  @override
  String get achievementFriends10Title => 'Social Circle';

  @override
  String get achievementFriends10Description => 'Add 10 friends.';

  @override
  String get achievementWeeklyTopics3Title => 'Weekly Explorer';

  @override
  String get achievementWeeklyTopics3Description => 'Complete 3 Weekly Topics.';

  @override
  String get achievementCategoriesExplored5Title => 'Curious Mind';

  @override
  String get achievementCategoriesExplored5Description =>
      'Pass at least one level in 5 different fixed Solo categories (custom topics don\'t count).';

  @override
  String get serviceAchievementNotFound => 'Achievement not found.';

  @override
  String get serviceCouldNotClaimReward => 'Couldn\'t claim the reward.';

  @override
  String get serviceCouldNotCreateTopic => 'Couldn\'t create the topic.';

  @override
  String get serviceCouldNotRegenerateQuestions =>
      'Couldn\'t regenerate the questions.';

  @override
  String get serviceCouldNotExpandTopic => 'Couldn\'t expand the topic.';

  @override
  String get serviceCouldNotSearchTopics =>
      'Couldn\'t search for similar topics.';

  @override
  String get serviceCouldNotSuggestTopics => 'Couldn\'t get suggestions.';

  @override
  String get pvpWindowSameLeagueLabel => 'Same league';

  @override
  String get pvpWindowSameLeagueDescription =>
      'Looking first for an opponent very close to your MMR.';

  @override
  String get pvpWindowNearbyLeaguesLabel => 'Nearby leagues';

  @override
  String get pvpWindowNearbyLeaguesDescription =>
      'Expanding to players from nearby leagues.';

  @override
  String get pvpWindowExpandedRangeLabel => 'Expanded range';

  @override
  String get pvpWindowExpandedRangeDescription =>
      'Prioritizing finding a match without losing competitiveness.';

  @override
  String get pvpWindowAnyOpponentLabel => 'Any available opponent';

  @override
  String get pvpWindowAnyOpponentDescription =>
      'Now prioritizing that you can play without being stuck waiting.';

  @override
  String get weeklyRewardChampionBonus => 'Champion bonus!';

  @override
  String get weeklyRewardTop3Bonus => 'Top 3 bonus!';

  @override
  String get weeklyRewardTop10Bonus => 'Top 10 bonus!';

  @override
  String get weeklyRewardGenericBonus => 'Weekly league reward';

  @override
  String get playerActionsReport => 'Report player';

  @override
  String get playerActionsBlock => 'Block player';

  @override
  String get playerActionsUnblock => 'Unblock player';

  @override
  String reportPlayerTitle(String name) {
    return 'Report $name';
  }

  @override
  String get reportPlayerSubtitle => 'What happened? We review every report.';

  @override
  String get reportReasonOffensiveName => 'Offensive name';

  @override
  String get reportReasonCheating => 'Cheating';

  @override
  String get reportReasonSpam => 'Spam or harassment';

  @override
  String get reportReasonOther => 'Something else';

  @override
  String get reportDetailsHint => 'Tell us more (optional)';

  @override
  String get reportSend => 'Send report';

  @override
  String get reportSent => 'Thanks. We\'ll review the report.';

  @override
  String blockPlayerTitle(String name) {
    return 'Block $name?';
  }

  @override
  String get blockPlayerBody =>
      'They won\'t be able to send you friend requests, invites or challenges, and you won\'t be matched against them in Find opponent. If you\'re friends, you won\'t be anymore. They aren\'t told.';

  @override
  String get blockPlayerConfirm => 'Block';

  @override
  String playerBlocked(String name) {
    return '$name is blocked.';
  }

  @override
  String playerUnblocked(String name) {
    return '$name is no longer blocked.';
  }

  @override
  String get blockedPlayersTitle => 'Blocked players';

  @override
  String get blockedPlayersEmpty => 'You haven\'t blocked anyone.';

  @override
  String get usernameNotAllowed =>
      'That name isn\'t allowed. Pick another one.';
}
