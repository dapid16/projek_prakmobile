import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import 'package:jogjasplorasi/core/router/route_names.dart';
import 'package:jogjasplorasi/core/utils/destination_display_util.dart';
import 'package:jogjasplorasi/data/models/destination.dart';
import 'package:jogjasplorasi/ui/widgets/destination_card_compact.dart';

class NearbyDestinationsRow extends StatelessWidget {
  const NearbyDestinationsRow({
    required this.destinations,
    required this.distanceLabels,
    super.key,
  });

  final List<DestinationModel> destinations;
  final Map<String, String> distanceLabels;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: destinations.map(
        (destination) {
          final category = DestinationDisplayUtil.categoryFor(destination);
          final distance = distanceLabels[destination.id];

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: DestinationCardCompact(
              destination: destination,
              subtitle: distance == null
                  ? '$category \u2022 rating ${destination.rating.toStringAsFixed(1)}'
                  : '$distance \u2022 $category',
              onTap: () =>
                  context.push('${RouteNames.destination}/${destination.id}'),
            ),
          );
        },
      ).toList(),
    );
  }
}
