import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../l10n/user_facing_error.dart';
import '../../services/theme_service.dart';
import '../../services/sfx_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/coins_earned_celebration.dart';
import '../../theme/app_themes.dart';
import 'theme_preview_screen.dart';

/// The themes half of the store.
///
/// Lives apart from the coin packs because the two are bought with
/// different currencies and gated differently: coin packs wait on the app
/// stores, themes only need coins the player already has.
class ThemeShopSection extends StatefulWidget {
  const ThemeShopSection({super.key});

  @override
  State<ThemeShopSection> createState() => _ThemeShopSectionState();
}

class _ThemeShopSectionState extends State<ThemeShopSection> {
  // Held here, not built in `build()`: a stream rebuilt on every frame
  // makes StreamBuilder cancel and re-subscribe, re-reading the doc.
  late final Stream<DocumentSnapshot<Map<String, dynamic>>> _userDoc =
      FirebaseFirestore.instance
          .collection('users')
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .snapshots();

  String? _busyThemeId;

  String _nameOf(AppLocalizations l10n, String id) {
    switch (id) {
      case AppThemes.playfulId:
        return l10n.themeNamePlayful;
      case AppThemes.nightId:
        return l10n.themeNameNight;
      case AppThemes.oceanId:
        return l10n.themeNameOcean;
      case AppThemes.sunsetId:
        return l10n.themeNameSunset;
      case AppThemes.forestId:
        return l10n.themeNameForest;
      case AppThemes.spaceId:
        return l10n.themeNameSpace;
      case AppThemes.vintageId:
        return l10n.themeNameVintage;
      case AppThemes.apocalypseId:
        return l10n.themeNameApocalypse;
      case AppThemes.cyberpunkId:
        return l10n.themeNameCyberpunk;
      case AppThemes.steampunkId:
        return l10n.themeNameSteampunk;
      case AppThemes.christmasId:
        return l10n.themeNameChristmas;
      case AppThemes.sketchId:
        return l10n.themeNameSketch;
      default:
        return l10n.themeNameDefault;
    }
  }

  String _descriptionOf(AppLocalizations l10n, String id) {
    switch (id) {
      case AppThemes.playfulId:
        return l10n.themeDescriptionPlayful;
      case AppThemes.nightId:
        return l10n.themeDescriptionNight;
      case AppThemes.oceanId:
        return l10n.themeDescriptionOcean;
      case AppThemes.sunsetId:
        return l10n.themeDescriptionSunset;
      case AppThemes.forestId:
        return l10n.themeDescriptionForest;
      case AppThemes.spaceId:
        return l10n.themeDescriptionSpace;
      case AppThemes.vintageId:
        return l10n.themeDescriptionVintage;
      case AppThemes.apocalypseId:
        return l10n.themeDescriptionApocalypse;
      case AppThemes.cyberpunkId:
        return l10n.themeDescriptionCyberpunk;
      case AppThemes.steampunkId:
        return l10n.themeDescriptionSteampunk;
      case AppThemes.christmasId:
        return l10n.themeDescriptionChristmas;
      case AppThemes.sketchId:
        return l10n.themeDescriptionSketch;
      default:
        return l10n.themeDescriptionDefault;
    }
  }

  Future<void> _equip(String themeId) async {
    setState(() => _busyThemeId = themeId);
    try {
      await ThemeService.instance.equip(themeId);
    } finally {
      if (mounted) setState(() => _busyThemeId = null);
    }
  }

  Future<void> _preview(AppThemeSpec spec, bool owned, int coins) async {
    final l10n = AppLocalizations.of(context);
    final buy = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => ThemePreviewScreen(
          spec: spec,
          name: _nameOf(l10n, spec.id),
          owned: owned,
        ),
      ),
    );
    if (buy == true && mounted) await _buy(spec, coins);
  }

  Future<void> _buy(AppThemeSpec spec, int coins) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);

    if (coins < spec.price) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.themeShopNotEnoughCoins)),
      );
      return;
    }

    // A purchase is several hundred coins and can't be undone, so it is
    // confirmed rather than spent on a single tap.
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.themeShopConfirmTitle(_nameOf(l10n, spec.id))),
        content: Text(l10n.themeShopConfirmBody(spec.price, coins)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.themeShopConfirmBuy),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _busyThemeId = spec.id);

    try {
      await ThemeService.instance.purchase(spec.id);
      if (!mounted) return;
      SfxService.instance.playReward();
      showCelebration(
        context,
        icon: Icons.palette_rounded,
        title: l10n.purchaseDoneTitle,
        label: _nameOf(l10n, spec.id),
        detail: l10n.purchaseThemeDetail,
        accent: context.appColors.reward,
      );
    } catch (e) {
      if (!mounted) return;
      // The server's own message when it refused the purchase (it writes
      // them in the player's language), never the raw exception.
      messenger.showSnackBar(
        SnackBar(content: Text(userFacingError(l10n, e))),
      );
    } finally {
      if (mounted) setState(() => _busyThemeId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: _userDoc,
      builder: (context, snapshot) {
        final data = snapshot.data?.data();
        final coins = ((data?['coins'] ?? 0) as num).toInt();
        final owned = ThemeService.ownedThemeIds(data);
        final equipped = ThemeService.equippedIdFrom(data);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // The balance sits by the coin packs at the top of the store.
            Text(
              l10n.themeShopSectionTitle,
              style: context.heading(20, color: colorScheme.onSurface),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.themeShopSectionSubtitle,
              style: TextStyle(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            for (final spec in AppThemes.all) ...[
              ThemeCard(
                spec: spec,
                name: _nameOf(l10n, spec.id),
                description: _descriptionOf(l10n, spec.id),
                owned: owned.contains(spec.id),
                equipped: equipped == spec.id,
                busy: _busyThemeId == spec.id,
                affordable: coins >= spec.price,
                onEquip: () => _equip(spec.id),
                onBuy: () => _buy(spec, coins),
                onPreview: () =>
                    _preview(spec, owned.contains(spec.id), coins),
              ),
              const SizedBox(height: 12),
            ],
          ],
        );
      },
    );
  }
}

