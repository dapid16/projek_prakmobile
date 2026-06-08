import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'package:jogjasplorasi/core/theme/app_colors.dart';
import 'package:jogjasplorasi/core/theme/app_typography.dart';
import 'package:jogjasplorasi/data/models/feedback_model.dart';
import 'package:jogjasplorasi/core/services/notification_service.dart';
import 'package:jogjasplorasi/ui/controllers/feedback_controller.dart';
import 'package:jogjasplorasi/ui/widgets/glass_card.dart';
import 'package:jogjasplorasi/ui/widgets/jogja_page_header.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  static const _bgTop = Color(0xFF181821);
  static const _bgMid = Color(0xFF0F0F16);
  static const _bgBottom = Color(0xFF06070B);

  final _suggestionController = TextEditingController();
  final _impressionController = TextEditingController();

  late final FeedbackController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find<FeedbackController>();
    controller.loadFeedbackHistory();
  }

  @override
  void dispose() {
    _suggestionController.dispose();
    _impressionController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (controller.isSubmitting.value) return;
    HapticFeedback.lightImpact();

    final saved = await controller.submitFeedback(
      suggestion: _suggestionController.text,
      impression: _impressionController.text,
    );

    if (!saved) return;

    try {
      await Get.find<NotificationService>().showImmediate(
        'Feedback tersimpan',
        'Masukan kamu tersimpan di perangkat ini. Matur nuwun.',
      );
    } catch (_) {
      // Izin notifikasi boleh ditolak; feedback tetap diproses.
    }

    if (!mounted) return;

    _suggestionController.clear();
    _impressionController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topLeft,
          radius: 1.18,
          colors: [
            Color(0xFF282836),
            _bgTop,
            _bgMid,
            _bgBottom,
          ],
          stops: [0, 0.32, 0.68, 1],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: ListView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 126),
          children: [
            const JogjaPageHeader(
                title: 'Saran & Kesan TPM',
                subtitle: 'Tulis pengalamanmu setelah mencoba aplikasi ini.'),
            _FeedbackMessageHost(controller: controller),
            const SizedBox(height: 18),
            Obx(
              () => _FeedbackForm(
                rating: controller.selectedRating.value,
                saving: controller.isSubmitting.value,
                suggestionController: _suggestionController,
                impressionController: _impressionController,
                onRatingChanged: (value) {
                  if (value == null) return;
                  HapticFeedback.selectionClick();
                  controller.setRating(value);
                },
                onSave: controller.isSubmitting.value ? null : _save,
              ),
            ),
            const SizedBox(height: 22),
            Obx(
              () => _PreviousFeedback(
                entries: controller.feedbackHistory.toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeedbackMessageHost extends StatefulWidget {
  const _FeedbackMessageHost({required this.controller});

  final FeedbackController controller;

  @override
  State<_FeedbackMessageHost> createState() => _FeedbackMessageHostState();
}

class _FeedbackMessageHostState extends State<_FeedbackMessageHost> {
  String? _activeMessageKey;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final error = widget.controller.errorMessage.value;
      final success = widget.controller.successMessage.value;

      final title = error.isNotEmpty
          ? error == 'Isi saran dan kesan minimal 5 karakter.'
              ? 'Belum lengkap'
              : 'Gagal'
          : success.isNotEmpty
              ? 'Tersimpan'
              : '';
      final message = error.isNotEmpty ? error : success;
      final key = '$title:$message';

      if (message.isNotEmpty && _activeMessageKey != key) {
        _activeMessageKey = key;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          showCupertinoModalPopup<void>(
            context: context,
            builder: (context) => CupertinoActionSheet(
              title: Text(title),
              message: Text(message),
              cancelButton: CupertinoActionSheetAction(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ),
          ).whenComplete(() {
            if (!mounted) return;
            widget.controller.clearMessages();
            _activeMessageKey = null;
          });
        });
      }

      return const SizedBox.shrink();
    });
  }
}

