import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../services/ad_reward_service.dart';
import '../../services/ad_rewards.dart';
import '../../services/daily_challenge_service.dart';
import '../../services/economy_service.dart';
import '../../services/life_service.dart';
import '../../services/my_profile_service.dart';
import '../../services/purchase_service.dart';
import '../../services/sfx_service.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../l10n/user_facing_error.dart';
import 'coin_pack_card.dart';
import 'life_shop_section.dart';
import 'starter_pack_card.dart';
import 'streak_freeze_shop_section.dart';
import 'theme_shop_section.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_bar_title.dart';
import '../../widgets/coins_earned_celebration.dart';
import '../../widgets/profile_avatar_button.dart';
import '../../widgets/watch_ad_button.dart';

/// Coin pack storefront. Until the packs are configured in the Google Play
/// Console / App Store Connect, `queryCoinPackProducts` returns nothing, so
/// this shows a "coming soon" state instead of an empty/broken shop.
class CoinShopScreen extends StatefulWidget {
  /// True when this is the store tab rather than a pushed route.
  ///
  /// The navigation shell paints the language switch, the bell and the
  /// profile avatar in an overlay above whatever tab is showing, so a tab
  /// must not draw its own copy: the avatar would sit stacked under the
  /// overlay's, and a long title runs underneath the two of them.
  final bool embeddedInShell;

  const CoinShopScreen({super.key, this.embeddedInShell = false});

  @override
  State<CoinShopScreen> createState() => _CoinShopScreenState();
}

class _CoinShopScreenState extends State<CoinShopScreen> {
  bool _loading = true;
  bool _storeAvailable = false;
  Map<String, ProductDetails> _products = {};
  String? _purchasingProductId;

  StreamSubscription<PurchaseResult>? _purchaseResultsSub;

  // Held, not built in build(): see CLAUDE.md on Firestore streams.
  late final Stream<DocumentSnapshot<Map<String, dynamic>>> _me =
      MyProfileService.instance.watchMe();

  @override
  void initState() {
    super.initState();
    PurchaseService.instance.start();
    _purchaseResultsSub =
        PurchaseService.instance.purchaseResults.listen(_onPurchaseResult);
    _load();
  }

  @override
  void dispose() {
    _purchaseResultsSub?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    var available = false;
    var products = <ProductDetails>[];
    // A store that can't be reached shows the packs as unavailable; before
    // this an error left the whole tab, themes included, on a spinner.
    try {
      available = await PurchaseService.instance.isAvailable;
      if (available) {
        products = await PurchaseService.instance.queryCoinPackProducts();
      }
    } catch (_) {
      available = false;
    }

    if (!mounted) return;

    setState(() {
      _storeAvailable = available && products.isNotEmpty;
      _products = {for (final p in products) p.id: p};
      _loading = false;
    });
  }

