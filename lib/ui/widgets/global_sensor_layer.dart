import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import 'package:jogjasplorasi/core/router/route_names.dart';
import 'package:jogjasplorasi/core/theme/app_colors.dart';
import 'package:jogjasplorasi/core/theme/app_typography.dart';
import 'package:jogjasplorasi/data/models/destination.dart';
import 'package:jogjasplorasi/ui/controllers/global_sensor_controller.dart';
import 'package:jogjasplorasi/ui/widgets/glass_card.dart';

class GlobalSensorLayer extends StatefulWidget {
  const GlobalSensorLayer({required this.child, super.key});

  final Widget child;

  @override
  State<GlobalSensorLayer> createState() => _GlobalSensorLayerState();
}

class _GlobalSensorLayerState extends State<GlobalSensorLayer> {
  late final GlobalSensorController _controller;
  Worker? _recommendationWorker;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<GlobalSensorController>();
    _controller.startListening();
    _recommendationWorker = ever<DestinationModel?>(
      _controller.recommendedDestination,
      (destination) {
        if (destination == null || !mounted) return;
        _showDestinationReason(
          title: _controller.recommendationTitle.value,
          destination: destination,
        );
      },
    );
  }

  Future<void> _showDestinationReason({
    required String title,
    required DestinationModel destination,
  }) async {
    HapticFeedback.mediumImpact();

    await showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Tutup rekomendasi',
      barrierColor: CupertinoColors.black.withOpacity(0.58),
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (dialogContext, _, __) {
        return Center(
          child: _SensorRecommendationDialog(
            title: title,
            destination: destination,
            onClose: () => Navigator.of(dialogContext).pop(),
            onOpen: () {
              Navigator.of(dialogContext).pop();
              if (!mounted) return;
              context.push('${RouteNames.destination}/${destination.id}');
            },
          ),
        );
      },
      transitionBuilder: (context, animation, _, child) {
        final curved =
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.96, end: 1).animate(curved),
            child: SlideTransition(
              position:
                  Tween<Offset>(begin: const Offset(0, 0.03), end: Offset.zero)
                      .animate(curved),
              child: child,
            ),
          ),
        );
      },
    );

    if (!mounted) return;
    _controller.clearRecommendation();
  }

  @override
  void dispose() {
    _recommendationWorker?.dispose();
    _controller.stopListening();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _SensorRecommendationDialog extends StatelessWidget {
  const _SensorRecommendationDialog({
    required this.title,
    required this.destination,
    required this.onClose,
    required this.onOpen,
  });

  final String title;
  final DestinationModel destination;
  final VoidCallback onClose;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final category = destination.category.trim().isEmpty
        ? 'Wisata'
        : destination.category.trim();
    final description = destination.description.trim();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: GlassCard(
          blur: 38,
          opacity: 0.102,
          borderRadius: 30,
          borderColor: AppColors.accentPrimary.withOpacity(0.28),
          padding: EdgeInsets.zero,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: RadialGradient(
                center: Alignment.topLeft,
                radius: 1.15,
                colors: [
                  AppColors.accentPrimary.withOpacity(0.16),
                  CupertinoColors.white.withOpacity(0.035),
                  CupertinoColors.black.withOpacity(0.04),
                ],
              ),
            ),
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.accentPrimary.withOpacity(0.18),
                        border: Border.all(
                            color: CupertinoColors.white.withOpacity(0.10)),
                      ),
                      child: const Icon(
                        CupertinoIcons.sparkles,
                        color: AppColors.accentPrimary,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.captionSmall11.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.2,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Yuk, kita coba ke sini.',
                            style: AppTypography.textRegular13.copyWith(
                              color: AppColors.textPrimary.withOpacity(0.9),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    CupertinoButton(
                      minSize: 34,
                      padding: EdgeInsets.zero,
                      onPressed: onClose,
                      child: const Icon(
                        CupertinoIcons.xmark,
                        size: 18,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  destination.name,
                  style: AppTypography.displaySemi22.copyWith(
                    color: AppColors.textPrimary,
                    letterSpacing: -0.55,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _InfoPill(label: category),
                    const SizedBox(width: 8),
                    _InfoPill(
                        label:
                            'rating ${destination.rating.toStringAsFixed(1)}'),
                  ],
                ),
                if (description.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    description,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.textRegular13.copyWith(
                      color: AppColors.textSecondary,
                      height: 1.45,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: CupertinoButton(
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        borderRadius: BorderRadius.circular(18),
                        color: AppColors.accentPrimary,
                        onPressed: onOpen,
                        child: Text(
                          'Lihat Tempat',
                          style: AppTypography.textMedium15.copyWith(
                            color: CupertinoColors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: CupertinoColors.white.withOpacity(0.06),
        border: Border.all(color: CupertinoColors.white.withOpacity(0.08)),
      ),
      child: Text(
        label,
        style: AppTypography.captionSmall11.copyWith(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
