import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_motion.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/pf_avatar.dart';
import '../../../../core/widgets/pf_photo.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../map/domain/entities/map_post.dart';
import '../bloc/post_detail_cubit.dart';
import 'report_sheet.dart';

/// Opens the post detail as a bottom sheet over the map.
Future<void> showPostDetailSheet(BuildContext context, MapPost post) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    backgroundColor: AppColors.paper,
    barrierColor: AppColors.scrimModal,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusSheet),
      ),
    ),
    builder: (_) => BlocProvider(
      create: (_) => sl<PostDetailCubit>(param1: post),
      child: PostDetailSheet(post: post),
    ),
  );
}

const _sheetHandle = Size(40, 5);
const _photoHeight = 230.0;
const _badgeInset = 10.0;
const _pillInset = 12.0;

/// Entrance timeline, as fractions of [AppMotion.entrance].
const _photoEnd = .55;
const _authorStart = .2;
const _authorEnd = .75;
const _photoStartScale = .94;
const _staggerLift = Offset(0, .25);

/// Scale reached at the peak of the coo heart's pop.
const _cooPopScale = 1.5;
const _cooPressedScale = .97;

/// Photo, author, points and the coo / report actions of one post.
class const PostDetailSheet({super.key, required final MapPost post})
    extends StatefulWidget {
  @override
  State<PostDetailSheet> createState() => _PostDetailSheetState();
}

