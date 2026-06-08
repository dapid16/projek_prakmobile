import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import 'package:jogjasplorasi/core/router/route_names.dart';
import 'package:jogjasplorasi/data/models/destination.dart';
import 'package:jogjasplorasi/ui/controllers/favorite_controller.dart';
import 'package:jogjasplorasi/ui/widgets/destination_card_large.dart';

class FeaturedDestinationsRow extends StatefulWidget {
  const FeaturedDestinationsRow({
    required this.destinations,
    super.key,
  });

  final List<DestinationModel> destinations;

  @override
  State<FeaturedDestinationsRow> createState() =>
      _FeaturedDestinationsRowState();
}

class _FeaturedDestinationsRowState extends State<FeaturedDestinationsRow> {
  late final PageController _controller;
  double _page = 0;

  @override
  void initState() {
    super.initState();

    _controller = PageController(
      viewportFraction: 0.92,
    );

    _controller.addListener(() {
      final nextPage = _controller.page ?? 0;
      if ((_page - nextPage).abs() < 0.001) return;

      setState(() {
        _page = nextPage;
      });
    });
  }

  Future<void> _toggleFavorite(DestinationModel destination) async {
    final favoriteController = Get.find<FavoriteController>();
    await favoriteController.toggleFavorite(
      favoriteController.favoriteKey(destination),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 248,
      child: PageView.builder(
        controller: _controller,
        padEnds: false,
        physics: const BouncingScrollPhysics(),
        itemCount: widget.destinations.length,
        itemBuilder: (context, index) {
          final destination = widget.destinations[index];

          final distance = (_page - index).abs().clamp(0.0, 1.0);
          final scale = 1.0 - (distance * 0.055);
          final translateY = distance * 8;

          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, translateY),
                child: Transform.scale(
                  scale: scale,
                  alignment: Alignment.centerLeft,
                  child: child,
                ),
              );
            },
            child: Padding(
              padding: EdgeInsets.only(
                right: index == widget.destinations.length - 1 ? 0 : 12,
              ),
              child: DestinationCardLarge(
                destination: destination,
                distanceLabel: '${destination.rating} \u2605',
                onTap: () => context.push(
                  '${RouteNames.destination}/${destination.id}',
                ),
                onFavoriteToggle: () => _toggleFavorite(destination),
              ),
            ),
          );
        },
      ),
    );
  }
}
