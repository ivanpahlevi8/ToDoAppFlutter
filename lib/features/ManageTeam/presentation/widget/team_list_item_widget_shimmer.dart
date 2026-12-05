import 'package:flutter/material.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/core/widget/app_shimmer.dart';

class TeamListShimmer extends StatelessWidget {
  const TeamListShimmer({super.key, this.itemsPerSection = 3});

  final int itemsPerSection;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _TeamSectionShimmer(items: itemsPerSection),
          const SizedBox(height: 24),
          _TeamSectionShimmer(items: itemsPerSection),
        ],
      ),
    );
  }
}

class TeamListItemWidgetShimmer extends StatelessWidget {
  const TeamListItemWidgetShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppShimmer(
      child: Row(
        children: [
          // TeamAvatar(size: 50): rounded square, radius = size * 0.3
          ShimmerBone(width: 50, height: 50, radius: 15),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // team name
                ShimmerBone(width: 140, height: 16),
                SizedBox(height: 8),
                // description (up to 2 lines)
                ShimmerBone(height: 12),
                SizedBox(height: 6),
                ShimmerBone(width: 160, height: 12),
                SizedBox(height: 8),
                // "Created yyyy-mm-dd" / "Led by ..."
                ShimmerBone(width: 110, height: 10),
              ],
            ),
          ),
          SizedBox(width: 12),
          // menu button (⋮)
          ShimmerBone(width: 6, height: 20, radius: 3),
          SizedBox(width: 19),
        ],
      ),
    );
  }
}

/// Section header ("Teams you lead" + count bubble) and the card of rows.
class _TeamSectionShimmer extends StatelessWidget {
  const _TeamSectionShimmer({required this.items});

  final int items;

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppShimmer(
          child: Row(
            children: [
              ShimmerBone(width: 170, height: 22),
              SizedBox(width: 8),
              ShimmerBone(width: 32, height: 32, circle: true),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(18)),
            color: customColor.dashboardCardColor!,
          ),
          child: Column(
            children: [
              for (int i = 0; i < items; i++) ...[
                const TeamListItemWidgetShimmer(),
                if (i < items - 1)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Divider(
                      height: 24,
                      thickness: 1.5,
                      color: customColor.dashboardDividerColor!,
                    ),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
