import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import 'package:jogjasplorasi/core/theme/app_colors.dart';
import 'package:jogjasplorasi/core/theme/app_typography.dart';
import 'package:jogjasplorasi/ui/controllers/explore_controller.dart';
import 'package:jogjasplorasi/ui/screens/explore/widgets/destination_grid.dart';
import 'package:jogjasplorasi/ui/screens/explore/widgets/destination_list.dart';
import 'package:jogjasplorasi/ui/screens/explore/widgets/map_preview_strip.dart';
import 'package:jogjasplorasi/ui/widgets/glass_card.dart';
import 'package:jogjasplorasi/ui/widgets/loading_skeleton.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  void _showCategoryPicker(
    BuildContext context,
    ExploreController controller,
  ) {
    const categories = <String>[
      '',
      'Budaya',
      'Alam',
      'Kuliner',
      'Belanja',
      'Seni',
      'Aktivitas',
      'Sejarah',
      'Foto',
    ];

    final activeCategory = controller.activeCategoryOrNull;
    showCupertinoModalPopup<void>(
      context: context,
      builder: (context) => CupertinoActionSheet(
        title: const Text('Pilih kategori'),
        message:
            const Text('Filter destinasi tanpa memenuhi halaman dengan chip.'),
        actions: [
          for (final category in categories)
            CupertinoActionSheetAction(
              onPressed: () {
                controller.setCategory(category);
                Navigator.of(context).pop();
              },
              child: Text(
                category.isEmpty ? 'Semua destinasi' : category,
                style: TextStyle(
                  fontWeight: activeCategory == category
                      ? FontWeight.w700
                      : FontWeight.w400,
                ),
              ),
            ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ExploreController>();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 126),
        physics: const BouncingScrollPhysics(),
        children: [
          Obx(
            () => _ExploreHeader(
              locationText: controller.locationText,
              locationActive: controller.locationActive,
            ),
          ),
          const SizedBox(height: 18),
          Obx(
            () => _SearchField(
              resetSignal: controller.resetSignal.value,
              onChanged: controller.setSearchQuery,
            ),
          ),
          const SizedBox(height: 12),
          Obx(
            () => _ExploreControlPanel(
              categoryLabel: controller.categoryLabel,
              sortLabel: controller.sortLabel,
              layoutLabel: controller.layoutLabel,
              isNearestActive: controller.locationActive,
              onCategoryTap: () => _showCategoryPicker(context, controller),
              onSortTap: () => controller.setSort(
                controller.sortByNearest
                    ? ExploreController.sortCurated
                    : ExploreController.sortNearest,
              ),
              onLayoutTap: () =>
                  controller.setLayout(!controller.isGridView.value),
              onResetTap: controller.clearFilters,
            ),
          ),
          const SizedBox(height: 20),
          Obx(() {
            if (controller.isLoading.value &&
                controller.pagedDestinations.isEmpty) {
              return const LoadingSkeleton(height: 220);
            }

            if (controller.errorMessage.value.isNotEmpty &&
                controller.pagedDestinations.isEmpty) {
              return const SizedBox.shrink();
            }

            final pageItems = controller.pagedDestinations.toList(
              growable: false,
            );
            final position = controller.userLocation.value;
            final activeCategory = controller.activeCategoryOrNull;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MapPreviewStrip(
                  destinations: pageItems,
                  userLatitude: position?.latitude,
                  userLongitude: position?.longitude,
                ),
                const SizedBox(height: 20),
                _SectionHeader(
                  title: controller.sectionTitle,
                  subtitle: controller.resultSubtitle,
                ),
                const SizedBox(height: 12),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: controller.isGridView.value
                      ? DestinationGrid(
                          key: ValueKey(
                            'grid-${controller.safePage}-${activeCategory.isEmpty ? 'all' : activeCategory}',
                          ),
                          items: pageItems,
                          distanceLabels: Map<String, String>.from(
                            controller.distanceLabels,
                          ),
                        )
                      : DestinationList(
                          key: ValueKey(
                            'list-${controller.safePage}-${activeCategory.isEmpty ? 'all' : activeCategory}',
                          ),
                          items: pageItems,
                          distanceLabels: Map<String, String>.from(
                            controller.distanceLabels,
                          ),
                        ),
                ),
                const SizedBox(height: 16),
                _PaginationControls(
                  page: controller.safePage,
                  totalPages: controller.totalPages,
                  canPrevious: controller.canPrevious,
                  canNext: controller.canNext,
                  onPrevious: controller.previousPage,
                  onNext: controller.nextPage,
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class _ExploreControlPanel extends StatelessWidget {
  const _ExploreControlPanel({
    required this.categoryLabel,
    required this.sortLabel,
    required this.layoutLabel,
    required this.isNearestActive,
    required this.onCategoryTap,
    required this.onSortTap,
    required this.onLayoutTap,
    required this.onResetTap,
  });

  final String categoryLabel;
  final String sortLabel;
  final String layoutLabel;
  final bool isNearestActive;
  final VoidCallback onCategoryTap;
  final VoidCallback onSortTap;
  final VoidCallback onLayoutTap;
  final VoidCallback onResetTap;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      blur: 30,
      opacity: 0.07,
      borderRadius: 22,
      borderColor: CupertinoColors.white.withOpacity(0.10),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          _SelectPill(
            icon: CupertinoIcons.square_grid_2x2,
            label: 'Kategori',
            value: categoryLabel,
            onTap: onCategoryTap,
          ),
          _SelectPill(
            icon: isNearestActive
                ? CupertinoIcons.location_solid
                : CupertinoIcons.sort_down,
            label: 'Urut',
            value: sortLabel,
            active: isNearestActive,
            onTap: onSortTap,
          ),
          _SelectPill(
            icon: CupertinoIcons.rectangle_grid_1x2,
            label: 'Tampilan',
            value: layoutLabel,
            onTap: onLayoutTap,
          ),
          _SelectPill(
            icon: CupertinoIcons.arrow_counterclockwise,
            label: 'Reset',
            value: 'Bersihkan',
            onTap: onResetTap,
          ),
        ],
      ),
    );
  }
}

class _SelectPill extends StatelessWidget {
  const _SelectPill({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      pressedOpacity: 0.75,
      onPressed: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          color: CupertinoColors.white.withOpacity(active ? 0.10 : 0.055),
          border: Border.all(color: CupertinoColors.white.withOpacity(0.085)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 15,
              color: active ? AppColors.accentPrimary : AppColors.textSecondary,
            ),
            const SizedBox(width: 7),
            Text(
              '$label: $value',
              style: AppTypography.captionSmall11.copyWith(
                color: active ? AppColors.textPrimary : AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaginationControls extends StatelessWidget {
  const _PaginationControls({
    required this.page,
    required this.totalPages,
    required this.canPrevious,
    required this.canNext,
    required this.onPrevious,
    required this.onNext,
  });

  final int page;
  final int totalPages;
  final bool canPrevious;
  final bool canNext;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: _PageButton(
            label: '\u2190 Sebelumnya',
            enabled: canPrevious,
            onTap: onPrevious,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: GlassCard(
            blur: 20,
            opacity: 0.06,
            borderRadius: 20,
            borderColor: CupertinoColors.white.withOpacity(0.09),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
            child: Text(
              '$page / $totalPages',
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.textMedium15.copyWith(
                color: AppColors.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 4,
          child: _PageButton(
            label: 'Berikutnya \u2192',
            enabled: canNext,
            onTap: onNext,
          ),
        ),
      ],
    );
  }
}

class _PageButton extends StatelessWidget {
  const _PageButton({
    required this.label,
    required this.enabled,
    required this.onTap,
  });

  final String label;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      pressedOpacity: enabled ? 0.72 : 1,
      onPressed: enabled ? onTap : null,
      child: GlassCard(
        blur: 24,
        opacity: enabled ? 0.09 : 0.035,
        borderRadius: 20,
        borderColor: CupertinoColors.white.withOpacity(enabled ? 0.11 : 0.06),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.textMedium15.copyWith(
            color: enabled
                ? AppColors.textPrimary
                : AppColors.textSecondary.withOpacity(0.55),
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.15,
          ),
        ),
      ),
    );
  }
}

class _ExploreHeader extends StatelessWidget {
  const _ExploreHeader({
    required this.locationText,
    required this.locationActive,
  });

  final String locationText;
  final bool locationActive;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Jelajahi Jogja',
                style: AppTypography.displayBold34.copyWith(
                  color: AppColors.textPrimary,
                  fontSize: 32,
                  letterSpacing: -1.05,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Temukan destinasi terbaik di sekitarmu.',
                style: AppTypography.textRegular13.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.35,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        _LocationMiniBadge(
          text: locationText,
          active: locationActive,
        ),
      ],
    );
  }
}

class _LocationMiniBadge extends StatelessWidget {
  const _LocationMiniBadge({
    required this.text,
    required this.active,
  });

  final String text;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      blur: 24,
      opacity: active ? 0.09 : 0.065,
      borderRadius: 999,
      borderColor: CupertinoColors.white.withOpacity(0.10),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            active ? CupertinoIcons.location_solid : CupertinoIcons.location,
            size: 13,
            color: active ? AppColors.accentPrimary : AppColors.textSecondary,
          ),
          const SizedBox(width: 6),
          Text(
            text,
            style: AppTypography.captionSmall11.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w400,
              letterSpacing: -0.05,
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchField extends StatefulWidget {
  const _SearchField({required this.onChanged, required this.resetSignal});

  final ValueChanged<String> onChanged;
  final int resetSignal;

  @override
  State<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<_SearchField> {
  final _controller = TextEditingController();

  @override
  void didUpdateWidget(covariant _SearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.resetSignal != widget.resetSignal &&
        _controller.text.isNotEmpty) {
      _controller.clear();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      blur: 30,
      opacity: 0.073,
      borderRadius: 20,
      borderColor: CupertinoColors.white.withOpacity(0.10),
      padding: EdgeInsets.zero,
      child: CupertinoTextField.borderless(
        controller: _controller,
        placeholder: 'Cari candi, kuliner, pantai, atau fitur...',
        onChanged: widget.onChanged,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        prefix: Padding(
          padding: const EdgeInsets.only(left: 14, right: 8),
          child: Icon(
            CupertinoIcons.search,
            size: 17,
            color: AppColors.textSecondary.withOpacity(0.8),
          ),
        ),
        placeholderStyle: AppTypography.textRegular13.copyWith(
          color: AppColors.textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        style: AppTypography.textRegular13.copyWith(
          color: AppColors.textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        cursorColor: AppColors.textPrimary,
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Text(
            title,
            style: AppTypography.displaySemi20.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.45,
            ),
          ),
        ),
        Text(
          subtitle,
          style: AppTypography.captionSmall11.copyWith(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
