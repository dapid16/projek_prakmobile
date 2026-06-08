import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import 'package:jogjasplorasi/core/router/route_names.dart';
import 'package:jogjasplorasi/data/models/destination.dart';
import 'package:jogjasplorasi/ui/controllers/favorite_controller.dart';
import 'package:jogjasplorasi/ui/widgets/destination_card_large.dart';

class DestinationGrid extends StatelessWidget {
  const DestinationGrid({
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
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        mainAxisExtent: 240,
        mainAxisSpacing: 12,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final destination = items[index];

        return DestinationCardLarge(
          destination: destination,
          distanceLabel: distanceLabels[destination.id] ??
              '${destination.rating.toStringAsFixed(1)} \u2605',
          onTap: () =>
              context.push('${RouteNames.destination}/${destination.id}'),
          onFavoriteToggle: () => _toggleFavorite(destination),
        );
      },
    );
  }
}