  void _onPurchaseResult(PurchaseResult result) {
    if (!mounted) return;

    setState(() => _purchasingProductId = null);

    final l10n = AppLocalizations.of(context);

    // A purchase that went through is celebrated, with what it brought;
    // the rest is told quietly.
    if (result.success) {
      SfxService.instance.playReward();
      showCelebration(
        context,
        illustration: result.grantedStreakFreezes > 0
            ? 'assets/illustrations/starter_pack.png'
            : coinPackIllustration(result.productId),
        title: l10n.purchaseDoneTitle,
        label: l10n.coinShopPurchaseSuccess(result.grantedCoins),
        detail: result.grantedStreakFreezes > 0
            ? l10n.purchaseStarterDetail(result.grantedStreakFreezes)
            : null,
        accent: context.appColors.reward,
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          result.canceled
                  ? l10n.coinShopPurchaseCanceled
                  : result.pending
                      ? l10n.coinShopPurchasePending
                      : result.message ?? l10n.coinShopPurchaseFailed,
        ),
      ),
    );
  }

  Future<void> _buy(String productId) async {
    final product = _products[productId];
    if (product == null || _purchasingProductId != null) return;

    setState(() => _purchasingProductId = productId);

    try {
      await PurchaseService.instance.buy(product);
    } catch (e) {
      if (!mounted) return;
      setState(() => _purchasingProductId = null);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(userFacingError(AppLocalizations.of(context), e))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppBarTitle(
          widget.embeddedInShell
              ? AppLocalizations.of(context).storeTabTitle
              : AppLocalizations.of(context).coinShopTitle,
        ),
        actions: widget.embeddedInShell
            ? const []
            : const [ProfileAvatarButton()],
      ),
      // Coin packs first: "Comprar monedas" on Home opens this screen. The
      // themes below are bought with coins the player already has, so they
      // show whether or not the app store is reachable.
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        AppLocalizations.of(context).coinShopCoinsSectionTitle,
                        style: context.heading(
                          20,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ),
                    // A price means nothing without the balance next to it.
                    // Not until the doc arrives: a 0 that turns into the
                    // real figure a moment later reads as lost coins.
                    StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                      stream: _me,
                      builder: (context, snap) {
                        final data = snap.data?.data();
                        if (data == null) return const SizedBox.shrink();
                        return CoinBalance(
                          coins: ((data['coins'] ?? 0) as num).toInt(),
                          l10n: AppLocalizations.of(context),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Above everything else while it lasts: it is the best
                // price in the store and each account gets it once.
                if (_products[EconomyService.starterPackId]
                    case final starter?)
                  StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                    stream: _me,
                    builder: (context, snap) {
                      final data = snap.data?.data();
                      if (data == null || !starterPackOffered(data)) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: StarterPackCard(
                          price: starter.price,
                          buying: _purchasingProductId == starter.id,
                          onBuy: () => _buy(starter.id),
                        ),
                      );
                    },
                  ),
                // Free, so it shows whether or not the store is reachable.
                if (AdRewardService.instance.supported)
                  StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                    stream: _me,
                    builder: (context, snap) {
                      final data = snap.data?.data();
                      if (data == null) return const SizedBox.shrink();
                      return _FreeCoinsTile(userData: data);
                    },
                  ),
                if (_storeAvailable)
                  _buildShop(context)
                else
                  _buildUnavailable(context),
                const SizedBox(height: 28),
                // Bought with coins the player already has, like the
                // themes, so it shows whether or not the store is reachable.
                StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                  stream: _me,
                  builder: (context, snap) {
                    final data = snap.data?.data();
                    if (data == null) return const SizedBox.shrink();
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _LivesForCoins(userData: data),
                          const SizedBox(height: 28),
                          _StreakFreezeForCoins(userData: data),
                        ],
                      ),
                    );
                  },
                ),
                const ThemeShopSection(),
              ],
            ),
    );
  }

  Widget _buildUnavailable(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.storefront_outlined,
              size: 56,
              color: colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              l10n.coinShopUnavailableTitle,
              style: context.heading(20, color: colorScheme.onSurface),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.coinShopUnavailableBody,
              textAlign: TextAlign.center,
              style: TextStyle(color: colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }

  /// What a pack costs, as a number: the store's own price when it has
  /// the product, so the "+N%" badges follow what the player really pays.
  double _priceOf(CoinPack pack) => _products[pack.id]?.rawPrice ?? pack.usd;

  Widget _buildShop(BuildContext context) {
    const packs = EconomyService.coinPacks;
    final base = packs.first;

    final bonuses = [
      for (final pack in packs)
        coinPackBonusPercent(
          coins: pack.coins,
          price: _priceOf(pack),
          baseCoins: base.coins,
          basePrice: _priceOf(base),
        ),
    ];
    final best = bonuses.fold(0, (a, b) => a > b ? a : b);

    Widget card(int index) {
      final pack = packs[index];
      return CoinPackCard(
        illustration: coinPackIllustration(pack.id),
        coins: pack.coins,
        price: _products[pack.id]?.price ?? '\$${pack.usd.toStringAsFixed(2)}',
        bonusPercent: bonuses[index],
        bestValue: best > 0 && bonuses[index] == best,
        aiTopics: pack.coins ~/ EconomyService.createAiTopicCost,
        buying: _purchasingProductId == pack.id,
        onBuy: () => _buy(pack.id),
      );
    }

    // Two to a row, each row as tall as its taller card.
    return Column(
      children: [
        for (var i = 0; i < packs.length; i += 2) ...[
          if (i > 0) const SizedBox(height: 12),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: card(i)),
                const SizedBox(width: 12),
                Expanded(
                  child: i + 1 < packs.length
                      ? card(i + 1)
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// A few coins for watching an ad, as many times a day as the server
/// allows. Gone once today's are spent, rather than left as a button that
/// pays nothing.
class _FreeCoinsTile extends StatefulWidget {
  const _FreeCoinsTile({required this.userData});

  final Map<String, dynamic> userData;

  @override
  State<_FreeCoinsTile> createState() => _FreeCoinsTileState();
}

class _FreeCoinsTileState extends State<_FreeCoinsTile> {
  /// The coins come from the server a few seconds after the ad, as a
  /// change to the user doc. That change is the moment to celebrate: it
  /// says the coins are really there, which the end of the ad doesn't.
  @override
  void didUpdateWidget(_FreeCoinsTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    final paid = adRewardsJustPaid(
      oldWidget.userData,
      widget.userData,
      AdRewardKind.coins,
      now: DateTime.now(),
    );
    if (paid <= 0) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      SfxService.instance.playReward();
      showCoinsEarned(context, paid * AdRewards.coinsPerAd);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final left = adRewardsLeftToday(
      widget.userData,
      AdRewardKind.coins,
      now: DateTime.now(),
    );
    if (left <= 0) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(context.radii.md),
        border: context.surfaces.borderOr(null),
        boxShadow: context.surfaces.shadowsOr(null),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: context.appColors.rewardBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.card_giftcard_rounded,
              color: context.appColors.reward,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.adFreeCoinsTitle, style: context.heading(16)),
                const SizedBox(height: 2),
                Text(
                  l10n.adFreeCoinsSubtitle(AdRewards.coinsPerAd, left),
                  style: TextStyle(color: colorScheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          WatchAdButton(
            kind: AdRewardKind.coins,
            label: l10n.adWatchShort,
            leftToday: left,
          ),
        ],
      ),
    );
  }
}

/// [LifeShopSection] with what it needs: the lives worked out from the user
/// doc, a countdown that ticks, and the purchase itself.
class _LivesForCoins extends StatefulWidget {
  const _LivesForCoins({required this.userData});

  final Map<String, dynamic> userData;

  @override
  State<_LivesForCoins> createState() => _LivesForCoinsState();
}

class _LivesForCoinsState extends State<_LivesForCoins> {
  bool _buying = false;

  late final Timer _ticker;

  @override
  void initState() {
    super.initState();
    // Only to move the countdown along: the lives themselves come from the
    // user doc, which the server updates on every change.
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      // The store tab stays alive while another tab is showing; there is
      // no countdown to move there.
      if (mounted && TickerMode.valuesOf(context).enabled) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker.cancel();
    super.dispose();
  }

  /// Celebrates an ad's lives when the server credits them, as the coins
  /// tile does: the user doc changing is what says they are really there.
  @override
  void didUpdateWidget(_LivesForCoins oldWidget) {
    super.didUpdateWidget(oldWidget);
    final paid = adRewardsJustPaid(
      oldWidget.userData,
      widget.userData,
      AdRewardKind.lives,
      now: DateTime.now(),
    );
    if (paid <= 0) return;

    // What was really gained: an ad's lives stop at the maximum.
    int units(Map<String, dynamic> data) =>
        LifeService.instance.calculateLocalLifeState(data)['lifeUnits'] as int;
    final gained = units(widget.userData) - units(oldWidget.userData);
    if (gained <= 0) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      SfxService.instance.playReward();
      showLivesEarned(context, gained);
    });
  }

  Future<void> _buy(int coins) async {
    if (_buying) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);

    if (coins < EconomyService.buyFullLifeCost) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.soloNotEnoughCoins)));
      return;
    }

    setState(() => _buying = true);
    try {
      await LifeService.instance.buyLife();
      messenger.showSnackBar(SnackBar(content: Text(l10n.soloLifeRecovered)));
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            userFacingError(l10n, e, fallback: l10n.coinShopPurchaseFailed),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _buying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lives =
        LifeService.instance.calculateLocalLifeState(widget.userData);
    final coins = ((widget.userData['coins'] ?? 0) as num).toInt();
    final seconds = lives['secondsToNextHalfLife'] as int?;
    final countdown = seconds == null
        ? ''
        : '${(seconds ~/ 60).toString().padLeft(2, '0')}:'
            '${(seconds % 60).toString().padLeft(2, '0')}';

    return LifeShopSection(
      lifeUnits: lives['lifeUnits'] as int,
      maxLifeUnits: lives['maxLifeUnits'] as int,
      coins: coins,
      countdownText: countdown,
      buying: _buying,
      onBuy: () => _buy(coins),
      adOffer: WatchAdButton(
        kind: AdRewardKind.lives,
        label: AppLocalizations.of(context)
            .adWatchForLives(AdRewards.livesPerAd),
        leftToday: adRewardsLeftToday(
          widget.userData,
          AdRewardKind.lives,
          now: DateTime.now(),
        ),
      ),
    );
  }
}