// ignore: unused_element
class _FeedbackHeader extends StatelessWidget {
  const _FeedbackHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.accentSecondary.withOpacity(0.14),
            border: Border.all(
              color: CupertinoColors.white.withOpacity(0.10),
            ),
          ),
          child: const Icon(
            CupertinoIcons.chat_bubble_text_fill,
            size: 21,
            color: AppColors.accentSecondary,
          ),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Saran & Kesan TPM',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.displayBold34.copyWith(
                  color: AppColors.textPrimary,
                  fontSize: 30,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Catatan evaluasi final yang tersimpan lokal.',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.textRegular13.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FeedbackForm extends StatelessWidget {
  const _FeedbackForm({
    required this.rating,
    required this.saving,
    required this.suggestionController,
    required this.impressionController,
    required this.onRatingChanged,
    required this.onSave,
  });

  final int rating;
  final bool saving;
  final TextEditingController suggestionController;
  final TextEditingController impressionController;
  final ValueChanged<int?> onRatingChanged;
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      blur: 34,
      opacity: 0.078,
      borderRadius: 30,
      borderColor: CupertinoColors.white.withOpacity(0.12),
      padding: EdgeInsets.zero,
      child: Container(
        padding: const EdgeInsets.fromLTRB(17, 17, 17, 17),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: RadialGradient(
            center: Alignment.topRight,
            radius: 1.2,
            colors: [
              AppColors.accentSecondary.withOpacity(0.13),
              CupertinoColors.white.withOpacity(0.038),
              CupertinoColors.black.withOpacity(0.02),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Form Evaluasi',
              style: AppTypography.displaySemi22.copyWith(
                color: AppColors.textPrimary,
                letterSpacing: -0.55,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Berikan rating, saran, dan kesan untuk demo TPM.',
              style: AppTypography.textRegular13.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 16),
            CupertinoSlidingSegmentedControl<int>(
              groupValue: rating,
              thumbColor: CupertinoColors.white.withOpacity(0.16),
              backgroundColor: CupertinoColors.white.withOpacity(0.07),
              children: const {
                1: Text('1'),
                2: Text('2'),
                3: Text('3'),
                4: Text('4'),
                5: Text('5'),
              },
              onValueChanged: onRatingChanged,
            ),
            const SizedBox(height: 14),
            _FeedbackField(
              controller: suggestionController,
              placeholder: 'Saran untuk pengembangan aplikasi',
              maxLines: 4,
            ),
            const SizedBox(height: 12),
            _FeedbackField(
              controller: impressionController,
              placeholder: 'Kesan setelah mencoba JogjaSplorasi',
              maxLines: 4,
            ),
            const SizedBox(height: 16),
            _SaveButton(
              saving: saving,
              onTap: onSave,
            ),
          ],
        ),
      ),
    );
  }
}

class _FeedbackField extends StatelessWidget {
  const _FeedbackField({
    required this.controller,
    required this.placeholder,
    required this.maxLines,
  });

  final TextEditingController controller;
  final String placeholder;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: CupertinoColors.white.withOpacity(0.055),
        border: Border.all(
          color: CupertinoColors.white.withOpacity(0.08),
          width: 0.8,
        ),
      ),
      child: CupertinoTextField.borderless(
        controller: controller,
        minLines: maxLines,
        maxLines: maxLines,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        placeholder: placeholder,
        placeholderStyle: AppTypography.textRegular13.copyWith(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w400,
        ),
        style: AppTypography.textRegular13.copyWith(
          color: AppColors.textPrimary,
          height: 1.4,
          fontWeight: FontWeight.w400,
        ),
        cursorColor: AppColors.textPrimary,
      ),
    );
  }
}

class _SaveButton extends StatefulWidget {
  const _SaveButton({
    required this.saving,
    required this.onTap,
  });

  final bool saving;
  final VoidCallback? onTap;

  @override
  State<_SaveButton> createState() => _SaveButtonState();
}

class _SaveButtonState extends State<_SaveButton> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed == value || widget.onTap == null) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _setPressed(true),
      onTapCancel: () => _setPressed(false),
      onTapUp: (_) {
        _setPressed(false);
        widget.onTap?.call();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.975 : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOutCubic,
        child: Container(
          height: 52,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.accentPrimary.withOpacity(0.92),
                AppColors.accentPrimary.withOpacity(0.68),
                AppColors.accentSecondary.withOpacity(0.28),
              ],
            ),
            border: Border.all(
              color: CupertinoColors.white.withOpacity(0.18),
              width: 0.8,
            ),
          ),
          child: widget.saving
              ? const CupertinoActivityIndicator(
                  color: AppColors.textPrimary,
                )
              : Text(
                  'Simpan Feedback',
                  style: AppTypography.textMedium15.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
        ),
      ),
    );
  }
}

class _PreviousFeedback extends StatelessWidget {
  const _PreviousFeedback({required this.entries});

  final List<FeedbackModel> entries;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return Text(
        'Belum ada feedback tersimpan.',
        style: AppTypography.textRegular13.copyWith(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w400,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Riwayat Lokal',
          style: AppTypography.displaySemi20.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 11),
        ...entries.take(3).map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GlassCard(
                  blur: 26,
                  opacity: 0.068,
                  borderRadius: 22,
                  borderColor: CupertinoColors.white.withOpacity(0.10),
                  padding: const EdgeInsets.fromLTRB(14, 13, 14, 13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${entry.userName} - ${entry.rating}/5',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.textMedium15.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          Text(
                            _shortDate(entry.createdAt),
                            style: AppTypography.captionSmall11.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        entry.suggestion,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.textRegular13.copyWith(
                          color: AppColors.textSecondary,
                          height: 1.35,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
      ],
    );
  }

  static String _shortDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
