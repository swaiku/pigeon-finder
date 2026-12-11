import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_motion.dart';
import '../theme/app_spacing.dart';
import 'pf_image_placeholder.dart';

/// A photo loaded from [url] and kept on disk, fading in over a [PfImagePlaceholder] that
/// stays visible while it loads or if it cannot be loaded.
///
/// [child] is drawn on top of the photo. [cacheWidth] is the width, in
/// logical pixels, the photo is displayed at: it is decoded no larger than
/// that to spare memory.
class const PfPhoto({
  super.key,
  required final String url,
  required final double cacheWidth,
  final BorderRadius borderRadius = const BorderRadius.all(
    Radius.circular(AppSpacing.radiusThumbnail),
  ),
  final Widget? child,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final pixelRatio = MediaQuery.devicePixelRatioOf(context);
    return PfImagePlaceholder(
      borderRadius: borderRadius,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
            imageUrl: url,
            // Signed URLs change each session; the path before the token does
            // not, and a stored photo never changes, so it is the disk key.
            cacheKey: url.split('?').first,
            fit: BoxFit.cover,
            memCacheWidth: (cacheWidth * pixelRatio).round(),
            fadeInDuration: AppMotion.medium,
            errorWidget: (_, _, _) => const SizedBox.shrink(),
          ),
          ?child,
        ],
      ),
    );
  }
}
