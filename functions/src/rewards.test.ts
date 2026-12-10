import {test} from "node:test";
import assert from "node:assert";

import {
  SOLO_PERFECT_LEVEL_COINS,
  SOLO_GREAT_LEVEL_COINS,
  SOLO_GOOD_LEVEL_COINS,
  DAILY_STREAK_3_DAYS_COINS,
  DAILY_STREAK_7_DAYS_COINS,
  DAILY_STREAK_14_DAYS_COINS,
  xpRequiredForLevel,
  levelForXp,
  DAILY_LOGIN_GIFT_COINS,
  dailyLoginCoins,
  levelUpBonus,
  calculateLevelRewards,
  calculateDailyCoinsEarned,
  calculateDailyXpEarned,
  calculateDailyScore,
  calculateDailyStreakBonusCoins,
  ANSWER_STREAK_BONUSES,
  answerStreakBonusXp,
  longestCorrectStreak,
} from "./rewards";

/**
 * Estas funciones deciden lo que cobra el jugador. Las pruebas apuntan a
 * propiedades —monotonía, bordes, terminación— y no a repetir la
 * aritmética: repetirla solo comprobaría que sé copiar una fórmula, y
 * pasaría igual con la fórmula equivocada.
 */

// --- Solo ---

test("solo: los umbrales caen del lado correcto", () => {
  // 90/70/40% son bordes: un `>` en vez de `>=` cambia el pago de miles de
  // partidas sin romper nada visible.
  const monedas = (c: number) => calculateLevelRewards(c, 10).coins;

  assert.strictEqual(monedas(9), SOLO_PERFECT_LEVEL_COINS);
  assert.strictEqual(monedas(8), SOLO_GREAT_LEVEL_COINS);
  assert.strictEqual(monedas(7), SOLO_GREAT_LEVEL_COINS);
  assert.strictEqual(monedas(6), SOLO_GOOD_LEVEL_COINS);
  assert.strictEqual(monedas(4), SOLO_GOOD_LEVEL_COINS);
  assert.strictEqual(monedas(3), 0);
});

test("solo: acertar más nunca paga menos", () => {
  // Un pago no monótono es un bug que solo se ve en agregado: nadie
  // reporta "acerté una más y me dieron menos", pero pasa.
  for (const total of [5, 10, 20]) {
    let previo = -1;
    for (let correct = 0; correct <= total; correct++) {
      const {coins, xp} = calculateLevelRewards(correct, total);
      assert.ok(
        coins >= previo,
        `${correct}/${total} pagó menos que ${correct - 1}`
      );
      assert.strictEqual(xp, correct * 10);
      previo = coins;
    }
  }
});

test("solo: cero preguntas no divide por cero", () => {
  const r = calculateLevelRewards(0, 0);
  assert.strictEqual(r.coins, 0);
  assert.strictEqual(r.xp, 0);
});

test("solo: el perfecto paga más que el bueno", () => {
  assert.ok(SOLO_PERFECT_LEVEL_COINS > SOLO_GREAT_LEVEL_COINS);
  assert.ok(SOLO_GREAT_LEVEL_COINS > SOLO_GOOD_LEVEL_COINS);
  assert.ok(SOLO_GOOD_LEVEL_COINS > 0);
});

// --- Reto diario ---

test("diario: las monedas van por bloques completos de 10", () => {
  assert.strictEqual(calculateDailyCoinsEarned(0), 0);
  assert.strictEqual(calculateDailyCoinsEarned(9), 0);
  assert.strictEqual(calculateDailyCoinsEarned(10), 5);
  assert.strictEqual(calculateDailyCoinsEarned(19), 5);
  assert.strictEqual(calculateDailyCoinsEarned(20), 10);
});

test("diario: acertar más nunca paga menos", () => {
  let previo = -1;
  for (let correct = 0; correct <= 60; correct++) {
    const coins = calculateDailyCoinsEarned(correct);
    assert.ok(
      coins >= previo,
      `${correct} aciertos pagaron menos que ${correct - 1}`
    );
    previo = coins;
  }
});

