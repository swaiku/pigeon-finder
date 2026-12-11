import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Semantic color of a [PfStatusChip], matching the "Étiquettes & contrôles"
/// section of the design system board: AI/report feedback chips use
/// success/danger/warning tones, everything else is neutral or dark.
enum PfChipTone { success, danger, warning, neutral, dark }

/// A small inline label used for AI verification results, report counts,
/// expiry notices and achievement badges.
///
/// With [filled] set to false it renders as an outline only, which covers
/// the "locked" badge look (the design uses a dashed border there; Flutter
/// has no built-in dashed border, so a plain outline is used instead).
class const PfStatusChip({
  super.key,
  required final String label,
  final PfChipTone tone = PfChipTone.neutral,
  final bool filled = true,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (background, foreground) = switch (tone) {
      PfChipTone.success => (
        colorScheme.tertiaryContainer,
        colorScheme.onTertiaryContainer,
      ),
      PfChipTone.danger => (
        colorScheme.errorContainer,
        colorScheme.onErrorContainer,
      ),
      PfChipTone.warning => (
        AppColors.warningContainer,
        AppColors.onWarningContainer,
      ),
      PfChipTone.neutral => (AppColors.segmentTrack, AppColors.mist),
      PfChipTone.dark => (colorScheme.secondary, colorScheme.onSecondary),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: filled ? background : null,
        borderRadius: BorderRadius.circular(
          AppSpacing.radiusChip + AppSpacing.xs,
        ),
        border: filled
            ? null
            : Border.all(color: background, width: AppSpacing.border),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium
            ?.copyWith(color: filled ? foreground : AppColors.mutedText),
      ),
    );
  }
}

/// A tiny counter pill ("×3") overlaid on a photo thumbnail or map pin.
class const PfCountBadge({super.key, required final String label})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.compact,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: colorScheme.secondary,
        borderRadius: BorderRadius.circular(AppSpacing.radiusChip),
        border: Border.all(
          color: colorScheme.surface,
          width: AppSpacing.border,
        ),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium
            ?.copyWith(color: colorScheme.onSecondary),
      ),
    );
  }
}
