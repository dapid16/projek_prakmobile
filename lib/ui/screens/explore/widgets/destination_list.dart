import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import 'package:jogjasplorasi/core/router/route_names.dart';
import 'package:jogjasplorasi/core/utils/destination_display_util.dart';
import 'package:jogjasplorasi/data/models/destination.dart';
import 'package:jogjasplorasi/ui/controllers/favorite_controller.dart';
import 'package:jogjasplorasi/ui/widgets/destination_card_compact.dart';

class DestinationList extends StatelessWidget {
  const DestinationList({
    required this.items,
    required this.distanceLabels,
    super.key,
  });

  final List<DestinationModel> items;
  final Map<String, String> distanceLabels;

  Future<void> _toggleFavorite(DestinationModel destination) async {
    final favoriteController = Get.find<FavoriteController>();
    await favoriteController.toggleFavorite(
      favoriteController.favoriteKey(destination),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items
          .map(
            (destination) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: DestinationCardCompact(
                destination: destination,
                subtitle: distanceLabels[destination.id] == null
                    ? '${DestinationDisplayUtil.categoryFor(destination)} \u2022 rating ${destination.rating.toStringAsFixed(1)}'
                    : '${distanceLabels[destination.id]} \u2022 ${DestinationDisplayUtil.categoryFor(destination)}',
                onTap: () =>
                    context.push('${RouteNames.destination}/${destination.id}'),
                onFavoriteToggle: () => _toggleFavorite(destination),
              ),
            ),
          )
          .toList(),
    );
  }
}