test("diario: el XP premia participar y no fallar ninguna", () => {
  // Sin jugar, nada.
  assert.strictEqual(calculateDailyXpEarned(0, 0), 0);

  // Participar vale 5 aunque falles todas.
  assert.strictEqual(calculateDailyXpEarned(0, 10), 5);

  const conFallo = calculateDailyXpEarned(9, 10);
  const pleno = calculateDailyXpEarned(10, 10);
  assert.strictEqual(
    pleno - conFallo,
    2 + 5,
    "el pleno debería sumar el bonus"
  );
});

test("diario: el puntaje sube con aciertos y con racha", () => {
  const base = calculateDailyScore(5, 10, 0);
  assert.ok(calculateDailyScore(6, 10, 0) > base, "más aciertos, más puntaje");
  assert.ok(calculateDailyScore(5, 10, 5) > base, "más racha, más puntaje");
});

test("diario: la racha deja de sumar puntaje a los 30 días", () => {
  // El tope existe para que una racha muy larga no aplaste el ranking.
  assert.strictEqual(
    calculateDailyScore(5, 10, 30),
    calculateDailyScore(5, 10, 300)
  );
});

test("diario: cero respondidas no divide por cero", () => {
  assert.strictEqual(calculateDailyScore(0, 0, 0), 0);
});

test("diario: los hitos de racha pagan el mayor que aplique", () => {
  assert.strictEqual(calculateDailyStreakBonusCoins(0), 0);
  assert.strictEqual(calculateDailyStreakBonusCoins(1), 0);
  const bono = calculateDailyStreakBonusCoins;

  assert.strictEqual(bono(3), DAILY_STREAK_3_DAYS_COINS);
  assert.strictEqual(bono(7), DAILY_STREAK_7_DAYS_COINS);
  assert.strictEqual(bono(14), DAILY_STREAK_14_DAYS_COINS);

  // 21 es múltiplo de 3 y de 7: debe pagar el de 7, no el de 3.
  assert.strictEqual(bono(21), DAILY_STREAK_7_DAYS_COINS);
  // 42 lo es de 3, 7 y 14: paga el de 14.
  assert.strictEqual(bono(42), DAILY_STREAK_14_DAYS_COINS);
});

// --- Nivel del jugador ---

test("nivel: la curva nunca pide menos de 100 XP", () => {
  // Es lo que garantiza que `levelForXp` termine: cada vuelta descuenta
  // al menos 100.
  for (let level = 1; level <= 200; level++) {
    assert.ok(
      xpRequiredForLevel(level) >= 100,
      `el nivel ${level} pide ${xpRequiredForLevel(level)}`
    );
  }
});

test("nivel: la curva no baja al avanzar", () => {
  for (let level = 2; level <= 200; level++) {
    assert.ok(
      xpRequiredForLevel(level) >= xpRequiredForLevel(level - 1),
      `el nivel ${level} pide menos que el ${level - 1}`
    );
  }
});

test("nivel: es la inversa de la curva", () => {
  // Justo el XP acumulado para llegar al nivel N debe dar N; uno menos,
  // N-1.
  let acumulado = 0;
  for (let level = 1; level <= 60; level++) {
    assert.strictEqual(levelForXp(acumulado), level, `en el nivel ${level}`);
    acumulado += xpRequiredForLevel(level);
    assert.strictEqual(
      levelForXp(acumulado - 1),
      level,
      `justo antes de ${level + 1}`
    );
  }
});

test("nivel: empieza en 1 y nunca retrocede", () => {
  assert.strictEqual(levelForXp(0), 1);

  let previo = 0;
  for (let xp = 0; xp <= 50000; xp += 137) {
    const nivel = levelForXp(xp);
    assert.ok(nivel >= previo, `el XP ${xp} bajó de nivel`);
    previo = nivel;
  }
});

// El bucle no tiene cota y corre dentro de una transacción de Firestore en
// cada resultado de Solo y de Diario. Un dato corrupto no puede colgarlo.
test("nivel: termina con entradas absurdas", () => {
  assert.strictEqual(levelForXp(-1), 1);
  assert.strictEqual(levelForXp(-999999), 1);
  assert.strictEqual(levelForXp(NaN), 1);
  assert.strictEqual(levelForXp(Infinity), 1);
  assert.ok(levelForXp(10_000_000) > 1);
});

