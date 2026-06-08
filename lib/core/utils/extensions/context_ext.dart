import 'package:flutter/widgets.dart';

import 'package:jogjasplorasi/core/theme/app_spacing.dart';

extension ContextExt on BuildContext {
  EdgeInsets get screenPadding =>
      const EdgeInsets.symmetric(horizontal: AppSpacing.spaceMD);
}
