import 'package:flutter/material.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/core/widget/app_shimmer.dart';

/// Loading placeholder for [TeamDetailPage].
///
/// Same layout as the real page: a scrolling body inside [Expanded]
/// and the delete / leave button pinned at the bottom.
class TeamDetailPageShimmer extends StatelessWidget {
  const TeamDetailPageShimmer({super.key, this.memberCount = 3});

  /// How many placeholder rows to show in the members card.
  final int memberCount;

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _HeaderShimmer(),
                const SizedBox(height: 16),

                // description (maxLines: 2)
                const AppShimmer(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ShimmerBone(width: double.infinity, height: 13),
                      SizedBox(height: 6),
                      ShimmerBone(width: 220, height: 13),
                    ],
                  ),
                ),
                const SizedBox(height: 28),

                // "Team leader"
                const AppShimmer(child: ShimmerBone(width: 120, height: 20)),
                const SizedBox(height: 8),
                _Card(
                  color: customColor.dashboardCardColor!,
                  child: const _PersonRowShimmer(avatarSize: 40),
                ),
                const SizedBox(height: 24),

                // "Roles (n)"          + Add role
                const _SectionHeaderShimmer(titleWidth: 64),
                const SizedBox(height: 8),
                const AppShimmer(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ShimmerBone(width: 96, height: 36, radius: 22),
                      ShimmerBone(width: 124, height: 36, radius: 22),
                      ShimmerBone(width: 82, height: 36, radius: 22),
                      ShimmerBone(width: 110, height: 36, radius: 22),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // "Members (n)"        + Add Member
                const _SectionHeaderShimmer(titleWidth: 96),
                const SizedBox(height: 8),
                _Card(
                  color: customColor.dashboardCardColor!,
                  child: Column(
                    children: [
                      for (int i = 0; i < memberCount; i++) ...[
                        const _PersonRowShimmer(avatarSize: 50, showMenu: true),
                        if (i < memberCount - 1)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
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
            ),
          ),
        ),

        // pinned bottom button, same frame as _buildBottomAction
        Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: customColor.dashboardDividerColor!),
            ),
          ),
          child: const SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: AppShimmer(
                child: ShimmerBone(
                  width: double.infinity,
                  height: 52,
                  radius: 14,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Team avatar (70, rounded square) + name, role chip and created date.
class _HeaderShimmer extends StatelessWidget {
  const _HeaderShimmer();

  @override
  Widget build(BuildContext context) {
    return const AppShimmer(
      child: Row(
        children: [
          // TeamAvatar(size: 70): radius = size * 0.3
          ShimmerBone(width: 70, height: 70, radius: 21),
          SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // team name
                ShimmerBone(width: 180, height: 24),
                SizedBox(height: 8),
                // "You lead this team" / "Member" chip
                ShimmerBone(width: 140, height: 30, radius: 12),
                SizedBox(height: 6),
                // "Created 17 Jul 2026"
                ShimmerBone(width: 110, height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "Roles" / "Members" title + count bubble on the left,
/// "+ Add ..." text button on the right.
class _SectionHeaderShimmer extends StatelessWidget {
  const _SectionHeaderShimmer({required this.titleWidth});

  final double titleWidth;

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Row(
        children: [
          ShimmerBone(width: titleWidth, height: 20),
          const SizedBox(width: 6),
          const ShimmerBone(width: 32, height: 32, circle: true),
          const Spacer(),
          const ShimmerBone(width: 90, height: 16),
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}

/// Circle avatar + name + secondary line, optionally a ⋮ menu on the right.
/// Used for the team leader card and each member row.
class _PersonRowShimmer extends StatelessWidget {
  const _PersonRowShimmer({required this.avatarSize, this.showMenu = false});

  final double avatarSize;
  final bool showMenu;

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Row(
        children: [
          ShimmerBone(width: avatarSize, height: avatarSize, circle: true),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // full name
                ShimmerBone(width: 140, height: 16),
                SizedBox(height: 6),
                // @username / email
                ShimmerBone(width: 170, height: 13),
              ],
            ),
          ),
          if (showMenu) ...const [
            SizedBox(width: 12),
            // menu button (⋮), centred like the 44px tap target
            ShimmerBone(width: 6, height: 20, radius: 3),
            SizedBox(width: 19),
          ],
        ],
      ),
    );
  }
}

/// Card surface the rows sit on. Stays OUTSIDE AppShimmer so it keeps
/// its real colour and only the bones on it shimmer.
class _Card extends StatelessWidget {
  const _Card({required this.color, required this.child});

  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        color: color,
      ),
      child: child,
    );
  }
}
