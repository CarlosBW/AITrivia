// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get navChallengeAcceptedTitle => 'Reto aceptado';

  @override
  String get navChallengeAcceptedBodyFallback => 'Tu invitación fue aceptada.';

  @override
  String get navLater => 'Luego';

  @override
  String get navPlayNow => 'Jugar ahora';

  @override
  String get navNewNotificationTitle => 'Nueva notificación';

  @override
  String get navNewNotificationSubtitle => 'Revisa la campana';

  @override
  String get commonCancel => 'Cancelar';

  @override
  String get commonGenericError => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get commonConnectionError =>
      'No pudimos conectar. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get notificationChannelName => 'Notificaciones de TriviaIA';

  @override
  String get notificationChannelDescription =>
      'Recordatorios del reto diario, desafíos y recompensas';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get commonLoading => 'Cargando...';

  @override
  String get commonSaving => 'Guardando...';

  @override
  String get homeActionTimeout => 'La acción tardó demasiado.';

  @override
  String get homeCoins => 'Monedas';

  @override
  String get homeXp => 'XP';

  @override
  String get homeAlreadyPlayedDaily => 'Ya jugaste el reto diario de hoy.';

  @override
  String get homeMoreWaysToPlay => 'Más formas de jugar';

  @override
  String get homeWeeklyChallengeReward => 'Liga semanal • ¡Recompensa!';

  @override
  String get homeWeeklyChallenge => 'Liga semanal';

  @override
  String homeWeeklyResetsIn(String time) {
    return 'Termina en $time';
  }

  @override
  String get homeTabsHint =>
      'Usa las pestañas de abajo para jugar Solo, competir en PvP, retar a tus amigos y visitar la tienda. Tu perfil se abre desde tu avatar, arriba.';

  @override
  String get homeStreakUpTitle => '🔥 ¡RACHA!';

  @override
  String get homeStreakUpSubtitle => 'Sigue volviendo cada día';

  @override
  String get homeWelcomeBackTitle => '📅 ¡Volviste!';

  @override
  String homeLoginStreakLabel(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Racha de sesión: $days días',
      one: 'Racha de sesión: 1 día',
    );
    return '$_temp0';
  }

  @override
  String get homeAchievementUnlockedTitle => '🏆 ¡Logro desbloqueado!';

  @override
  String homeAchievementUnlockedSubtitle(String icon, String title) {
    return '$icon $title';
  }

  @override
  String homeAchievementUnlockedRewards(int coins, int xp) {
    return 'Recompensa lista: +$coins monedas · +$xp XP — reclámala en Logros';
  }

  @override
  String get homeAvatarUnlockedTitle => '🎁 ¡Nuevo avatar desbloqueado!';

  @override
  String homeAvatarUnlockedSubtitle(String emoji, String name) {
    return '$emoji $name';
  }

  @override
  String homeLoginStreakCoins(int coins) {
    return '+$coins monedas';
  }

  @override
  String homeLivesSuffix(String lives) {
    String _temp0 = intl.Intl.selectLogic(
      lives,
      {
        '1': '1 vida',
        'other': '$lives vidas',
      },
    );
    return '$_temp0';
  }

  @override
  String get homeLivesFull => 'Vidas al máximo';

  @override
  String get homeAiTopicTitle => 'Tema personalizado';

  @override
  String get homeAiTopicSubtitle =>
      'Crea tu propio tema y juega con tus monedas';

  @override
  String homeStatsErrorLoading(String error) {
    return 'Error cargando tus monedas y XP:\n$error';
  }

  @override
  String get homeWeeklyTopicUnavailable => 'Tema de la semana no disponible';

  @override
  String get homeWeeklyTopicNoneAvailable =>
      'No hay tema de la semana disponible';

  @override
  String get homeWeeklyTopicCheckBack =>
      'Vuelve pronto para un nuevo reto destacado.';

  @override
  String get homeWeeklyTopicLoading => 'Cargando el tema de la semana...';

  @override
  String get homeOpenWeeklyTopic => 'Abrir tema de la semana';

  @override
  String get aiTopicPromoTitle => 'Crea tu propio tema';

  @override
  String get aiTopicPromoBody =>
      'Escribe lo que quieras —tu serie, tu equipo, tu carrera— y la IA arma niveles de preguntas solo para ti.';

  @override
  String get aiTopicPromoWhere =>
      'Está en Inicio, en la tarjeta «Tema personalizado».';

  @override
  String get aiTopicPromoCta => 'Crear un tema';

  @override
  String get aiTopicPromoLater => 'Ahora no';

  @override
  String homeWeeklyTopicDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Quedan $days días',
      one: 'Queda 1 día',
      zero: 'Último día',
    );
    return '$_temp0';
  }

  @override
  String homeWeeklyTopicRewardCoins(int coins) {
    return '+$coins monedas';
  }

  @override
  String get homeWeeklyTopicDefaultDescription =>
      'Completa niveles y gana recompensas.';

  @override
  String get homeDailyChallengeTitle => 'Reto diario';

  @override
  String homeDailyChallengeStreak(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Racha: $days días',
      one: 'Racha: 1 día',
    );
    return '$_temp0';
  }

  @override
  String get profileTitle => 'Perfil de jugador';

  @override
  String get profileUsernameHelper => 'Debe ser único. Usa 3 a 20 caracteres.';

  @override
  String get profileUsernameLengthError =>
      'El nombre de usuario debe tener entre 3 y 20 caracteres.';

  @override
  String get profileUsernameCharsError =>
      'Usa solo letras, números y guion bajo.';

  @override
  String get profileUsernameTaken => 'Ese nombre de usuario ya existe.';

  @override
  String get usernamePickerTitle => 'Elige tu nombre de usuario';

  @override
  String get usernamePickerSubtitle =>
      'Tus amigos te encontrarán por este nombre. No podrás cambiarlo después.';

  @override
  String get usernamePickerHint => 'Nombre de usuario';

  @override
  String get usernamePickerContinue => 'Continuar';

  @override
  String get profileAvatarCollection => 'Colección de avatares';

  @override
  String profileUnlockedCount(int count, int total) {
    return 'Desbloqueados $count / $total';
  }

  @override
  String get profileCurrentlyEquipped => 'Equipado actualmente';

  @override
  String get profileChooseFrame => 'Elegir marco';

  @override
  String get profileFramesUnlocked => 'Desbloqueados';

  @override
  String get profileFramesLocked => 'Bloqueados';

  @override
  String profileEquippedNotice(String emoji, String name) {
    return '$emoji $name equipado';
  }

  @override
  String profileAvatarUpdateError(String error) {
    return 'Error actualizando avatar: $error';
  }

  @override
  String profileLevel(int level) {
    return 'Nivel $level';
  }

  @override
  String profileWeeklyScore(int score) {
    return 'Puntaje semanal: $score';
  }

  @override
  String profileXpToNextLevel(int current, int required) {
    return '$current / $required XP para el siguiente nivel';
  }

  @override
  String get profileAchievements => 'Logros';

  @override
  String get saveProgressTitle => 'Guarda tu progreso';

  @override
  String get saveProgressBody =>
      'Hoy tu partida solo existe en este dispositivo. Vincúlala a tu cuenta para recuperarla si cambias de teléfono o reinstalas la app.';

  @override
  String get saveProgressRecoverTitle => 'Inicia sesión';

  @override
  String get saveProgressRecoverBody =>
      'Entra con tu cuenta para recuperar tu partida. Si todavía no tienes una guardada, la que empieces ahora quedará guardada en ella.';

  @override
  String get saveProgressSignIn => 'Iniciar sesión';

  @override
  String get saveProgressGuestLine => 'Juegas como invitado';

  @override
  String get levelPlayBackToLevels => 'Volver a los niveles';

  @override
  String get saveProgressWithGoogle => 'Continuar con Google';

  @override
  String get saveProgressWithApple => 'Continuar con Apple';

  @override
  String get saveProgressWithFacebook => 'Continuar con Facebook';

  @override
  String get saveProgressSaved => 'Listo, tu progreso quedó guardado.';

  @override
  String get saveProgressNoSavedGame =>
      'Esa cuenta no tenía una partida guardada. La que empieces ahora quedará guardada en ella.';

  @override
  String get saveProgressError =>
      'No se pudo completar. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get saveProgressSwitchTitle => 'Esa cuenta ya tiene una partida';

  @override
  String get saveProgressSwitchBody =>
      'Puedes entrar a esa partida guardada, pero la de este dispositivo se borrará y no se podrá recuperar.';

  @override
  String get saveProgressSwitchConfirm => 'Entrar a la partida guardada';

  @override
  String get saveProgressNotNow => 'Ahora no';

  @override
  String get saveProgressReminderBody =>
      'Vincula tu cuenta para no perder tu avance.';

  @override
  String get saveProgressReminderAction => 'Guardar';

  @override
  String get profileAccountSectionTitle => 'Cuenta';

  @override
  String get profileAccountGuestTitle => 'Tu progreso no está guardado';

  @override
  String get profileAccountGuestBody =>
      'Solo existe en este dispositivo. Si lo pierdes o reinstalas la app, se pierde.';

  @override
  String get profileAccountSaveAction => 'Guardar mi progreso';

  @override
  String get profileAccountSavedGoogle => 'Progreso guardado con Google';

  @override
  String get profileAccountSavedApple => 'Progreso guardado con Apple';

  @override
  String get profileAccountSavedFacebook => 'Progreso guardado con Facebook';

  @override
  String get usernamePickerHaveAccount => 'Iniciar sesión';

  @override
  String get usernamePickerRecoverPrompt => '¿Ya tienes una cuenta?';

  @override
  String get usernamePickerTakenRecover =>
      'Ese nombre de usuario ya existe. Si es el tuyo, toca «Iniciar sesión» aquí abajo.';

  @override
  String get profileLegalSectionTitle => 'Información legal';

  @override
  String get profilePrivacyPolicy => 'Política de privacidad';

  @override
  String get profileTermsOfService => 'Términos del servicio';

  @override
  String get profileLicenses => 'Licencias de código abierto';

  @override
  String get profileLinkOpenFailed => 'No se pudo abrir el enlace.';

  @override
  String get profileDangerZoneTitle => 'Zona peligrosa';

  @override
  String get profileDeleteAccount => 'Eliminar cuenta';

  @override
  String get profileDeleteAccountConfirmTitle => '¿Eliminar tu cuenta?';

  @override
  String get profileDeleteAccountConfirmBody =>
      'Esto borra tu perfil, progreso, monedas, amigos y temas creados de forma permanente. No se puede deshacer.';

  @override
  String get profileDeleteAccountConfirmAction => 'Eliminar permanentemente';

  @override
  String get profileAchievementsSubtitle => 'Revisa tu progreso y recompensas';

  @override
  String get profileCoins => 'Monedas';

  @override
  String get profileFreeTopics => 'Temas gratis';

  @override
  String get profileStreak => 'Racha';

  @override
  String get profileBestStreak => 'Mejor racha';

  @override
  String get profileStats => 'Estadísticas';

  @override
  String get profileGamesPlayed => 'Partidas jugadas';

  @override
  String get profileCorrectAnswers => 'Respuestas correctas';

  @override
  String get profileWrongAnswers => 'Respuestas incorrectas';

  @override
  String get profileAccuracy => 'Precisión';

  @override
  String get profileBestDailyScore => 'Mejor puntaje diario';

  @override
  String profilePvpLeague(String league) {
    return 'Liga PvP $league';
  }

  @override
  String get profileRankedHint =>
      'En clasificatoria se buscan primero rivales de tu liga, y el rango se amplía si no hay jugadores disponibles.';

  @override
  String get profile1v1Stats => 'Estadísticas 1 vs 1';

  @override
  String get profileRankedMmr => 'MMR clasificado';

  @override
  String get profileVictories => 'Victorias';

  @override
  String get profileDefeats => 'Derrotas';

  @override
  String get profileDraws => 'Empates';

  @override
  String get profileMatchesPlayed => 'Partidas jugadas';

  @override
  String get profileWinrate => '% de victorias';

  @override
  String get profileCurrentStreak => 'Racha actual';

  @override
  String get profileRecentMatches => 'Partidas PvP recientes';

  @override
  String get profileNoMatches => 'Aún no hay partidas PvP.';

  @override
  String profileVsOpponent(String opponent) {
    return 'vs $opponent';
  }

  @override
  String get profileRanked => 'Clasificado';

  @override
  String get profileCasual => 'Casual';

  @override
  String profileErrorLoading(String error) {
    return 'Error cargando perfil:\n$error';
  }

  @override
  String get matchResultVictory => 'Victoria';

  @override
  String get matchResultDefeat => 'Derrota';

  @override
  String get matchResultDraw => 'Empate';

  @override
  String get matchResultMatch => 'Partida';

  @override
  String get avatarCategoryBase => 'BÁSICOS';

  @override
  String get avatarCategoryPvp => 'PVP';

  @override
  String get avatarCategoryWeekly => 'SEMANAL';

  @override
  String get avatarCategoryAchievement => 'LOGRO';

  @override
  String get avatarCategoryAi => 'TEMA PROPIO';

  @override
  String get avatarCategoryAiUnique => 'TEMA ÚNICO';

  @override
  String get avatarNameBrain => 'Cerebro';

  @override
  String get avatarNameRocket => 'Cohete';

  @override
  String get avatarNameGamer => 'Gamer';

  @override
  String get avatarNameFire => 'Fuego';

  @override
  String get avatarNameStar => 'Estrella';

  @override
  String get avatarNameCat => 'Gato';

  @override
  String get avatarNameRobot => 'Robot';

  @override
  String get avatarNameTrophy => 'Trofeo';

  @override
  String get avatarUnlockDefault => 'Avatar por defecto';

  @override
  String get avatarNamePvpBronze => 'Retador de Bronce';

  @override
  String get avatarNamePvpSilver => 'Retador de Plata';

  @override
  String get avatarNamePvpGold => 'Campeón de Oro';

  @override
  String get avatarNamePvpPlatinum => 'Élite de Platino';

  @override
  String get avatarNamePvpDiamond => 'Élite de Diamante';

  @override
  String get avatarNamePvpMaster => 'Campeón Maestro';

  @override
  String get avatarUnlockReachBronze => 'Alcanza la liga Bronce';

  @override
  String get avatarUnlockReachSilver => 'Alcanza la liga Plata';

  @override
  String get avatarUnlockReachGold => 'Alcanza la liga Oro';

  @override
  String get avatarUnlockReachPlatinum => 'Alcanza la liga Platino';

  @override
  String get avatarUnlockReachDiamond => 'Alcanza la liga Diamante';

  @override
  String get avatarUnlockReachMaster => 'Alcanza la liga Maestro';

  @override
  String get avatarNameWeeklyCine => 'Experto en Cine';

  @override
  String get avatarNameWeeklyHistory => 'Erudito de Historia';

  @override
  String get avatarNameWeeklyScience => 'Mente Científica';

  @override
  String get avatarNameWeeklySports => 'Campeón Deportivo';

  @override
  String get avatarNameWeeklyMusic => 'Maestro Musical';

  @override
  String get avatarNameWeeklyArt => 'Conocedor de Arte';

  @override
  String get avatarNameWeeklyGeography => 'Trotamundos';

  @override
  String get avatarNameWeeklyVideogames => 'Maestro de Juegos';

  @override
  String get avatarNameWeeklyBooks => 'Ratón de Biblioteca';

  @override
  String get avatarUnlockWeeklyCine => 'Completa un tema de la semana de cine';

  @override
  String get avatarUnlockWeeklyHistory =>
      'Completa un tema de la semana de historia';

  @override
  String get avatarUnlockWeeklyScience =>
      'Completa un tema de la semana de ciencia';

  @override
  String get avatarUnlockWeeklySports =>
      'Completa un tema de la semana de deportes';

  @override
  String get avatarUnlockWeeklyMusic =>
      'Completa un tema de la semana de música';

  @override
  String get avatarUnlockWeeklyArt => 'Completa un tema de la semana de arte';

  @override
  String get avatarUnlockWeeklyGeography =>
      'Completa un tema de la semana de geografía';

  @override
  String get avatarUnlockWeeklyVideogames =>
      'Completa un tema de la semana de videojuegos';

  @override
  String get avatarUnlockWeeklyBooks =>
      'Completa un tema de la semana de libros';

  @override
  String get avatarName100Questions => '100 Respuestas';

  @override
  String get avatarUnlock100Questions => 'Responde 100 preguntas';

  @override
  String get avatarName1000Questions => 'Leyenda del Trivia';

  @override
  String get avatarUnlock1000Questions => 'Responde 1000 preguntas';

  @override
  String get avatarNameAiTopicMaster => 'Maestro de Temas Personalizados';

  @override
  String get avatarUnlockAiTopicMaster => 'Completa un tema personalizado';

  @override
  String get frameNameBronze => 'Marco de Bronce';

  @override
  String get frameNameSilver => 'Marco de Plata';

  @override
  String get frameNameGold => 'Marco de Oro';

  @override
  String get frameNamePlatinum => 'Marco de Platino';

  @override
  String get frameNameDiamond => 'Marco de Diamante';

  @override
  String get frameNameMaster => 'Marco Maestro';

  @override
  String get livesNoLivesTitle => 'Sin vidas suficientes';

  @override
  String get livesNoLivesMessage =>
      'Necesitas al menos 1 vida completa para entrar a un nivel.';

  @override
  String get livesYourLives => 'Tus vidas';

  @override
  String get livesNextHalf => 'Próx. media vida';

  @override
  String get livesNextFull => 'Para 1 vida completa';

  @override
  String get livesGoBack => 'Volver';

  @override
  String get livesWait => 'Esperar';

  @override
  String livesRecoverButton(int cost) {
    return 'Recuperar 1 vida ($cost monedas)';
  }

  @override
  String get soloTabTitle => 'Solo';

  @override
  String soloErrorLoadingCategories(String error) {
    return 'Error al cargar categorías:\n$error';
  }

  @override
  String get soloNoCategoriesAvailable =>
      'Todavía no hay categorías disponibles.';

  @override
  String get soloFixedTopics => 'Temas fijos';

  @override
  String get soloAllCompletedTitle => '¡Completaste todo el modo Solo!';

  @override
  String get soloAllCompletedBody =>
      'Sigue ganando monedas y XP en el reto diario o retando a otros jugadores en PvP.';

  @override
  String get soloAllCompletedDailyButton => 'Ir al reto diario';

  @override
  String get soloAllCompletedPvpButton => 'Ir a PvP';

  @override
  String get soloLifeRecovered => '❤️ Vida recuperada';

  @override
  String get soloNotEnoughCoins => '❌ No tienes suficientes monedas';

  @override
  String get soloStatusCompleted => 'Completado';

  @override
  String get soloStatusInProgress => 'En curso';

  @override
  String get soloStatusNew => 'Nuevo';

  @override
  String get levelSelectNoLevelsYet =>
      'Esta categoría aún no tiene niveles disponibles.';

  @override
  String get levelSelectPlayLastLevel => 'Jugar último nivel';

  @override
  String levelSelectContinueAtLevel(int level) {
    return 'Continuar en nivel $level';
  }

  @override
  String get levelSelectAvailable => 'Disponible';

  @override
  String get levelSelectLocked => 'Bloqueado';

  @override
  String levelSelectLevelNumber(int level) {
    return 'Nivel $level';
  }

  @override
  String levelSelectPathTitle(String name) {
    return 'Tu camino en $name';
  }

  @override
  String levelSelectPassedOfTotal(int passed, int total) {
    return '$passed de $total niveles aprobados';
  }

  @override
  String levelSelectStarsOfTotal(int stars, int total) {
    return '$stars/$total estrellas';
  }

  @override
  String get levelSelectNextChallenge => 'Tu próximo reto';

  @override
  String get levelSelectAllDone => '¡Completaste todos los niveles!';

  @override
  String get levelSelectUnlockHint =>
      'Aprueba cada nivel para desbloquear el siguiente.';

  @override
  String levelPlayCorrectFooter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aciertos',
      one: '1 acierto',
    );
    return '$_temp0';
  }

  @override
  String get levelSelectNextBadge => 'Siguiente';

  @override
  String get levelSelectLoadFailedTitle => 'No se pudo cargar la categoría.';

  @override
  String get levelPlayAiTopicLabel => 'Tema personalizado';

  @override
  String levelPlayAppBarTitle(String name, int level) {
    return '$name - Nivel $level';
  }

  @override
  String get levelPlayTimeUp => '⏰ Se acabó el tiempo';

  @override
  String get levelPlayTimeUpNoLives =>
      '⏰ Se acabó el tiempo - te quedaste sin vidas';

  @override
  String get levelPlayTimeUpLostHalfLife =>
      '⏰ Se acabó el tiempo - perdiste media vida';

  @override
  String get levelPlayTimeUpNoLifeLoss =>
      '⏰ Se acabó el tiempo - no perdiste vida';

  @override
  String get levelPlayWrongNoLives => '❌ Incorrecto - te quedaste sin vidas';

  @override
  String get levelPlayWrongLostHalfLife => '❌ Incorrecto - perdiste media vida';

  @override
  String get levelPlayWrongNoLifeLoss => '❌ Incorrecto - no perdiste vida';

  @override
  String get levelPlayNeedFullLife =>
      'Necesitas 1 vida completa para entrar a este nivel.';

  @override
  String get levelPlaySessionCreateError =>
      'No se pudo preparar el nivel. Intenta de nuevo.';

  @override
  String get levelPlaySessionCreateErrorTitle => 'Error creando sesión';

  @override
  String get levelPlayPreparingLevel => 'Preparando el nivel...';

  @override
  String get questionReviewButton => 'Revisar preguntas';

  @override
  String get questionReviewHint =>
      '¿Alguna pregunta estaba mal? Repórtala y la revisaremos.';

  @override
  String questionReviewNumber(int number) {
    return 'Pregunta $number';
  }

  @override
  String get questionReviewCorrect => 'Correcta';

  @override
  String get questionReviewYourAnswer => 'Tu respuesta';

  @override
  String get questionReviewUnanswered => 'No respondiste esta pregunta.';

  @override
  String get questionReviewReport => 'Reportar';

  @override
  String get questionReviewReported => 'Reportada';

  @override
  String get questionReviewEmpty => 'No respondiste ninguna pregunta.';

  @override
  String get questionReportDialogTitle => '¿Qué pasa con esta pregunta?';

  @override
  String get questionReportDetailsHint => 'Detalles (opcional)';

  @override
  String get questionReportSubmit => 'Enviar reporte';

  @override
  String get questionReportReasonWrongAnswer => 'La respuesta marcada está mal';

  @override
  String get questionReportReasonConfusing => 'Pregunta confusa o ambigua';

  @override
  String get questionReportReasonTypo => 'Error de ortografía o traducción';

  @override
  String get questionReportReasonInappropriate => 'Contenido inapropiado';

  @override
  String get questionReportReasonOther => 'Otro motivo';

  @override
  String get questionReportSent => 'Gracias, revisaremos la pregunta.';

  @override
  String get questionReportFailed => 'No pudimos enviar el reporte.';

  @override
  String get levelPlayGeneratingQuestions =>
      'Preparando preguntas del nivel...';

  @override
  String get levelPlaySessionNotFound => 'Sesión no encontrada.';

  @override
  String get levelPlaySessionNoQuestions => 'Esta sesión no tiene preguntas.';

  @override
  String get levelPlayLivesMax => 'MÁX';

  @override
  String get levelPlayOutOfLivesTitle => 'Te quedaste sin vidas';

  @override
  String get levelPlayOutOfLivesMessage =>
      'No puedes continuar este nivel hasta recuperar vidas.';

  @override
  String levelPlayQuestionOfTotal(int current, int total) {
    return 'Pregunta $current de $total';
  }

  @override
  String get levelPlayRankExpert => 'Experto';

  @override
  String get levelPlayRankAdvanced => 'Avanzado';

  @override
  String get levelPlayRankIntermediate => 'Intermedio';

  @override
  String get levelPlayRankBeginner => 'Novato';

  @override
  String get levelPlayLevelPassed => '¡Nivel aprobado!';

  @override
  String get levelPlayLevelFinished => 'Nivel finalizado';

  @override
  String get levelPlayRewardsTitle => 'Recompensas';

  @override
  String get levelPlayAlreadyPassedBefore =>
      'Este nivel ya había sido aprobado antes.';

  @override
  String get levelPlayNeed40Percent =>
      'Necesitas al menos 40% de aciertos para aprobar este nivel.';

  @override
  String get levelPlaySavingProgress => 'Guardando progreso...';

  @override
  String levelPlaySaveError(String error) {
    return 'Error guardando: $error';
  }

  @override
  String get levelPlayRetrySave => 'Reintentar guardado';

  @override
  String get levelPlayProgressSaved => 'Progreso guardado';

  @override
  String levelPlayContinueNextLevel(int level) {
    return 'Continuar (Nivel $level)';
  }

  @override
  String levelPlayPlayerLevel(int level) {
    return 'Nivel de jugador $level';
  }

  @override
  String levelPlayTotalXp(int xp) {
    return 'XP total: $xp';
  }

  @override
  String levelPlayLevelUp(int level) {
    return '¡SUBISTE! Nivel $level';
  }

  @override
  String levelPlayLeveledUpTo(int level) {
    return '¡Subiste al nivel $level!';
  }

  @override
  String levelPlayXpInLevel(int current, int total) {
    return '$current / $total XP en este nivel';
  }

  @override
  String get pvpHubTitle => 'PvP';

  @override
  String pvpRankTitle(String league) {
    return 'Liga $league';
  }

  @override
  String pvpRankSubtitle(int rating, int wins, int losses) {
    return '$rating MMR · $wins V · $losses D';
  }

  @override
  String get pvpSeasonAction => 'Ver temporada';

  @override
  String get pvpFindAction => 'Buscar';

  @override
  String get pvpActiveMatchesTitle => 'Partidas activas';

  @override
  String get pvpActiveMatchesTitleAlert => 'Partidas Activas • ¡Tu turno!';

  @override
  String get pvpActiveMatchesSubtitle =>
      'Turnos pendientes, partidas en vivo y resultados recientes.';

  @override
  String get pvpActiveMatchesSubtitleAlert =>
      'Tienes partidas pendientes esperando tu jugada.';

  @override
  String get pvpRealtimeInvitesTitle => 'Invitaciones en vivo';

  @override
  String get pvpRealtimeInvitesTitleAlert => 'Invitaciones en Vivo • ¡Nuevo!';

  @override
  String get pvpRealtimeInvitesSubtitle =>
      'Acepta o rechaza retos en vivo. Para retar a un amigo, ve a la pestaña Amigos.';

  @override
  String get pvpRealtimeInvitesSubtitleAlert =>
      'Tienes retos en vivo esperando.';

  @override
  String get pvpFindOpponentTitle => 'Buscar rival';

  @override
  String get pvpFindOpponentSubtitle =>
      'Juega contra cualquier retador disponible.';

  @override
  String get pvpSeasonTitle => 'Temporada PvP';

  @override
  String get activeMatchesTitle => 'Partidas activas';

  @override
  String get activeMatchesReconnecting => 'Reconectando...';

  @override
  String get activeMatchesYourTurn => 'Tu turno';

  @override
  String get activeMatchesLoadingYourMatches => 'Cargando tus partidas...';

  @override
  String get activeMatchesNoneWaitingForYou =>
      'No tienes partidas asíncronas pendientes.';

  @override
  String get activeMatchesWaitingForOpponent => 'Esperando al rival';

  @override
  String get activeMatchesLoadingMatches => 'Cargando partidas...';

  @override
  String get activeMatchesNoneWaitingForOpponent =>
      'No hay partidas esperando a tu rival.';

  @override
  String get activeMatchesRecentlyFinished => 'Finalizadas recientemente';

  @override
  String get activeMatchesLoadingResults => 'Cargando resultados...';

  @override
  String get activeMatchesNoneFinished =>
      'No hay partidas finalizadas recientes.';

  @override
  String activeMatchesYourTurnSubtitle(String category) {
    return 'Tu turno • $category';
  }

  @override
  String activeMatchesWaitingSubtitle(int score) {
    return 'Esperando • Tu puntaje: $score';
  }

  @override
  String activeMatchesDrawSubtitle(int a, int b) {
    return 'Empate • $a-$b';
  }

  @override
  String activeMatchesVictorySubtitle(int a, int b) {
    return 'Victoria • $a-$b';
  }

  @override
  String activeMatchesDefeatSubtitle(int a, int b) {
    return 'Derrota • $a-$b';
  }

  @override
  String get activeMatchesPlay => 'Jugar';

  @override
  String get activeMatchesView => 'Ver';

  @override
  String get activeMatchesResult => 'Resultado';

  @override
  String get findOpponentTitle => 'Buscar rival';

  @override
  String get findOpponentLiveTab => 'Tiempo real';

  @override
  String get findOpponentAsyncTab => 'Asíncrono';

  @override
  String get leagueBronze => 'Bronce';

  @override
  String get leagueSilver => 'Plata';

  @override
  String get leagueGold => 'Oro';

  @override
  String get leaguePlatinum => 'Platino';

  @override
  String get leagueDiamond => 'Diamante';

  @override
  String get leagueMaster => 'Maestro';

  @override
  String liveMenuLeagueTitle(String name) {
    return 'Liga $name';
  }

  @override
  String get liveMenuMmrHint1 => 'Buscar rival afecta tu MMR y tu liga PvP.';

  @override
  String get liveMenuFixedTopicLabel => 'Tema fijo';

  @override
  String get liveMenuPublicMatchmaking => 'Búsqueda pública de rival';

  @override
  String get liveMenuMmrHint2 =>
      'Buscar rival afecta tu MMR, liga y estadísticas PvP.';

  @override
  String get liveMenuPrivateMatches => 'Partidas privadas';

  @override
  String get liveMenuCreatePrivateRoom => 'Crear sala privada';

  @override
  String get liveMenuJoinWithCode => 'Unirme con código';

  @override
  String get liveMenuPrivateMatchesHint =>
      'Las partidas privadas son amistosas y no afectan tu clasificación.';

  @override
  String get asyncMenuSelectTopicFirst => 'Selecciona un tema fijo primero.';

  @override
  String get asyncMenuConfigTitle => 'Configuración';

  @override
  String get asyncMenuFixedTopicsLabel => 'Temas fijos';

  @override
  String get asyncMenuNoActiveCategories => 'No hay categorías activas.';

  @override
  String get asyncMenuSelectTopicLabel => 'Selecciona un tema fijo';

  @override
  String get asyncMenuFindPlayerButton => 'Buscar jugador para retar';

  @override
  String get asyncMenuTip =>
      'Consejo: retas a alguien, juegas de inmediato y tu rival puede jugar después. Revisa tus partidas activas para ver los retos pendientes.';

  @override
  String get createMatchTitle => 'Crear sala';

  @override
  String get createMatchCategory => 'Categoría';

  @override
  String get createMatchDifficulty => 'Dificultad';

  @override
  String get createMatchDiffEasy => '1 (Fácil)';

  @override
  String get createMatchDiffMedium => '2 (Medio)';

  @override
  String get createMatchDiffHard => '3 (Difícil)';

  @override
  String get createMatchTimePerQuestion => 'Tiempo/Pregunta';

  @override
  String get createMatchQuestions => 'Preguntas';

  @override
  String get createMatchAutoSearch => 'Buscar jugador automático';

  @override
  String get createMatchCreateRoom => 'Crear sala';

  @override
  String get joinMatchTitle => 'Unirme';

  @override
  String get joinMatchCodeLabel => 'Código de sala (ej: A7KQ2)';

  @override
  String get liveMatchmakingRankedTitle => 'Búsqueda clasificatoria';

  @override
  String get liveMatchmakingCasualTitle => 'Búsqueda casual';

  @override
  String liveMatchmakingTypeLine(String type) {
    return 'Tipo: $type';
  }

  @override
  String liveMatchmakingCategoryLine(String category) {
    return 'Categoría: $category';
  }

  @override
  String liveMatchmakingDifficultyLine(String difficulty) {
    return 'Dificultad: $difficulty';
  }

  @override
  String liveMatchmakingQuestionsLine(int total) {
    return 'Preguntas: $total';
  }

  @override
  String liveMatchmakingTimePerQuestionLine(int seconds) {
    return 'Tiempo/Pregunta: ${seconds}s';
  }

  @override
  String get liveMatchmakingSettingsMayVary =>
      'Las preguntas y el tiempo son tu preferencia — la partida puede usar la de tu rival.';

  @override
  String get liveMatchmakingNoOpponentFound =>
      'No se encontró rival por ahora. Intenta nuevamente.';

  @override
  String get liveMatchmakingTryAsyncInstead => 'Jugar asíncrono en su lugar';

  @override
  String get liveMatchmakingSearchButton => 'Buscar';

  @override
  String get liveMatchmakingOpponentFound => '¡Rival encontrado!';

  @override
  String get matchLobbyRoomClosed => 'La sala se cerró.';

  @override
  String get matchLobbyStarting => 'Empezando la partida…';

  @override
  String get liveMatchmakingSearching => 'Buscando...';

  @override
  String get liveMatchmakingSearchingOpponent => 'Buscando rival...';

  @override
  String get liveMatchmakingRankedHint =>
      'Primero busca rivales cercanos a tu MMR; si tarda, amplía el rango automáticamente.';

  @override
  String get liveMatchmakingCasualHint =>
      'La partida casual no afecta tu MMR. Se prioriza encontrar rival rápido.';

  @override
  String get liveMatchmakingCancelSearch => 'Cancelar búsqueda';

  @override
  String get asyncFindPlayersCannotChallengeSelf =>
      'No puedes retarte a ti mismo.';

  @override
  String get asyncFindPlayersTitle => 'Buscar jugador (asíncrono)';

  @override
  String get asyncFindPlayersSearchLabel => 'Buscar por nombre';

  @override
  String get asyncFindPlayersSearchPrompt =>
      'Escribe un nombre de usuario para buscar jugadores.';

  @override
  String get asyncFindPlayersNoneToShow => 'No hay jugadores para mostrar.';

  @override
  String get asyncFindPlayersChallengeButton => 'Retar';

  @override
  String get realtimeInvitesDeclined => 'Invitación rechazada';

  @override
  String realtimeInvitesErrorLoading(String error) {
    return 'Error cargando invitaciones:\n$error';
  }

  @override
  String realtimeInvitesInvitedYou(String name) {
    return '$name te invitó';
  }

  @override
  String realtimeInvitesSubtitle(String category) {
    return '1 vs 1 en vivo • Categoría: $category';
  }

  @override
  String get realtimeInvitesDecline => 'Rechazar';

  @override
  String get realtimeInvitesAccept => 'Aceptar';

  @override
  String get realtimeInvitesChallengeFriend => 'Retar a un amigo';

  @override
  String get realtimeInvitesEmpty =>
      'No tienes invitaciones en vivo por ahora.';

  @override
  String get realtimeInvitesReceivedTab => 'Recibidas';

  @override
  String get realtimeInvitesSentTab => 'Enviadas';

  @override
  String realtimeInvitesSentTo(String name) {
    return 'Invitaste a $name';
  }

  @override
  String get realtimeInvitesWaitingResponse => 'Esperando respuesta...';

  @override
  String get realtimeInvitesCancel => 'Cancelar';

  @override
  String get realtimeInvitesCancelled => 'Invitación cancelada';

  @override
  String get realtimeInvitesSentEmpty =>
      'No tienes invitaciones enviadas por ahora.';

  @override
  String get friendChallengeNotOnline =>
      'Tu amigo no está conectado para jugar en tiempo real.';

  @override
  String friendChallengeRealtimeSent(String name) {
    return 'Reto en tiempo real enviado a $name';
  }

  @override
  String get friendChallengeOnline => 'En línea';

  @override
  String get friendChallengeOffline => 'Desconectado';

  @override
  String get friendChallengeSendRealtime => 'Enviar reto en tiempo real';

  @override
  String get friendChallengeCreateAsync => 'Crear reto asíncrono';

  @override
  String get friendChallengeTitle => 'Configurar reto';

  @override
  String get friendChallengeTypeLabel => 'Tipo de reto';

  @override
  String get friendChallengeNeedOnlineHint =>
      'Tu amigo debe estar en línea para jugar en tiempo real.';

  @override
  String get friendChallengeMatchConfig => 'Configuración de la partida';

  @override
  String get friendChallengeCategoryRandom => 'Aleatorio';

  @override
  String get friendChallengeDiffEasy => 'Fácil';

  @override
  String get friendChallengeDiffMedium => 'Media';

  @override
  String get friendChallengeDiffHard => 'Difícil';

  @override
  String get friendChallengeQuestionCountLabel => 'Cantidad de preguntas';

  @override
  String friendChallengeQuestionsCount(int count) {
    return '$count preguntas';
  }

  @override
  String get friendChallengeTimePerQuestionLabel => 'Tiempo por pregunta';

  @override
  String friendChallengeSeconds(int seconds) {
    return '$seconds segundos';
  }

  @override
  String get friendChallengeRealtimeHint =>
      'En tiempo real ambos deben estar en línea. Las partidas con amigos son casuales y no afectan el MMR.';

  @override
  String get friendChallengeAsyncHint =>
      'Asíncrono permite que tu amigo juegue cuando pueda. No afecta MMR.';

  @override
  String get friendChallengeCustomTopicHint =>
      'Se crearán preguntas nuevas de este tema solo para este reto. Usa parte de tu límite diario de temas personalizados.';

  @override
  String get friendChallengePreparingQuestions => 'Preparando las preguntas…';

  @override
  String get matchLobbyWaitingFriendJoin =>
      'Esperando que tu amigo se una a la sala.';

  @override
  String get matchLobbyAllReadyStarting =>
      'Todo listo. La partida está iniciando...';

  @override
  String get matchLobbyReadyWaitingOpponent =>
      'Listo. Esperando que tu rival confirme.';

  @override
  String get matchLobbyOpponentReadyConfirm =>
      'Tu rival ya está listo. Confirma para empezar.';

  @override
  String get matchLobbyWaitingBothReady =>
      'Esperando que ambos jugadores estén listos.';

  @override
  String get matchLobbyTitle => 'Sala 1 vs 1';

  @override
  String get matchLobbyNotFound => 'Sala no encontrada';

  @override
  String get matchLobbyNoLongerAvailable => 'La sala ya no está disponible.';

  @override
  String get matchLobbyHeading => 'Partida 1 vs 1';

  @override
  String get matchLobbyTopicLabel => 'Tema';

  @override
  String get matchLobbyModeLabel => 'Modo';

  @override
  String get matchLobbyModeFixed => 'Temas fijos';

  @override
  String get matchLobbyModeAi => 'Tema personalizado';

  @override
  String get matchLobbyTimeLabel => 'Tiempo';

  @override
  String matchLobbySecondsPerQuestion(int seconds) {
    return '$seconds s por pregunta';
  }

  @override
  String get matchLobbyCodeCopied => 'Código copiado';

  @override
  String get matchLobbyWaitingOpponentButton => 'Esperando rival';

  @override
  String get matchLobbyWaitingOpponentEllipsis => 'Esperando rival...';

  @override
  String get matchLobbyImReady => 'Estoy listo';

  @override
  String get matchLobbyCancelReady => 'Cancelar listo';

  @override
  String get matchLobbyPlayer1 => 'Jugador 1';

  @override
  String get matchLobbyPlayer2 => 'Jugador 2';

  @override
  String get matchLobbyReadyLabel => 'Listo';

  @override
  String get matchLobbyWaitingLabel => 'Esperando...';

  @override
  String get matchLobbyRoomCodeLabel => 'Código de sala';

  @override
  String get matchLobbyCopyCodeButton => 'Copiar código';

  @override
  String get pvpResultPerfectDraw => 'Empate perfecto';

  @override
  String pvpResultWonByPoints(int diff) {
    String _temp0 = intl.Intl.pluralLogic(
      diff,
      locale: localeName,
      other: 'Ganaste por +$diff puntos',
      one: 'Ganaste por +1 punto',
    );
    return '$_temp0';
  }

  @override
  String pvpResultLostByPoints(int diff) {
    String _temp0 = intl.Intl.pluralLogic(
      diff,
      locale: localeName,
      other: 'Perdiste por $diff puntos',
      one: 'Perdiste por 1 punto',
    );
    return '$_temp0';
  }

  @override
  String get pvpResultFinalResult => 'Resultado final';

  @override
  String get pvpResultVs => 'VS';

  @override
  String get pvpResultBefore => 'Antes';

  @override
  String get pvpResultNow => 'Ahora';

  @override
  String pvpResultCurrentStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '🔥 Racha actual: $count victorias',
      one: '🔥 Racha actual: 1 victoria',
    );
    return '$_temp0';
  }

  @override
  String get matchPlayRematchRequestTitle => 'Solicitud de revancha';

  @override
  String matchPlayRematchRequestBody(String name) {
    return '$name quiere jugar una revancha.';
  }

  @override
  String get matchPlayTitle => '1 vs 1';

  @override
  String get matchPlayNotFound => 'Partida no encontrada';

  @override
  String get matchPlayWaitingToStart => 'Esperando que inicie...';

  @override
  String get matchPlayNoQuestions => 'Esta partida no tiene preguntas.';

  @override
  String get matchPlayYourScoreLabel => 'Tu puntaje';

  @override
  String get matchPlayWaitingFinalResult => 'Esperando resultado final...';

  @override
  String get matchPlayOpponentStillAnswering =>
      'Tu rival todavía está respondiendo preguntas.';

  @override
  String matchPlayYourScoreLine(int score) {
    return 'Tu puntaje: $score';
  }

  @override
  String get matchPlayDrawTitle => 'Empate';

  @override
  String get matchPlayDrawSubtitle => 'Ambos terminaron con el mismo puntaje.';

  @override
  String get matchPlayVictoryTitle => '¡Ganaste!';

  @override
  String get matchPlayVictoryRankedSubtitle =>
      'Buen duelo. Tu puntuación competitiva se actualizó.';

  @override
  String get matchPlayVictoryCasualSubtitle =>
      'Buen duelo. Sumaste una victoria 1 vs 1.';

  @override
  String get matchPlayDefeatTitle => 'Perdiste';

  @override
  String get matchPlayDefeatRankedSubtitle =>
      'Estuviste cerca. Tu puntuación competitiva se actualizó.';

  @override
  String get matchPlayDefeatCasualSubtitle =>
      'Estuviste cerca. Intenta una revancha.';

  @override
  String get matchPlayRematch => 'Revancha';

  @override
  String get matchPlaySendingRequest => 'Enviando solicitud...';

  @override
  String get matchPlayRequestSent => 'Solicitud enviada ✓';

  @override
  String get matchPlayCreatingRematch => 'Creando revancha...';

  @override
  String get matchPlayExit => 'Salir';

  @override
  String get asyncMatchPlayTitle => 'Reto asíncrono';

  @override
  String get asyncMatchPlayNotFound => 'Reto no encontrado';

  @override
  String get asyncMatchPlayNoQuestions => 'Este reto no tiene preguntas.';

  @override
  String get commonPlayerFallback => 'Jugador';

  @override
  String get asyncMatchPlayYouFallback => 'Tú';

  @override
  String get asyncMatchPlayOpponentFallback => 'Rival';

  @override
  String get asyncMatchPlayCorrectLabel => 'Aciertos';

  @override
  String get asyncMatchPlayChallengeCompletedTitle => 'Reto completado';

  @override
  String get asyncMatchPlaySendingResultSubtitle =>
      'Enviando tu resultado. Luego esperaremos a tu rival.';

  @override
  String get asyncMatchPlayAlreadyPlayedTitle => 'Ya jugaste este reto';

  @override
  String get asyncMatchPlayCalculatingFinal =>
      'Tu resultado fue enviado. Calculando resultado final.';

  @override
  String get asyncMatchPlayWaitingOpponentPlay =>
      'Tu resultado fue enviado. Esperando que tu rival juegue.';

  @override
  String get asyncMatchPlaySendingRematch => 'Enviando revancha...';

  @override
  String get asyncMatchPlayConnectionError =>
      'No pudimos conectar con la partida. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get asyncMatchPlayLeaveTitle => '¿Salir del reto?';

  @override
  String get asyncMatchPlayLeaveBody =>
      'El reloj sigue corriendo mientras no estás. Si sales ahora, la pregunta en pantalla contará como fallada cuando se acabe su tiempo.';

  @override
  String get asyncMatchPlayLeaveStay => 'Seguir jugando';

  @override
  String get asyncMatchPlayLeaveConfirm => 'Salir';

  @override
  String get pvpSeasonTabSeason => 'Temporada';

  @override
  String get pvpSeasonTabLeaderboard => 'Clasificación';

  @override
  String get pvpSeasonTabRewards => 'Recompensas';

  @override
  String pvpSeasonToNextLeague(int points, String league) {
    return 'Faltan $points MMR para $league';
  }

  @override
  String get pvpSeasonTopLeague => 'Estás en la liga más alta';

  @override
  String get pvpSeasonEndsLabel => 'Termina en';

  @override
  String get pvpSeasonRewardLabel => 'Recompensa';

  @override
  String pvpSeasonLabel(String id) {
    return 'Temporada: $id';
  }

  @override
  String pvpSeasonEndsIn(String time) {
    return 'Termina en: $time';
  }

  @override
  String pvpSeasonProjectedReward(int coins) {
    return 'Recompensa proyectada: +$coins monedas';
  }

  @override
  String get pvpSeasonRankedHint =>
      'La búsqueda clasificatoria es flexible: primero busca cerca de tu liga y luego amplía el rango para que nadie se quede esperando.';

  @override
  String get pvpSeasonHowItWorksTitle => 'Cómo funcionan las temporadas PvP';

  @override
  String get pvpSeasonHowItWorksBullet1 =>
      '• Juega partidas clasificatorias para subir tu MMR.';

  @override
  String get pvpSeasonHowItWorksBullet2 =>
      '• Tu liga se calcula según tu MMR actual.';

  @override
  String get pvpSeasonHowItWorksBullet3 =>
      '• Las clasificaciones ordenan a los jugadores por MMR.';

  @override
  String get pvpSeasonHowItWorksBullet4 =>
      '• Las recompensas se basan en la mejor liga que alcanzaste en la temporada.';

  @override
  String get pvpSeasonFriendsTab => 'Amigos';

  @override
  String get pvpSeasonGlobalTab => 'Global';

  @override
  String get pvpSeasonAllTab => 'Todas';

  @override
  String pvpSeasonErrorLoadingFriends(String error) {
    return 'Error cargando clasificación de amigos:\n$error';
  }

  @override
  String get pvpSeasonNoFriendsTitle => 'Aún no hay amigos en la clasificación';

  @override
  String get pvpSeasonNoFriendsEmptyHint =>
      'Juega partidas clasificatorias y agrega amigos para comparar tu puntuación PvP.';

  @override
  String get pvpSeasonNoFriendsHint =>
      'Agrega amigos para comparar tu puntuación PvP con gente que conoces.';

  @override
  String pvpSeasonYouSuffix(String name) {
    return '$name (Tú)';
  }

  @override
  String pvpSeasonMatchesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count partidas',
      one: '1 partida',
    );
    return '$_temp0';
  }

  @override
  String pvpSeasonWinLossDraw(int wins, int losses, int draws) {
    return '$wins G / $losses P / $draws E';
  }

  @override
  String pvpSeasonErrorLoadingLeaderboard(String error) {
    return 'Error cargando clasificación:\n$error';
  }

  @override
  String get pvpSeasonNoRankedPlayers =>
      'Aún no hay jugadores en la clasificatoria.\nJuega una partida clasificatoria para entrar en esta clasificación.';

  @override
  String get pvpSeasonRewardsTitle => 'Recompensas de temporada';

  @override
  String get pvpSeasonRewardsSubtitle =>
      'Las recompensas se basan en tu mejor liga PvP de cada temporada finalizada.';

  @override
  String get pvpSeasonCurrentProjectedReward => 'Recompensa proyectada actual';

  @override
  String pvpSeasonEndsInLine(String time) {
    return 'La temporada termina en $time';
  }

  @override
  String get pvpSeasonCheckingRewards =>
      'Verificando recompensas de temporada PvP pendientes...';

  @override
  String get pvpSeasonCouldNotLoad => 'No se pudieron cargar las recompensas';

  @override
  String get pvpSeasonNoRewardYetTitle => 'Aún no hay recompensa disponible';

  @override
  String get pvpSeasonNoRewardYetHint =>
      'Juega partidas clasificatorias esta temporada. Cuando termine, tu recompensa PvP aparecerá aquí.';

  @override
  String pvpSeasonPendingSingle(int count) {
    return '$count recompensa de temporada pendiente';
  }

  @override
  String pvpSeasonPendingMultiple(int count) {
    return '$count recompensas de temporada pendientes';
  }

  @override
  String pvpSeasonMorePending(int count) {
    return '+$count temporada(s) pendiente(s) más';
  }

  @override
  String pvpSeasonPendingCoins(int coins) {
    return '+$coins monedas';
  }

  @override
  String pvpSeasonPendingRewardLine(String season, String league, int rating) {
    return '$season • $league • mejor $rating MMR';
  }

  @override
  String get pvpSeasonClaiming => 'Reclamando...';

  @override
  String get pvpSeasonClaimAllButton => 'Reclamar todas las recompensas';

  @override
  String get pvpSeasonNoPendingRewards =>
      'No hay recompensas de temporada PvP pendientes.';

  @override
  String pvpSeasonClaimedRewards(int count, int coins) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '¡Reclamaste $count recompensas de temporada PvP: +$coins monedas!',
      one: '¡Reclamaste 1 recompensa de temporada PvP: +$coins monedas!',
    );
    return '$_temp0';
  }

  @override
  String get dailyResultComplete => '¡Reto diario completado!';

  @override
  String get dailyResultCorrectAnswers => 'Respuestas correctas';

  @override
  String get dailyResultTotalAnswered => 'Total respondidas';

  @override
  String get dailyResultCoinsEarned => 'Monedas ganadas';

  @override
  String get dailyResultStreakLabel => 'Racha diaria';

  @override
  String dailyResultDaysValue(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get dailyResultStreakBonus => 'Bono de racha';

  @override
  String get dailyResultAlreadyPlayed =>
      'Ya jugaste hoy. No se otorgaron monedas nuevamente.';

  @override
  String get dailyResultBackHome => 'Volver al inicio';

  @override
  String get dailyReminderTitle => '🔥 ¡Tu reto diario está listo!';

  @override
  String get dailyReminderBody => 'Juega hoy y mantén tu racha.';

  @override
  String get soloPerfectBadge => '¡PERFECTO!';

  @override
  String dailyResultNextChallengeIn(String time) {
    return 'Próximo desafío en $time';
  }

  @override
  String get dailyResultViewLeaderboard => 'Ver la clasificación de hoy';

  @override
  String get weeklyRewardsTitle => 'Recompensas semanales';

  @override
  String get weeklyRewardsNoPending =>
      'No hay recompensas semanales pendientes.';

  @override
  String weeklyRewardsClaimed(int count, int coins) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡Reclamaste $count recompensas: +$coins monedas!',
      one: '¡Reclamaste 1 recompensa: +$coins monedas!',
    );
    return '$_temp0';
  }

  @override
  String get weeklyRewardsChecking =>
      'Verificando recompensas semanales pendientes...';

  @override
  String get weeklyRewardsNoPendingTitle =>
      'No hay recompensas semanales pendientes';

  @override
  String get weeklyRewardsKeepPlayingHint =>
      'Sigue jugando en la liga semanal para ganar recompensas cada semana.';

  @override
  String weeklyRewardsPendingSingle(int count) {
    return '$count recompensa pendiente';
  }

  @override
  String weeklyRewardsPendingMultiple(int count) {
    return '$count recompensas pendientes';
  }

  @override
  String weeklyRewardsTotalAvailable(int coins) {
    return 'Total disponible: +$coins monedas';
  }

  @override
  String weeklyRewardsMiniTile(
      String seasonId, String leagueName, int rank, String message) {
    return '$seasonId • $leagueName • Puesto #$rank • $message';
  }

  @override
  String get weeklyRewardsHistoryTitle => 'Historial de recompensas semanales';

  @override
  String get weeklyRewardsNoHistory =>
      'Aún no has reclamado recompensas semanales.';

  @override
  String weeklyRewardsHistoryTitleLine(String seasonId, String leagueName) {
    return '$seasonId • $leagueName';
  }

  @override
  String weekOfLabel(String date) {
    return 'Semana del $date';
  }

  @override
  String pvpLeagueRatingFrom(int min) {
    return '$min+ MMR';
  }

  @override
  String weeklyRewardsHistorySubtitle(int rank, int score, String message) {
    return 'Puesto #$rank • Puntaje $score • $message';
  }

  @override
  String get weeklyRewardsLeagueFallback => 'Liga';

  @override
  String get weeklyRewardsMessageFallback => 'Recompensa semanal reclamada';

  @override
  String weeklyRewardsErrorLoadingHistory(String error) {
    return 'Error cargando historial:\n$error';
  }

  @override
  String get dailyLeaderboardTitle => 'Clasificación diaria';

  @override
  String dailyLeaderboardErrorLoading(String error) {
    return 'Error cargando clasificación:\n$error';
  }

  @override
  String get dailyLeaderboardNoData =>
      'No hay datos de clasificación disponibles.';

  @override
  String get dailyLeaderboardNoScoresYet =>
      'Aún no hay puntajes hoy.\n¡Juega el reto diario primero!';

  @override
  String get dailyLeaderboardRankingTitle => 'Clasificación';

  @override
  String dailyLeaderboardPtsSuffix(int score) {
    return '$score pts';
  }

  @override
  String dailyLeaderboardNameWithYou(String name) {
    return '$name  (Tú)';
  }

  @override
  String dailyLeaderboardCorrectStreakLine(int correct, int total, int streak) {
    return 'Correctas: $correct / $total  •  Racha: $streak';
  }

  @override
  String get dailyLeaderboardScoreLabel => 'Puntaje';

  @override
  String get dailyChallengeCoinsPopup => '+5 monedas 🎉';

  @override
  String get dailyChallengeLeaveTitle => '¿Salir del reto diario?';

  @override
  String get dailyChallengeLeaveBody =>
      'El reloj sigue corriendo mientras no estás. Tus respuestas se guardan, pero el tiempo que pases fuera no vuelve.';

  @override
  String get dailyChallengeNoQuestions => 'No hay preguntas disponibles';

  @override
  String get dailyChallengeTimeLabel => 'Tiempo';

  @override
  String dailyChallengeDifficultyLine(String level) {
    return 'Dificultad: $level';
  }

  @override
  String dailyChallengeAnsweredCount(int count) {
    return 'Respondidas: $count';
  }

  @override
  String get dailyChallengeCompletedTitle => '¡Reto diario completado!';

  @override
  String get dailyChallengeSavingResults => 'Guardando tus resultados...';

  @override
  String get weeklyTopicScreenTitle => 'Tema de la semana';

  @override
  String weeklyTopicCoinsClaimed(int coins) {
    return '¡$coins monedas reclamadas!';
  }

  @override
  String get weeklyTopicRewardUnavailable =>
      'La recompensa ya fue reclamada o aún no está disponible.';

  @override
  String get weeklyTopicNoExclusiveReward =>
      'No hay recompensa exclusiva configurada para esta semana.';

  @override
  String weeklyTopicAvatarUnlocked(String emoji, String name) {
    return '¡$emoji $name desbloqueado!';
  }

  @override
  String get weeklyTopicFeaturedBadge => 'Tema de la semana destacado';

  @override
  String get weeklyTopicProgressTitle => 'Progreso';

  @override
  String get weeklyTopicRewardsTitle => 'Recompensas';

  @override
  String get weeklyTopicCoinRewardClaimed => 'Recompensa de monedas reclamada';

  @override
  String get weeklyTopicExclusiveClaimed => 'Recompensa exclusiva reclamada.';

  @override
  String get weeklyTopicExclusiveReady =>
      'Recompensa exclusiva lista para reclamar.';

  @override
  String get weeklyTopicExclusiveClaimedButton =>
      'Recompensa exclusiva reclamada';

  @override
  String get weeklyTopicCategoryMissing =>
      'Falta la categoría del tema de la semana.';

  @override
  String get weeklyTopicPlayButton => 'Jugar tema de la semana';

  @override
  String weeklyTopicCorrectAnswersProgress(int correct, int total) {
    return '$correct / $total respuestas correctas';
  }

  @override
  String weeklyTopicCoinRewardDescription(int threshold, int coins) {
    return '$threshold respuestas correctas: +$coins monedas';
  }

  @override
  String get weeklyTopicClaimCoinReward => 'Reclamar recompensa de monedas';

  @override
  String weeklyTopicCompletionRewardDescription(
      int threshold, String emoji, String name) {
    return '$threshold respuestas correctas: $emoji $name';
  }

  @override
  String get weeklyTopicClaimCompletionReward =>
      'Reclamar recompensa exclusiva';

  @override
  String weeklyTopicExclusiveLockedRounds(int threshold) {
    return 'Consigue $threshold respuestas correctas para desbloquear esta recompensa.';
  }

  @override
  String get weeklyTopicRoundResultTitle => 'Ronda completada';

  @override
  String weeklyTopicRoundResultBody(int correct, int total) {
    return 'Respondiste correctamente $correct de $total preguntas.';
  }

  @override
  String get weeklyTopicRoundResultButton => 'Continuar';

  @override
  String weeklyTopicRoundQuestionCount(int current, int total) {
    return 'Pregunta $current de $total';
  }

  @override
  String playCorrectCount(int correct) {
    return 'Correctas: $correct';
  }

  @override
  String get weeklyLeagueScreenTitle => 'Liga semanal';

  @override
  String weeklyLeagueErrorLoading(String error) {
    return 'Error cargando la liga semanal:\n$error';
  }

  @override
  String get weeklyLeagueNoScoresYet =>
      'Aún no hay puntajes semanales.\nJuega un reto diario para entrar en esta clasificación semanal.';

  @override
  String get weeklyLeagueRankingTitle => 'Clasificación semanal';

  @override
  String weeklyLeagueTierSuffix(String name) {
    return 'Liga $name';
  }

  @override
  String weeklyLeagueScoreLabel(int score) {
    return 'Puntaje semanal: $score';
  }

  @override
  String get weeklyLeagueDecayNote =>
      'Tu puntaje baja un 25% cada semana. Juega 3 Retos Diarios por semana para cobrar la recompensa completa de tu liga.';

  @override
  String weeklyLeagueResetIn(String time) {
    return 'Reinicio semanal en $time';
  }

  @override
  String get weeklyLeagueRewardHistoryButton => 'Historial de recompensas';

  @override
  String get weeklyLeaguePendingSeasonRewards =>
      'Recompensas semanales pendientes';

  @override
  String get weeklyLeagueOpenToSeeDetails =>
      'Abre Recompensas Semanales para ver tu puesto y monedas exactas.';

  @override
  String get weeklyLeagueViewDetails => 'Ver detalles';

  @override
  String get weeklyLeagueClaim => 'Reclamar';

  @override
  String get weeklyLeagueWeeklyRewardsTitle => 'Recompensas semanales';

  @override
  String weeklyLeagueTop1Reward(int coins) {
    return 'Top 1: $coins monedas + bono de ascenso';
  }

  @override
  String weeklyLeagueTop3Reward(int coins) {
    return 'Top 2-3: $coins monedas';
  }

  @override
  String weeklyLeagueTop10Reward(int coins) {
    return 'Top 10: $coins monedas';
  }

  @override
  String get weeklyLeagueResetHint =>
      'Al final de la semana, la clasificación se reinicia y las recompensas se pueden reclamar.';

  @override
  String weeklyLeagueLevelStreak(int level, int streak) {
    return 'Nivel $level  •  Racha $streak';
  }

  @override
  String get weeklyLeagueWeeklyLabel => 'Semanal';

  @override
  String weeklyLeagueClaimedRewards(int count, int coins) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡Reclamaste $count recompensas: +$coins monedas!',
      one: '¡Reclamaste 1 recompensa: +$coins monedas!',
    );
    return '$_temp0';
  }

  @override
  String get authGateConnectionError =>
      'No pudimos conectar con TriviaIA. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get achievementsTitle => 'Logros';

  @override
  String achievementsRewardClaimed(int coins, int xp) {
    return '🎉 Recompensa reclamada: +$coins monedas, +$xp XP';
  }

  @override
  String achievementsErrorLoading(String error) {
    return 'Error cargando logros:\n$error';
  }

  @override
  String get achievementsProgressTitle => 'Progreso de logros';

  @override
  String achievementsCompletedCount(int completed, int total) {
    return '$completed / $total completados';
  }

  @override
  String get achievementsClaimed => 'Reclamado';

  @override
  String get achievementsClaimReward => 'Reclamar recompensa';

  @override
  String get achievementsInProgress => 'En progreso';

  @override
  String achievementsCoinsPill(int coins) {
    return '+$coins monedas';
  }

  @override
  String get aiTopicsStatusReady => 'Listo';

  @override
  String get aiTopicsStatusFailed => 'Falló';

  @override
  String get aiTopicsStatusDeleted => 'Eliminado';

  @override
  String get aiTopicsStatusInvalid => 'Necesita reparación';

  @override
  String get aiTopicsStatusBlocked => 'Bloqueado';

  @override
  String get aiTopicsStatusPreparing => 'Preparando';

  @override
  String get aiTopicsTitle => 'Temas personalizados';

  @override
  String get aiTopicsCreateTopic => 'Crear tema';

  @override
  String aiTopicsErrorLoading(String error) {
    return 'Error cargando tus temas:\n$error';
  }

  @override
  String get aiTopicsUntitled => 'Tema sin título';

  @override
  String get aiTopicsDeleteTitle => '¿Eliminar tema?';

  @override
  String aiTopicsDeleteBody(String title) {
    return '¿Quieres quitar \"$title\" de tus temas personalizados?';
  }

  @override
  String get aiTopicsCancel => 'Cancelar';

  @override
  String get aiTopicsDelete => 'Eliminar';

  @override
  String aiTopicsLevelsQuestions(int levels, int questions) {
    return '$levels niveles • $questions preguntas';
  }

  @override
  String get aiTopicsUnavailableSubtitle =>
      'No se pudo generar este tema. Desliza para eliminarlo y recuperar tu costo.';

  @override
  String get aiTopicsFree => 'Gratis';

  @override
  String aiTopicsCoinsCost(int cost) {
    return '$cost monedas';
  }

  @override
  String get aiTopicsExpandMenuItem => 'Ampliar tema (+10 niveles)';

  @override
  String get aiTopicsRegenerateMenuItemPlain => 'Añadir más preguntas';

  @override
  String get aiTopicsRegenerateAllFull =>
      'Ya añadiste el máximo de preguntas a este tema.';

  @override
  String get aiTopicsRegenerateDialogTitle => 'Añadir más preguntas';

  @override
  String aiTopicsRegenerateDialogBody(String title, int cost, int coins) {
    return 'Esto genera preguntas nuevas para \"$title\" y las suma a las que ya tiene, para que al rejugar cada nivel te toquen preguntas distintas.\n\nCosto: $cost monedas\nTienes: $coins monedas';
  }

  @override
  String get aiTopicsRegenerateSuccess => 'Preguntas añadidas';

  @override
  String get aiTopicsExpandDialogTitle => 'Ampliar tema';

  @override
  String aiTopicsExpandDialogBody(String title, int cost, int coins) {
    return 'Agrega 10 niveles más a \"$title\".\n\nCosto: $cost monedas\nTienes: $coins monedas';
  }

  @override
  String get aiTopicsExpandSuccess => 'Tema ampliado';

  @override
  String get aiTopicsConfirm => 'Confirmar';

  @override
  String get aiTopicsEmptyTitle => 'Crea tu propio tema de trivia';

  @override
  String get aiTopicsEmptySubtitle =>
      'Elige cualquier tema que te guste y prepararemos una trivia solo para ti.';

  @override
  String get aiTopicsEmptyButton => 'Crear tema personalizado';

  @override
  String get createAiTopicEnterTopic => 'Ingresa un tema';

  @override
  String get createAiTopicCreated => 'Tema creado';

  @override
  String get createAiTopicSubtitle => 'Crea tu propia categoría de trivia';

  @override
  String get createAiTopicExamplesLabel => 'Ejemplos:';

  @override
  String get createAiTopicExamplesList =>
      '• Fórmula 1\n• Harry Potter\n• Películas de Marvel\n• Antiguo Egipto\n• Exploración espacial';

  @override
  String get createAiTopicFieldLabel => 'Tema';

  @override
  String get createAiTopicFieldHint => 'Ejemplo: Fórmula 1';

  @override
  String createAiTopicYouHaveCoins(int coins) {
    return 'Tienes $coins monedas';
  }

  @override
  String get createAiTopicFirstFree => '🎉 Tu primer tema es gratis';

  @override
  String createAiTopicCosts(int cost) {
    return 'Este tema cuesta $cost monedas';
  }

  @override
  String createAiTopicMissingCoins(int amount) {
    String _temp0 = intl.Intl.pluralLogic(
      amount,
      locale: localeName,
      other: 'Te faltan $amount monedas',
      one: 'Te falta 1 moneda',
    );
    return '$_temp0';
  }

  @override
  String get createAiTopicIncludesHint =>
      'Incluye 10 niveles con 10 preguntas cada uno, preparados de a poco mientras juegas.';

  @override
  String get createAiTopicCreatingButton => 'Creando...';

  @override
  String get createAiTopicPopularSectionTitle => 'Temas populares';

  @override
  String get createAiTopicPopularSectionHint =>
      'Elige un tema ya creado por otros jugadores y ahorra monedas';

  @override
  String createAiTopicPopularUsedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usado $count veces',
      one: 'Usado 1 vez',
    );
    return '$_temp0';
  }

  @override
  String createAiTopicPopularCostLabel(int cost) {
    return '$cost monedas';
  }

  @override
  String get createAiTopicPopularSelectedHint =>
      '🔥 Tema popular seleccionado: costo con descuento';

  @override
  String get createAiTopicExistingSelectedHint =>
      '🏷️ Tema ya existente: costo con descuento';

  @override
  String get createAiTopicPopularBadgeTooltip => 'Tema popular';

  @override
  String get createAiTopicExistingBadgeTooltip =>
      'Tema ya existente, con descuento';

  @override
  String get createAiTopicNewBadgeTooltip =>
      'Tema nuevo, lo prepararemos para ti';

  @override
  String get createAiTopicFreeLabel => 'Gratis';

  @override
  String get homeLivesLabel => 'Vidas';

  @override
  String homeResumeTitle(String name) {
    return 'Sigue en $name';
  }

  @override
  String homeResumeSubtitle(int level) {
    return 'Tu próximo reto: nivel $level';
  }

  @override
  String homeResumeAction(int level) {
    return 'Jugar nivel $level';
  }

  @override
  String get homeRetryTitle => 'Vuelve a intentarlo';

  @override
  String homeRetrySubtitle(String name, int level, int correct, int total) {
    return '$name · Nivel $level: $correct/$total aciertos';
  }

  @override
  String get homeDailySubtitle => 'Contrarreloj: responde todas las que puedas';

  @override
  String get homePlayAction => 'Jugar';

  @override
  String get homeFindRivalTitle => 'Buscar rival';

  @override
  String get homeFindRivalSubtitle => 'Partidas 1 vs 1 en vivo o por turnos';

  @override
  String homeFreeTopicPasses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count temas gratis',
      one: '1 tema gratis',
    );
    return '$_temp0';
  }

  @override
  String soloCategoryLevels(int passed, int total) {
    return '$passed/$total niveles';
  }

  @override
  String get dailyAnswerSendFailed =>
      'No se pudo enviar tu respuesta. Tócala de nuevo.';

  @override
  String get homeLivesUnavailable => 'No se pudieron cargar tus vidas.';

  @override
  String get createAiTopicSearchingButton => 'Buscando temas similares...';

  @override
  String get createAiTopicSuggestingButton => 'Buscando sugerencias...';

  @override
  String get createAiTopicBlockedMessage =>
      'No se pudo generar ese tema. Intenta con otro título.';

  @override
  String get createAiTopicMatchesFoundTitle => 'Encontramos temas similares';

  @override
  String get createAiTopicMatchesFoundHint =>
      'Elige uno para jugarlo al instante, o crea el tuyo como tema nuevo.';

  @override
  String get createAiTopicNoneOfTheseButton =>
      'Ninguno de estos, crear tema nuevo';

  @override
  String get createAiTopicBackButton => 'Volver';

  @override
  String get createAiTopicAiSuggestionsTitle => 'Sugerencias para ti';

  @override
  String get createAiTopicAiSuggestionsHint =>
      'Elige una de estas opciones para crear tu tema — así evitamos errores de tipeo o temas demasiado vagos para generar buenas preguntas.';

  @override
  String get createAiTopicSuggestionsUnavailableTitle =>
      'No pudimos sugerir temas';

  @override
  String get createAiTopicSuggestionsUnavailableHint =>
      'Puedes crear tu tema tal como lo escribiste, o intentar las sugerencias otra vez.';

  @override
  String get createAiTopicRetrySuggestionsButton => 'Reintentar sugerencias';

  @override
  String get coinShopTitle => 'Comprar monedas';

  @override
  String get storeTabTitle => 'Tienda';

  @override
  String coinShopPurchaseSuccess(int coins) {
    return '+$coins monedas';
  }

  @override
  String get coinShopPurchaseFailed => 'La compra no se completó.';

  @override
  String get coinShopPurchaseCanceled => 'Compra cancelada.';

  @override
  String get coinShopUnavailableTitle => 'Tienda no disponible';

  @override
  String get coinShopUnavailableBody =>
      'No pudimos conectar con la tienda de tu teléfono. Inténtalo más tarde.';

  @override
  String get coinShopPurchasePending =>
      'Tu pago está pendiente. Recibirás las monedas cuando se confirme.';

  @override
  String coinShopCoinsAmount(int coins) {
    return '$coins monedas';
  }

  @override
  String get coinShopBuyButton => 'Comprar';

  @override
  String get coinShopCoinsSectionTitle => 'Monedas';

  @override
  String get lifeShopHint =>
      'Se recuperan solas con el tiempo, o recarga una al instante.';

  @override
  String get lifeShopBuyOne => '+1 vida';

  @override
  String get dailyGiftTitle => '🎁 Regalo diario';

  @override
  String get dailyGiftDetail => 'Por conectarte hoy. ¡Vuelve mañana por otro!';

  @override
  String dailyGiftStreakBonus(int gift, int bonus, int days) {
    return '$gift por conectarte hoy + $bonus por tu racha de $days días';
  }

  @override
  String get levelUpTitle => '¡Subiste de nivel!';

  @override
  String levelUpLabel(int level) {
    return 'Nivel $level';
  }

  @override
  String get leagueUpTitle => '¡Subiste de liga!';

  @override
  String leagueUpRank(int rank) {
    return 'Vas en el puesto $rank de tu liga';
  }

  @override
  String get pvpLeagueUpTitle => '¡Subiste de liga en PvP!';

  @override
  String pvpLeagueUpDetail(int rating) {
    return '$rating MMR';
  }

  @override
  String get rankUpTitle => '¡Subiste en la clasificación!';

  @override
  String rankUpLabel(int rank) {
    return 'Puesto $rank';
  }

  @override
  String rankUpFrom(int previous) {
    return 'Estabas en el puesto $previous';
  }

  @override
  String get rankUpFirst => 'Tu primer puesto de esta semana';

  @override
  String get purchaseDoneTitle => '¡Compra realizada!';

  @override
  String purchaseStarterDetail(int freezes) {
    return '+$freezes protectores de racha';
  }

  @override
  String get purchaseStreakFreezeLabel => '+1 protector de racha';

  @override
  String get purchaseStreakFreezeDetail => 'Tu racha aguanta un día sin jugar';

  @override
  String get purchaseThemeDetail => 'Tema desbloqueado';

  @override
  String sharePvpWin(int mine, int theirs, String opponent) {
    return '¡Le gané $mine a $theirs a $opponent en TriviaIA! ¿Quién se atreve?';
  }

  @override
  String sharePvpDraw(int mine, int theirs, String opponent) {
    return 'Empaté $mine a $theirs con $opponent en TriviaIA. ¿Quién desempata?';
  }

  @override
  String sharePvpLoss(String opponent, int theirs, int mine) {
    return '$opponent me ganó $theirs a $mine en TriviaIA. ¡Quiero la revancha!';
  }

  @override
  String shareTopicHalf(String topic) {
    return '¡Voy por la mitad de mi tema «$topic» en TriviaIA!';
  }

  @override
  String shareTopicComplete(int levels, String topic) {
    return '¡Completé los $levels niveles de mi tema «$topic» en TriviaIA!';
  }

  @override
  String get shareMilestone => 'Compartir mi logro';

  @override
  String get aiTopicReminderTitle => 'Tu tema te espera';

  @override
  String aiTopicReminderBody(int levels, String topic) {
    String _temp0 = intl.Intl.pluralLogic(
      levels,
      locale: localeName,
      other: 'Te quedan $levels niveles de «$topic».',
      one: 'Te queda 1 nivel de «$topic».',
    );
    return '$_temp0';
  }

  @override
  String get aiTopicCompleteTitle => '¡Completaste este tema!';

  @override
  String get aiTopicCompleteBody =>
      'Extiéndelo con 10 niveles nuevos y sigue jugando.';

  @override
  String get offlineTitle => 'Sin conexión';

  @override
  String get offlineBody =>
      'Hasta que vuelvas a conectarte solo puedes jugar rondas de práctica. No gastan vidas y no dan monedas, experiencia ni avance en los niveles.';

  @override
  String get offlineAutoReturn =>
      'Cuando vuelva la conexión, el juego sigue donde lo dejaste.';

  @override
  String get offlinePractise => 'Jugar una ronda de práctica';

  @override
  String get offlineNoPack =>
      'Todavía no hay preguntas de práctica en este teléfono. Se descargan solas la próxima vez que abras TriviaIA con conexión.';

  @override
  String get practiceTitle => 'Práctica';

  @override
  String get practiceBadge => 'RONDA DE PRÁCTICA';

  @override
  String get practiceResultTitle => 'Ronda terminada';

  @override
  String practiceResultScore(int correct, int total) {
    return '$correct de $total correctas';
  }

  @override
  String get practiceResultNote =>
      'La práctica no da monedas, experiencia ni avance.';

  @override
  String get practiceAgain => 'Otra ronda';

  @override
  String get practiceExit => 'Salir';

  @override
  String get practiceBackOnline => 'Ya tienes conexión.';

  @override
  String get practiceBackToGame => 'Volver al juego';

  @override
  String get licensesIntro =>
      'TriviaIA está hecha con software y tipografías de código abierto. Gracias a quienes los crean y los mantienen.';

  @override
  String licensesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licencias',
      one: '1 licencia',
    );
    return '$_temp0';
  }

  @override
  String get coinsEarnedTitle => '¡Ganaste!';

  @override
  String get coinPackBestValue => 'MEJOR VALOR';

  @override
  String coinPackBonus(int percent) {
    return '+$percent%';
  }

  @override
  String coinPackAiTopics(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Alcanza para $count temas con IA',
      one: 'Alcanza para 1 tema con IA',
    );
    return '$_temp0';
  }

  @override
  String get starterPackTitle => 'Paquete de inicio';

  @override
  String get starterPackOnce => 'OFERTA ÚNICA';

  @override
  String starterPackContents(int coins, int freezes) {
    return '$coins monedas + $freezes protectores de racha';
  }

  @override
  String starterPackBuy(String price) {
    return 'Comprar por $price';
  }

  @override
  String starterPackPurchaseSuccess(int coins, int freezes) {
    return '¡Paquete de inicio! +$coins monedas y +$freezes protectores de racha';
  }

  @override
  String get shareResult => 'Compartir resultado';

  @override
  String shareLevelMessage(int correct, int total, String topic) {
    return 'Acerté $correct de $total en $topic jugando TriviaIA 🧠 ¿Me superas?';
  }

  @override
  String shareLevelMessageNoTopic(int correct, int total) {
    return 'Acerté $correct de $total jugando TriviaIA 🧠 ¿Me superas?';
  }

  @override
  String leagueGoalPass(int points, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Te faltan $points puntos para pasar a $name',
      one: 'Te falta 1 punto para pasar a $name',
    );
    return '$_temp0';
  }

  @override
  String leagueGoalFirstLead(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Vas primero, con $points puntos de ventaja',
      one: 'Vas primero, con 1 punto de ventaja',
    );
    return '$_temp0';
  }

  @override
  String get leagueGoalFirstTied =>
      'Vas primero, pero empatado. Un reto más te despega.';

  @override
  String get leagueGoalFirstAlone =>
      'Vas primero. Sigue sumando para que nadie te alcance.';

  @override
  String get notificationsViewLeague => 'Ver la liga';

  @override
  String get streakFreezeTitle => 'Protector de racha';

  @override
  String streakFreezeHeld(int held, int max) {
    return 'Tienes $held de $max';
  }

  @override
  String get streakFreezeHint =>
      'Si un día no juegas el reto diario, un protector se gasta solo y tu racha sigue.';

  @override
  String get streakFreezeFull =>
      'Ya tienes el máximo. Se gastan solos el día que no juegues el reto diario.';

  @override
  String get streakFreezeBought => '🛡️ Protector de racha comprado';

  @override
  String streakFreezeUsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '🛡️ $count protectores salvaron tu racha',
      one: '🛡️ Un protector salvó tu racha',
    );
    return '$_temp0';
  }

  @override
  String get missionsTitle => 'Misiones de hoy';

  @override
  String missionCorrect(int count) {
    return 'Acierta $count preguntas';
  }

  @override
  String missionSoloLevels(int count) {
    return 'Completa $count niveles';
  }

  @override
  String get missionPlayDaily => 'Juega el reto diario';

  @override
  String get missionWeeklyRound => 'Juega una ronda del tema de la semana';

  @override
  String missionStreakLevel(int count) {
    return 'Encadena $count aciertos seguidos en un nivel';
  }

  @override
  String missionGreatLevel(int percent) {
    return 'Termina un nivel con $percent% o más de aciertos';
  }

  @override
  String get missionsOpenChest => 'Abrir el cofre';

  @override
  String missionsChestHint(int coins, int xp) {
    return 'Completa las tres y abre el cofre: +$coins monedas y +$xp XP.';
  }

  @override
  String get missionsChestOpened =>
      '¡Cofre abierto! Mañana hay misiones nuevas.';

  @override
  String missionsChestReward(int coins, int xp) {
    return '🎁 Cofre abierto: +$coins monedas y +$xp XP';
  }

  @override
  String answerStreakMilestone(int streak) {
    return '🔥 ¡Racha de $streak!';
  }

  @override
  String answerStreakBonusNote(int streak, int xp) {
    return '🔥 Racha de $streak aciertos: +$xp XP incluidos';
  }

  @override
  String adWatchForLives(int lives) {
    return 'Ver anuncio: +$lives vidas';
  }

  @override
  String get adFreeCoinsTitle => 'Monedas gratis';

  @override
  String adFreeCoinsSubtitle(int coins, int left) {
    return '+$coins monedas por anuncio · quedan $left hoy';
  }

  @override
  String get adWatchShort => 'Ver anuncio';

  @override
  String get adRewardOnItsWay =>
      '🎁 ¡Listo! Tu recompensa llega en unos segundos.';

  @override
  String get adUnavailable =>
      'No hay anuncios disponibles ahora. Inténtalo más tarde.';

  @override
  String get adCapReached => 'Ya usaste los anuncios de hoy. Vuelven mañana.';

  @override
  String get themeShopSectionTitle => 'Temas';

  @override
  String get themeShopSectionSubtitle => 'Cambia el aspecto de todo el juego.';

  @override
  String get themeShopEquip => 'Usar';

  @override
  String get themeShopEquipped => 'En uso';

  @override
  String themeShopPriceButton(int coins) {
    return '$coins';
  }

  @override
  String get themeShopNotEnoughCoins => 'Te faltan monedas para este tema.';

  @override
  String themeShopConfirmTitle(String theme) {
    return '¿Comprar $theme?';
  }

  @override
  String themeShopConfirmBody(int price, int coins) {
    return 'Cuesta $price monedas. Tienes $coins.';
  }

  @override
  String get themeShopConfirmBuy => 'Comprar';

  @override
  String themeShopPurchased(String theme) {
    return '¡$theme desbloqueado!';
  }

  @override
  String get themeNameDefault => 'Clásico';

  @override
  String get themeDescriptionDefault => 'El aspecto original de TriviaIA.';

  @override
  String get themeNamePlayful => 'Juguetón';

  @override
  String get themeDescriptionPlayful =>
      'Contornos marcados y sombras sólidas: todo se siente como una ficha de juego.';

  @override
  String get themeNameOcean => 'Océano';

  @override
  String get themeDescriptionOcean =>
      'Turquesa y coral, sobre un fondo fresco.';

  @override
  String get themeNameSunset => 'Atardecer';

  @override
  String get themeDescriptionSunset => 'Rosa y naranja, sobre un fondo cálido.';

  @override
  String get themeNameForest => 'Bosque';

  @override
  String get themeDescriptionForest => 'Verde y dorado, sobre un fondo suave.';

  @override
  String get themeNameNight => 'Noche';

  @override
  String get themeDescriptionNight =>
      'Fondo oscuro con los colores de siempre, para jugar de noche sin deslumbrarte.';

  @override
  String get themeNameSpace => 'Espacio';

  @override
  String get themeDescriptionSpace =>
      'Un cielo estrellado detrás de cada pantalla, íconos espaciales y paneles con brillo de neón.';

  @override
  String get themeNameVintage => 'Vintage';

  @override
  String get themeDescriptionVintage =>
      'Papel envejecido, tinta sepia y titulares de imprenta antigua.';

  @override
  String get themeNameApocalypse => 'Apocalipsis';

  @override
  String get themeDescriptionApocalypse =>
      'Concreto agrietado, óxido y letras de esténcil. Íconos para sobrevivir al fin del mundo.';

  @override
  String get themeNameCyberpunk => 'Cyberpunk';

  @override
  String get themeDescriptionCyberpunk =>
      'Neón sobre una ciudad de noche, paneles con fallo de señal y letra de pantalla futurista.';

  @override
  String get themeNameSteampunk => 'Steampunk';

  @override
  String get themeDescriptionSteampunk =>
      'Latón, cobre y engranajes, con placas remachadas y letras grabadas de taller victoriano.';

  @override
  String get themeNameChristmas => 'Navidad';

  @override
  String get themeDescriptionChristmas =>
      'Nieve cayendo sobre una noche de pinos, en rojo, dorado y verde, con íconos navideños.';

  @override
  String get themeNameSketch => 'Boceto';

  @override
  String get themeDescriptionSketch =>
      'Todo el juego en blanco y negro, como dibujado a lápiz en un cuaderno.';

  @override
  String get themePreviewButton => 'Vista previa';

  @override
  String get themePreviewIntro => 'Así se ve el juego con este tema.';

  @override
  String get themePreviewLevel => 'Nivel 3 · Astronomía';

  @override
  String get themePreviewQuestion =>
      '¿Qué planeta es conocido como el planeta rojo?';

  @override
  String get themePreviewAnswerVenus => 'Venus';

  @override
  String get themePreviewAnswerMars => 'Marte';

  @override
  String get themePreviewAnswerJupiter => 'Júpiter';

  @override
  String get themePreviewAnswerSaturn => 'Saturno';

  @override
  String get themePreviewNext => 'Siguiente';

  @override
  String get themePreviewClose => 'Cerrar';

  @override
  String get notificationsChallengeDeclined => 'Reto rechazado';

  @override
  String get notificationsFriendRequestAccepted => 'Solicitud aceptada';

  @override
  String get notificationsFriendRequestRejected => 'Solicitud rechazada';

  @override
  String get notificationsContinue => 'Continuar';

  @override
  String get notificationsViewResult => 'Ver resultado';

  @override
  String get notificationsView => 'Ver';

  @override
  String get notificationsOpen => 'Abrir';

  @override
  String get notificationsOpenLobby => 'Abrir sala';

  @override
  String get notificationsTitle => 'Notificaciones';

  @override
  String get notificationsReadAll => 'Marcar todas';

  @override
  String notificationsErrorLoading(String error) {
    return 'Error cargando notificaciones:\n$error';
  }

  @override
  String get notificationsFallbackTitle => 'Notificación';

  @override
  String notificationsChallengerPrefix(String name) {
    return '👤 $name';
  }

  @override
  String notificationsCategoryLine(String category) {
    return '🎯 Categoría: $category';
  }

  @override
  String notificationsQuestionsLine(String count) {
    return '❓ Preguntas: $count';
  }

  @override
  String notificationsTimeLine(String seconds) {
    return '⏱ Tiempo: $seconds seg';
  }

  @override
  String get notificationsEmptyState => 'Aún no tienes notificaciones.';

  @override
  String get presenceStatusOnline => 'En línea';

  @override
  String get presenceStatusInMatch => 'En partida';

  @override
  String get presenceStatusSearching => 'Buscando partida';

  @override
  String get friendsOfflineLabel => 'Sin conexión';

  @override
  String get friendsLastSeenJustNow => 'Visto justo ahora';

  @override
  String friendsLastSeenMinutes(int minutes) {
    return 'Visto hace ${minutes}m';
  }

  @override
  String friendsLastSeenHours(int hours) {
    return 'Visto hace ${hours}h';
  }

  @override
  String get friendsEnterUsername => 'Escribe un username para buscar.';

  @override
  String get friendsRequestSent => 'Solicitud enviada';

  @override
  String get friendsActionCompleted => 'Acción completada';

  @override
  String get friendsTitle => 'Amigos';

  @override
  String get friendsSearchTab => 'Buscar';

  @override
  String get friendsFriendsTab => 'Amigos';

  @override
  String get friendsSentTab => 'Enviadas';

  @override
  String get friendsReceivedTab => 'Recibidas';

  @override
  String get friendsUsernameLabel => 'Nombre de usuario';

  @override
  String get friendsNoPlayersFound =>
      'No se encontraron jugadores con ese username.';

  @override
  String friendsErrorLoadingFriends(String error) {
    return 'Error cargando amigos:\n$error';
  }

  @override
  String get friendsLoadingFriends => 'Cargando amigos...';

  @override
  String get friendsNoFriendsYet => 'Todavía no tienes amigos agregados.';

  @override
  String get friendsChallengeLaterHint => 'Jugará cuando se conecte';

  @override
  String friendsTodayScore(int score) {
    return 'Hoy: $score pts';
  }

  @override
  String get friendsNotPlayedToday => 'Aún no jugó hoy';

  @override
  String friendsErrorLoadingSent(String error) {
    return 'Error cargando solicitudes enviadas:\n$error';
  }

  @override
  String get friendsLoadingSent => 'Cargando solicitudes enviadas...';

  @override
  String get friendsNoSentRequests =>
      'No tienes solicitudes enviadas pendientes.';

  @override
  String get friendsPending => 'Pendiente';

  @override
  String get friendsSentStatus => 'Enviado';

  @override
  String friendsErrorLoadingReceived(String error) {
    return 'Error cargando solicitudes:\n$error';
  }

  @override
  String get friendsLoadingReceived => 'Cargando solicitudes...';

  @override
  String get friendsNoReceivedRequests => 'No tienes solicitudes pendientes.';

  @override
  String get friendsWantsToAddYou => 'Quiere agregarte';

  @override
  String get friendsReject => 'Rechazar';

  @override
  String get friendsAccept => 'Aceptar';

  @override
  String get friendsAlreadyFriend => 'Ya es tu amigo';

  @override
  String get friendsWantsToAddYouTile => 'Te quiere agregar';

  @override
  String get friendsPlayerFound => 'Jugador encontrado';

  @override
  String get friendsAddButton => 'Agregar';

  @override
  String get onboardingWelcomeTitle => '¡Bienvenido a TriviaIA!';

  @override
  String get onboardingWelcomeBody =>
      'Responde preguntas de trivia, compite contra otros jugadores y sube de nivel cada día.';

  @override
  String get onboardingLivesTitle => 'Tus vidas';

  @override
  String get onboardingLivesBody =>
      'Tienes 10 vidas. Cada una se recupera sola cada 3 minutos, o puedes comprarla al instante con monedas si no quieres esperar.';

  @override
  String get onboardingCoinsTitle => 'Monedas y racha diaria';

  @override
  String get onboardingCoinsBody =>
      'Gana monedas y XP jugando. Vuelve cada día al reto diario para mantener tu racha y ganar recompensas extra.';

  @override
  String get onboardingSkip => 'Saltar';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingPlayFirstDaily => 'Jugar mi primer reto diario';

  @override
  String get spotlightGotIt => 'Entendido';

  @override
  String navTourTapPrompt(String tab) {
    return 'Toca $tab para abrir esta sección';
  }

  @override
  String navTourProgress(int step, int total) {
    return '$step de $total';
  }

  @override
  String get navTourNext => 'Siguiente';

  @override
  String get navTourDone => '¡A jugar!';

  @override
  String get navTourSkip => 'Saltar tutorial';

  @override
  String get navTourHomeName => 'Inicio';

  @override
  String get navTourHomeTitle => 'Inicio: tu propio tema';

  @override
  String get navTourHomeBody =>
      'Aquí está lo que hace única a TriviaIA: ✨ Temas personalizados. Escribe cualquier tema —tu serie favorita, tu equipo, tu carrera— y armamos una trivia solo para ti. ¡Tu primer tema es gratis! También encontrarás el Reto diario: 2 minutos, una vez al día.';

  @override
  String get navTourSoloTitle => 'Solo: niveles por categoría';

  @override
  String get navTourSoloBody =>
      'Juega niveles de Cine, Historia, Deportes y muchas categorías más. Cada nivel que superas desbloquea el siguiente y te da monedas y XP. Las respuestas incorrectas te cuestan vidas, que se recuperan solas con el tiempo.';

  @override
  String get navTourPvpTitle => 'PvP: duelos contra otros jugadores';

  @override
  String get navTourPvpBody =>
      'Enfréntate a otros jugadores en vivo o por turnos. Cada victoria sube tu puntuación y te lleva a ligas más altas, con mejores recompensas.';

  @override
  String get navTourFriendsTitle => 'Amigos: ¡rétalos!';

  @override
  String get navTourFriendsBody =>
      'Busca a tus amigos por su nombre de usuario, agrégalos y rétalos a un duelo de trivia. Si no están conectados, juegan por turnos cuando puedan. ¡Demuestra quién sabe más!';

  @override
  String get navTourStoreTitle => 'Tienda: tus monedas';

  @override
  String get navTourStoreBody =>
      'Todo lo que juegas te da monedas. Guárdalas para crear más temas personalizados cuando uses tu tema gratis, o úsalas aquí para cambiar el estilo de la app con temas visuales. Si quieres más, también puedes comprarlas.';

  @override
  String get spotlightPvpTitle => 'Duelos 1 vs 1';

  @override
  String get spotlightPvpBody =>
      'Reta a otros jugadores en tiempo real o por turnos. Ganar sube tu puntuación y te acerca a la siguiente liga, con más recompensas.';

  @override
  String get spotlightWeeklyTopicTitle => 'Tema de la semana';

  @override
  String get spotlightWeeklyTopicBody =>
      'Cada semana rota una categoría especial. Responde rondas para ganar monedas y un avatar exclusivo antes de que termine la semana.';

  @override
  String get spotlightAchievementsTitle => 'Logros';

  @override
  String get spotlightAchievementsBody =>
      'Cumple objetivos jugando y reclama su recompensa en monedas y XP tocando la tarjeta cuando esté completa.';

  @override
  String get spotlightFramesTitle => 'Marcos de perfil';

  @override
  String get spotlightFramesBody =>
      'Personaliza tu avatar con marcos que desbloqueas al subir de liga en PvP.';

  @override
  String get spotlightAiTopicsGuidedTitle => 'Buscamos antes de crear';

  @override
  String get spotlightAiTopicsGuidedBody =>
      'Al crear un tema primero buscamos si ya existe uno parecido: si lo eliges, pagas menos porque reutilizamos sus preguntas. Si no, te proponemos opciones bien escritas para que elijas una.';

  @override
  String get spotlightAiTopicsPopularTitle => 'Temas populares';

  @override
  String get spotlightAiTopicsPopularBody =>
      'Estos temas ya los crearon otros jugadores, así que puedes jugarlos con descuento en lugar de pagar el costo completo de un tema nuevo.';

  @override
  String get notificationBellTooltip => 'Notificaciones';

  @override
  String get buyCoinsButtonLabel => 'Comprar monedas';

  @override
  String profileErrorLoadingMatchHistory(String error) {
    return 'Error cargando historial de partidas:\n$error';
  }

  @override
  String get serviceEnterUsername => 'Escribe un nombre de usuario.';

  @override
  String get serviceConnectionTimeout =>
      'No se pudo conectar. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get serviceInvalidUser => 'Usuario inválido.';

  @override
  String get serviceCannotAddSelf => 'No puedes agregarte a ti mismo.';

  @override
  String get serviceInvalidRequest => 'Solicitud inválida.';

  @override
  String get serviceCouldNotAcceptRequest => 'No se pudo aceptar la solicitud.';

  @override
  String get serviceCouldNotRejectRequest =>
      'No se pudo rechazar la solicitud.';

  @override
  String get serviceInvalidFriend => 'Amigo inválido.';

  @override
  String get serviceCouldNotRemoveFriend => 'No se pudo eliminar al amigo.';

  @override
  String get serviceFriendRequestNotifTitle => 'Nueva solicitud de amistad';

  @override
  String serviceFriendRequestNotifBody(String name) {
    return '$name quiere agregarte como amigo.';
  }

  @override
  String serviceRankedCooldown(String remaining) {
    return 'Abandonaste una partida clasificatoria y debes esperar. Intenta de nuevo en $remaining.';
  }

  @override
  String get serviceRoomNotFound => 'Sala no existe';

  @override
  String get serviceNotInRoom => 'No estás dentro de esta sala';

  @override
  String get serviceMatchNotFound => 'Partida no encontrada';

  @override
  String get serviceChallengedUidEmpty => 'No se pudo elegir a ese jugador.';

  @override
  String get serviceCannotChallengeSelfNoPeriod =>
      'No puedes retarte a ti mismo';

  @override
  String get serviceChallengeNotFound => 'Reto no encontrado';

  @override
  String get serviceNotYourChallenge => 'No perteneces a este reto';

  @override
  String servicePoolEmptyForCategory(String categoryId) {
    return 'Pool vacío para $categoryId';
  }

  @override
  String get serviceNoActiveCategories => 'No hay categorías activas';

  @override
  String get serviceRematchRequestedTitle => 'Revancha solicitada';

  @override
  String serviceRematchRequestedBody(String name) {
    return '$name quiere la revancha.';
  }

  @override
  String get serviceNewAsyncChallengeTitle => 'Nuevo reto asíncrono';

  @override
  String serviceNewAsyncChallengeBody(String name) {
    return '$name te retó a una partida 1 vs 1.';
  }

  @override
  String get serviceYourTurnTitle => 'Tu turno';

  @override
  String serviceYourTurnBody(String name) {
    return '$name terminó su partida asíncrona. Ahora es tu turno.';
  }

  @override
  String get serviceCannotChallengeSelfPeriod =>
      'No puedes retarte a ti mismo.';

  @override
  String get serviceInviteNotFound => 'La invitación ya no existe.';

  @override
  String get serviceCannotAcceptInvite => 'No puedes aceptar esta invitación.';

  @override
  String get serviceInviteNoLongerAvailable =>
      'Esta invitación ya no está disponible.';

  @override
  String get serviceNoQuestionsForCategory =>
      'No hay preguntas disponibles para esta categoría.';

  @override
  String get serviceNoActiveCategoriesAvailable =>
      'No hay categorías activas disponibles.';

  @override
  String get serviceSeasonRewardNotificationTitle =>
      'Recompensa semanal disponible';

  @override
  String get serviceSeasonRewardNotificationBody =>
      'Tu recompensa de la liga semanal está lista para reclamar.';

  @override
  String get serviceRealtimeChallengeTitle => 'Reto en tiempo real';

  @override
  String serviceRealtimeChallengeBody(String name) {
    return '$name te invitó a una partida 1 vs 1 en tiempo real.';
  }

  @override
  String get serviceRealtimeInviteAcceptedTitle =>
      'Invitación en tiempo real aceptada';

  @override
  String serviceRealtimeInviteAcceptedBody(String name) {
    return '$name aceptó tu reto en tiempo real.';
  }

  @override
  String get achievementFirstPvpWinTitle => 'Primera victoria en duelo';

  @override
  String get achievementFirstPvpWinDescription =>
      'Gana tu primera partida 1 vs 1.';

  @override
  String get achievementPvpWins10Title => 'Duelista';

  @override
  String get achievementPvpWins10Description => 'Gana 10 partidas 1 vs 1.';

  @override
  String get achievementPvpStreak5Title => 'En racha';

  @override
  String get achievementPvpStreak5Description =>
      'Alcanza una racha de 5 victorias en 1 vs 1.';

  @override
  String get achievementSoloLevels10Title => 'Explorador solitario';

  @override
  String get achievementSoloLevels10Description =>
      'Completa 10 niveles en solitario.';

  @override
  String get achievementDailyStreak7Title => 'Hábito semanal';

  @override
  String get achievementDailyStreak7Description =>
      'Alcanza una racha de 7 días en el reto diario.';

  @override
  String get achievementFriends5Title => 'Jugador social';

  @override
  String get achievementFriends5Description => 'Agrega 5 amigos.';

  @override
  String get achievementPvpWins25Title => 'Veterano de duelos';

  @override
  String get achievementPvpWins25Description => 'Gana 25 partidas 1 vs 1.';

  @override
  String get achievementSoloLevels25Title => 'Maestro solitario';

  @override
  String get achievementSoloLevels25Description =>
      'Aprueba 25 niveles del modo Solo.';

  @override
  String get achievementDailyStreak21Title => 'Constancia de hierro';

  @override
  String get achievementDailyStreak21Description =>
      'Alcanza una racha de 21 días en el Desafío Diario.';

  @override
  String get achievementFriends10Title => 'Círculo social';

  @override
  String get achievementFriends10Description => 'Agrega 10 amigos.';

  @override
  String get achievementWeeklyTopics3Title => 'Explorador semanal';

  @override
  String get achievementWeeklyTopics3Description =>
      'Completa 3 Temas Semanales.';

  @override
  String get achievementCategoriesExplored5Title => 'Mente curiosa';

  @override
  String get achievementCategoriesExplored5Description =>
      'Aprueba al menos un nivel en 5 categorías fijas distintas del modo Solo (no incluye temas personalizados).';

  @override
  String get serviceAchievementNotFound => 'Logro no encontrado.';

  @override
  String get serviceCouldNotClaimReward => 'No se pudo reclamar la recompensa.';

  @override
  String get serviceCouldNotCreateTopic => 'No se pudo crear el tema.';

  @override
  String get serviceCouldNotRegenerateQuestions =>
      'No se pudieron regenerar las preguntas.';

  @override
  String get serviceCouldNotExpandTopic => 'No se pudo ampliar el tema.';

  @override
  String get serviceCouldNotSearchTopics =>
      'No se pudieron buscar temas similares.';

  @override
  String get serviceCouldNotSuggestTopics =>
      'No se pudieron obtener sugerencias.';

  @override
  String get pvpWindowSameLeagueLabel => 'Misma liga';

  @override
  String get pvpWindowSameLeagueDescription =>
      'Buscando primero un rival muy cercano a tu MMR.';

  @override
  String get pvpWindowNearbyLeaguesLabel => 'Ligas cercanas';

  @override
  String get pvpWindowNearbyLeaguesDescription =>
      'Ampliando a jugadores de ligas vecinas.';

  @override
  String get pvpWindowExpandedRangeLabel => 'Rango ampliado';

  @override
  String get pvpWindowExpandedRangeDescription =>
      'Priorizando encontrar partida sin perder competitividad.';

  @override
  String get pvpWindowAnyOpponentLabel => 'Cualquier rival disponible';

  @override
  String get pvpWindowAnyOpponentDescription =>
      'Ahora se prioriza que puedas jugar sin quedarte esperando.';

  @override
  String get weeklyRewardChampionBonus => '¡Bono de campeón!';

  @override
  String get weeklyRewardTop3Bonus => '¡Bono top 3!';

  @override
  String get weeklyRewardTop10Bonus => '¡Bono top 10!';

  @override
  String get weeklyRewardGenericBonus => 'Recompensa de liga semanal';

  @override
  String get playerActionsReport => 'Reportar jugador';

  @override
  String get playerActionsBlock => 'Bloquear jugador';

  @override
  String get playerActionsUnblock => 'Desbloquear jugador';

  @override
  String reportPlayerTitle(String name) {
    return 'Reportar a $name';
  }

  @override
  String get reportPlayerSubtitle => '¿Qué pasó? Revisamos cada reporte.';

  @override
  String get reportReasonOffensiveName => 'Nombre ofensivo';

  @override
  String get reportReasonCheating => 'Hace trampa';

  @override
  String get reportReasonSpam => 'Spam o acoso';

  @override
  String get reportReasonOther => 'Otro motivo';

  @override
  String get reportDetailsHint => 'Cuéntanos más (opcional)';

  @override
  String get reportSend => 'Enviar reporte';

  @override
  String get reportSent => 'Gracias. Revisaremos el reporte.';

  @override
  String blockPlayerTitle(String name) {
    return '¿Bloquear a $name?';
  }

  @override
  String get blockPlayerBody =>
      'No podrá enviarte solicitudes de amistad, invitaciones ni retos, y no te tocará como rival en Buscar rival. Si son amigos, dejarán de serlo. No se le avisa.';

  @override
  String get blockPlayerConfirm => 'Bloquear';

  @override
  String playerBlocked(String name) {
    return '$name está bloqueado.';
  }

  @override
  String playerUnblocked(String name) {
    return '$name ya no está bloqueado.';
  }

  @override
  String get blockedPlayersTitle => 'Jugadores bloqueados';

  @override
  String get blockedPlayersEmpty => 'No has bloqueado a nadie.';

  @override
  String get usernameNotAllowed => 'Ese nombre no está permitido. Elige otro.';
}