class _PostDetailSheetState extends State<PostDetailSheet>
    with TickerProviderStateMixin {
  late final _enter = AnimationController(
    vsync: this,
    duration: AppMotion.entrance,
  )..forward();

  MapPost get _post => widget.post;

  @override
  void dispose() {
    _enter.dispose();
    super.dispose();
  }

  /// Fades and lifts a block in, between [from] and [to] of the entrance.
  Widget _stagger(double from, double to, Widget child) {
    final curve = CurvedAnimation(
      parent: _enter,
      curve: Interval(from, to, curve: Curves.easeOutCubic),
    );
    return FadeTransition(
      opacity: curve,
      child: SlideTransition(
        position: Tween(begin: _staggerLift, end: Offset.zero).animate(curve),
        child: child,
      ),
    );
  }

  void _snack(String message) =>
      ScaffoldMessenger.maybeOf(context)
          ?.showSnackBar(SnackBar(content: Text(message)));

  Future<void> _coo() async {
    unawaited(HapticFeedback.lightImpact());
    final saved = await context.read<PostDetailCubit>().toggleCoo();
    if (!saved && mounted) {
      _snack(AppLocalizations.of(context)!.postDetailActionError);
    }
  }

  Future<void> _report() async {
    final cubit = context.read<PostDetailCubit>();
    final reason = await showReportSheet(context);
    if (reason == null || !mounted) return;
    unawaited(HapticFeedback.mediumImpact());
    final saved = await cubit.report();
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    _snack(saved ? l10n.postDetailReportThanks : l10n.postDetailActionError);
  }

  String _ago(AppLocalizations l10n) {
    final age = DateTime.now().difference(_post.createdAt);
    // Old Pigeondex photos read better with a date than "720 h ago".
    if (age >= MapPost.lifetime) {
      return DateFormat.yMMMd(l10n.localeName)
          .format(_post.createdAt.toLocal());
    }
    return age.inHours >= 1
        ? l10n.postDetailAgoHours(age.inHours)
        : l10n.postDetailAgoMinutes(age.inMinutes);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final bottom = MediaQuery.paddingOf(context).bottom;
    final left = _post.timeLeft();
    final detail = context.watch<PostDetailCubit>().state;
    final reports = detail.reports;
    // The server only takes coos and reports on others' posts still on the map.
    final canAct = !_post.mine && left > Duration.zero;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.roomy,
        AppSpacing.snug,
        AppSpacing.roomy,
        bottom + AppSpacing.xxl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: _sheetHandle.width,
              height: _sheetHandle.height,
              decoration: BoxDecoration(
                color: AppColors.trait,
                borderRadius: BorderRadius.circular(AppSpacing.xs),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.cozy),
          _stagger(
            0,
            _photoEnd,
            ScaleTransition(
              // The photo settles in as the sheet arrives.
              scale: Tween(begin: _photoStartScale, end: 1.0).animate(
                CurvedAnimation(
                  parent: _enter,
                  curve: const Interval(
                    0,
                    _photoEnd,
                    curve: Curves.easeOutBack,
                  ),
                ),
              ),
              child: SizedBox(
                height: _photoHeight,
                child: PfPhoto(
                  url: _post.photoUrl,
                  cacheWidth: MediaQuery.sizeOf(context).width,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPanel),
                  child: Stack(
                    children: [
                      Positioned(
                        left: _pillInset,
                        bottom: _pillInset,
                        child: _PigeonCountPill(count: _post.count),
                      ),
                      // Pigeondex photos outlive their time on the map.
                      if (left > Duration.zero)
                        Positioned(
                          right: _badgeInset,
                          top: _badgeInset,
                          child: _PhotoBadge(
                            label: l10n.mapExpiresIn(
                              left.inHours,
                              left.inMinutes % 60,
                            ),
                            background: AppColors.scrimBadge,
                            foreground: Colors.white,
                          ),
                        ),
                      Positioned(
                        left: _badgeInset,
                        top: _badgeInset,
                        child: AnimatedSwitcher(
                          duration: AppMotion.medium,
                          transitionBuilder: (child, anim) => ScaleTransition(
                            scale: CurvedAnimation(
                              parent: anim,
                              curve: Curves.easeOutBack,
                            ),
                            child: child,
                          ),
                          child: reports > 0
                              ? _PhotoBadge(
                                  key: ValueKey(reports),
                                  label: l10n.mapReports(reports),
                                  background: AppColors.grain,
                                  foreground: AppColors.night,
                                )
                              : const SizedBox.shrink(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.cozy),
          _stagger(
            _authorStart,
            _authorEnd,
            Row(
              children: [
                PfAvatar(
                  initial: _post.user[0].toUpperCase(),
                  size: AppSpacing.avatarMd,
                  backgroundColor: AppColors.feather,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _post.user,
                        overflow: TextOverflow.ellipsis,
                        style: text.titleMedium,
                      ),
                      Text(
                        '${_post.place} · ${_ago(l10n)}',
                        overflow: TextOverflow.ellipsis,
                        style: text.labelLarge?.copyWith(color: AppColors.mist),
                      ),
                    ],
                  ),
                ),
                // Points count up while the sheet settles.
                TweenAnimationBuilder<int>(
                  tween: IntTween(begin: 0, end: _post.points),
                  duration: AppMotion.countUp,
                  curve: Curves.easeOutCubic,
                  builder: (_, v, _) => Text(
                    '+$v',
                    style: text.titleLarge?.copyWith(
                      color: AppColors.iridescent,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_post.description case final description?) ...[
            const SizedBox(height: AppSpacing.md),
            _stagger(
              _authorStart,
              _authorEnd,
              Text(description, style: text.bodyMedium),
            ),
          ],
          const SizedBox(height: AppSpacing.cozy),
          Row(
            children: [
              Expanded(
                child: _CooButton(
                  label: l10n.postDetailCoo(detail.coos),
                  active: detail.cooed,
                  onTap: canAct ? _coo : null,
                ),
              ),
              if (canAct) ...[
                const SizedBox(width: AppSpacing.snug),
                AnimatedSwitcher(
                  duration: AppMotion.medium,
                  transitionBuilder: (child, anim) => FadeTransition(
                    opacity: anim,
                    child: SizeTransition(
                      axis: Axis.horizontal,
                      sizeFactor: anim,
                      child: child,
                    ),
                  ),
                  child: detail.reported
                      ? _ReportedPill(
                          key: const ValueKey('reported'),
                          label: l10n.postDetailReported,
                        )
                      : _ReportButton(
                          key: const ValueKey('report'),
                          label: l10n.postDetailReport,
                          onTap: _report,
                        ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class const _PhotoBadge({
  super.key,
  required final String label,
  required final Color background,
  required final Color foreground,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.snug,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppSpacing.radiusChip),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium
            ?.copyWith(color: foreground),
      ),
    );
  }
}

/// Heart button: colour cross-fades and the icon pops when toggled on.
class const _CooButton({
  required final String label,
  required final bool active,

  /// Null on posts that cannot be cooed.
  required final VoidCallback? onTap,
}) extends StatefulWidget {
  @override
  State<_CooButton> createState() => _CooButtonState();
}

class _CooButtonState extends State<_CooButton>
    with SingleTickerProviderStateMixin {
  late final _pop = AnimationController(
    vsync: this,
    duration: AppMotion.emphasis,
  );
  late final _scale = TweenSequence<double>([
    TweenSequenceItem(
      tween: Tween(
        begin: 1.0,
        end: _cooPopScale,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 35,
    ),
    TweenSequenceItem(
      tween: Tween(
        begin: _cooPopScale,
        end: 1.0,
      ).chain(CurveTween(curve: Curves.elasticOut)),
      weight: 65,
    ),
  ]).animate(_pop);

  bool _down = false;

  @override
  void didUpdateWidget(_CooButton old) {
    super.didUpdateWidget(old);
    if (widget.active && !old.active) _pop.forward(from: 0);
  }

  @override
  void dispose() {
    _pop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bg = widget.active ? AppColors.pin : AppColors.dangerContainer;
    final fg = widget.active ? Colors.white : AppColors.danger;
    return GestureDetector(
      onTapDown: (_) => setState(() => _down = true),
      onTapCancel: () => setState(() => _down = false),
      onTapUp: (_) => setState(() => _down = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _down ? _cooPressedScale : 1,
        duration: AppMotion.press,
        child: AnimatedContainer(
          duration: AppMotion.fast,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.cozy),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScaleTransition(
                scale: _scale,
                child: Icon(Icons.favorite, size: AppSpacing.iconMd, color: fg),
              ),
              const SizedBox(width: AppSpacing.sm),
              AnimatedDefaultTextStyle(
                duration: AppMotion.fast,
                style: Theme.of(context).textTheme.titleSmall!
                    .copyWith(color: fg),
                child: Text(widget.label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pigeon count shown as a pill on the photo.
class const _PigeonCountPill({required final int count})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.sm,
        AppSpacing.xs,
        AppSpacing.md,
        AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(width: AppSpacing.compact),
          Text(
            '×$count',
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: AppColors.night),
          ),
        ],
      ),
    );
  }
}

class const _ReportButton({
  super.key,
  required final String label,
  required final VoidCallback onTap,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.cozy,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          border: Border.all(color: AppColors.trait, width: AppSpacing.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.flag_outlined,
              size: AppSpacing.iconSm,
              color: AppColors.night,
            ),
            const SizedBox(width: AppSpacing.compact),
            Text(
              label,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(color: AppColors.night),
            ),
          ],
        ),
      ),
    );
  }
}

class const _ReportedPill({super.key, required final String label})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.cozy,
      ),
      decoration: BoxDecoration(
        color: AppColors.warningContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.titleSmall
            ?.copyWith(color: AppColors.onWarningContainer),
      ),
    );
  }
}