// El caso que `Number.isFinite` no cubre y que sí cuelga: un total tan
// grande que restarle el coste del nivel no lo cambia —el sumando se
// pierde en la precisión del double— y el bucle deja de avanzar. Se
// verificó que sin la cota `remainingXp` sigue idéntico tras dos millones
// de vueltas.
test("nivel: termina con un XP corrupto pero finito", () => {
  assert.ok(Number.isFinite(levelForXp(Number.MAX_VALUE)));
  assert.ok(Number.isFinite(levelForXp(1e300)));
  assert.ok(Number.isFinite(levelForXp(Number.MAX_SAFE_INTEGER)));
});

// El bono por subir de nivel solo se pagaba en el Reto Diario; ahora sale
// de aquí para cualquier XP que se otorgue.
test("bono de nivel: nada si el XP no cruza de nivel", () => {
  assert.equal(levelUpBonus(0, xpRequiredForLevel(1) - 1, 15), 0);
});

test("bono de nivel: se paga al cruzar de nivel", () => {
  assert.equal(levelUpBonus(0, xpRequiredForLevel(1), 15), 15);
  assert.equal(levelUpBonus(xpRequiredForLevel(1) - 1, 1, 15), 15);
});

test("bono de nivel: uno por cada nivel ganado de una vez", () => {
  const twoLevels = xpRequiredForLevel(1) + xpRequiredForLevel(2);
  assert.equal(levelUpBonus(0, twoLevels, 15), 30);
});

test("bono de nivel: sin XP no hay bono", () => {
  assert.equal(levelUpBonus(500, 0, 15), 0);
  assert.equal(levelUpBonus(500, -20, 15), 0);
});

test("la racha más larga es la de aciertos seguidos", () => {
  const T = true;
  const F = false;

  assert.equal(longestCorrectStreak([]), 0);
  assert.equal(longestCorrectStreak([F, F, F]), 0);
  assert.equal(longestCorrectStreak([T, T, T, T]), 4);
  // Un fallo la corta: cuenta la más larga, no la suma.
  assert.equal(longestCorrectStreak([T, T, F, T, T, T, F, T]), 3);
});

test("la racha paga solo el escalón más alto que alcanzó", () => {
  assert.equal(answerStreakBonusXp(0), 0);
  assert.equal(answerStreakBonusXp(2), 0);
  assert.equal(answerStreakBonusXp(3), 5);
  assert.equal(answerStreakBonusXp(4), 5);
  assert.equal(answerStreakBonusXp(5), 10);
  assert.equal(answerStreakBonusXp(9), 20);
  assert.equal(answerStreakBonusXp(10), 30);
  // Más allá del último escalón no hay más.
  assert.equal(answerStreakBonusXp(50), 30);
});

test("los escalones de racha van de menor a mayor", () => {
  for (let i = 1; i < ANSWER_STREAK_BONUSES.length; i++) {
    assert.ok(
      ANSWER_STREAK_BONUSES[i].streak > ANSWER_STREAK_BONUSES[i - 1].streak
    );
    assert.ok(ANSWER_STREAK_BONUSES[i].xp > ANSWER_STREAK_BONUSES[i - 1].xp);
  }
});

// Un nivel perfecto de diez vale 100 XP; la racha no debe valer más que
// jugar bien.
test("el bono de racha es menor que el XP del propio nivel", () => {
  const perfect = calculateLevelRewards(10, 10).xp;
  assert.ok(answerStreakBonusXp(10) < perfect / 2);
});

test("regalo diario: 20 monedas cada día, con o sin racha", () => {
  assert.equal(DAILY_LOGIN_GIFT_COINS, 20);
  assert.deepEqual(dailyLoginCoins(1), {gift: 20, streakBonus: 0, total: 20});
  assert.deepEqual(dailyLoginCoins(2), {gift: 20, streakBonus: 0, total: 20});
});

test("regalo diario: el bono de racha se suma, no lo reemplaza", () => {
  assert.deepEqual(dailyLoginCoins(3), {gift: 20, streakBonus: 3, total: 23});
  assert.deepEqual(dailyLoginCoins(7), {gift: 20, streakBonus: 8, total: 28});
  assert.deepEqual(
    dailyLoginCoins(14), {gift: 20, streakBonus: 15, total: 35}
  );
  assert.deepEqual(
    dailyLoginCoins(21), {gift: 20, streakBonus: 8, total: 28}
  );
});