/// What the player has to spend, in the same coin the home screen uses.
class CoinBalance extends StatelessWidget {
  const CoinBalance({super.key, required this.coins, required this.l10n});

  final int coins;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Semantics(
      label: l10n.coinShopCoinsAmount(coins),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: colors.rewardBg,
          borderRadius: BorderRadius.circular(context.radii.pill),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Deepened the way StatChip deepens the same amber on Home:
            // as it comes, it is too pale to read on its own tint.
            Icon(
              Icons.monetization_on_outlined,
              size: 18,
              color: context.onTint(colors.reward, 0.25),
            ),
            const SizedBox(width: 6),
            Text(
              '$coins',
              style: context.heading(
                15,
                color: context.onTint(colors.reward, 0.35),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ThemeCard extends StatelessWidget {
  const ThemeCard({
    super.key,
    required this.spec,
    required this.name,
    required this.description,
    required this.owned,
    required this.equipped,
    required this.busy,
    required this.affordable,
    required this.onEquip,
    required this.onBuy,
    required this.onPreview,
  });

  final AppThemeSpec spec;
  final String name;
  final String description;
  final bool owned;
  final bool equipped;
  final bool busy;
  final bool affordable;
  final VoidCallback onEquip;
  final VoidCallback onBuy;
  final VoidCallback onPreview;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final surfaces = context.surfaces;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(context.radii.md),
        border: equipped
            ? Border.all(color: colorScheme.primary, width: 2)
            : (surfaces.hasBorder
                ? Border.all(
                    color: surfaces.borderColor,
                    width: surfaces.borderWidth,
                  )
                : Border.all(color: colorScheme.outline)),
        boxShadow: surfaces.shadows,
      ),
      child: Row(
        children: [
          _Swatch(colors: spec.preview),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: context.heading(17, color: colorScheme.onSurface),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                TextButton.icon(
                  onPressed: onPreview,
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    minimumSize: const Size(0, 32),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                  ),
                  icon: const Icon(Icons.visibility_outlined, size: 18),
                  label: Text(l10n.themePreviewButton),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          _Action(
            l10n: l10n,
            spec: spec,
            owned: owned,
            equipped: equipped,
            busy: busy,
            affordable: affordable,
            onEquip: onEquip,
            onBuy: onBuy,
          ),
        ],
      ),
    );
  }
}

/// The three-colour chip that lets a player tell two themes apart without
/// equipping either.
class _Swatch extends StatelessWidget {
  const _Swatch({required this.colors});

  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 46,
      height: 46,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(context.radii.sm),
        child: Column(
          children: [
            for (final color in colors)
              Expanded(child: Container(color: color)),
          ],
        ),
      ),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({
    required this.l10n,
    required this.spec,
    required this.owned,
    required this.equipped,
    required this.busy,
    required this.affordable,
    required this.onEquip,
    required this.onBuy,
  });

  final AppLocalizations l10n;
  final AppThemeSpec spec;
  final bool owned;
  final bool equipped;
  final bool busy;

  /// Whether the balance covers the price. When it doesn't the button
  /// stays tappable (it says why) but no longer looks like a buy.
  final bool affordable;
  final VoidCallback onEquip;
  final VoidCallback onBuy;

  @override
  Widget build(BuildContext context) {
    if (busy) {
      return const SizedBox(
        width: 22,
        height: 22,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }

    if (equipped) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle_rounded,
            size: 18,
            color: context.appColors.success,
          ),
          const SizedBox(width: 6),
          Text(
            l10n.themeShopEquipped,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: context.appColors.success,
            ),
          ),
        ],
      );
    }

    if (owned) {
      return OutlinedButton(
        onPressed: onEquip,
        child: Text(l10n.themeShopEquip),
      );
    }

    if (!affordable) {
      return OutlinedButton.icon(
        onPressed: onBuy,
        icon: const Text('🪙', style: TextStyle(fontSize: 14)),
        label: Text(l10n.themeShopPriceButton(spec.price)),
      );
    }

    return FilledButton.icon(
      onPressed: onBuy,
      icon: const Text('🪙', style: TextStyle(fontSize: 14)),
      label: Text(l10n.themeShopPriceButton(spec.price)),
    );
  }
}