/// [StreakFreezeShopSection] with the purchase itself.
class _StreakFreezeForCoins extends StatefulWidget {
  const _StreakFreezeForCoins({required this.userData});

  final Map<String, dynamic> userData;

  @override
  State<_StreakFreezeForCoins> createState() => _StreakFreezeForCoinsState();
}

class _StreakFreezeForCoinsState extends State<_StreakFreezeForCoins> {
  bool _buying = false;

  Future<void> _buy(int coins) async {
    if (_buying) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);

    if (coins < EconomyService.streakFreezeCost) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.soloNotEnoughCoins)));
      return;
    }

    setState(() => _buying = true);
    try {
      await DailyChallengeService.instance.buyStreakFreeze();
      if (!mounted) return;
      SfxService.instance.playReward();
      showCelebration(
        context,
        icon: Icons.shield_rounded,
        title: l10n.purchaseDoneTitle,
        label: l10n.purchaseStreakFreezeLabel,
        detail: l10n.purchaseStreakFreezeDetail,
        accent: context.appColors.reward,
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            userFacingError(l10n, e, fallback: l10n.coinShopPurchaseFailed),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _buying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final coins = ((widget.userData['coins'] ?? 0) as num).toInt();
    final held = widget.userData['streakFreezes'];

    return StreakFreezeShopSection(
      held: held is num ? held.toInt() : 0,
      coins: coins,
      buying: _buying,
      onBuy: () => _buy(coins),
    );
  }
}
