import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:to_do_app_flutter/core/models/user_model.dart';
import 'package:to_do_app_flutter/core/services/service_locator.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/core/widget/app_shimmer.dart';
import 'package:to_do_app_flutter/core/widget/avatar_color.dart';
import 'package:to_do_app_flutter/features/Dashboard/presentation/widget/stat_bar_widget.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/entities/project_entity.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/get_leader_detail_provider.dart';
import 'package:to_do_app_flutter/features/ManageProject/presentation/controller/get_todo_project_provider.dart';

class ProjectItemWIdget extends ConsumerStatefulWidget {
  final ProjectEntity projectEntity;
  const ProjectItemWIdget({super.key, required this.projectEntity});

  @override
  ConsumerState<ProjectItemWIdget> createState() => _ProjectItemWIdgetState();
}

class _ProjectItemWIdgetState extends ConsumerState<ProjectItemWIdget> {
  @override
  void initState() {
    // init to get all todo
    Future.microtask(() {
      ref
          .read(getToDoProjectProviderProvider.notifier)
          .getToDoProject(projectId: widget.projectEntity.projectId);

      // init leader detail
      ref
          .read(getLeaderDetailProviderProvider.notifier)
          .getLeaderDetail(userId: widget.projectEntity.projectLeadUserId);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    final getToDoProjectProvider = ref.watch(getToDoProjectProviderProvider);

    final getLeaderDetailProvider = ref.watch(getLeaderDetailProviderProvider);

    const _menuBg = Color(0xFF272B4D);
    const _menuBorder = Color(0xFF3B4070);
    const _accent = Color(0xFFF5A524); // orange outline while open
    const _danger = Color(0xFFFF6B6B);

    Future<bool> _confirm({
      required String title,
      required String message,
      required String confirmLabel,
    }) async {
      final customColor = Theme.of(context).extension<AppCustomColors>()!;

      final bool? result = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: customColor.dashboardCardColor!,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: customColor.dashboardStrongBorderColor!),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: customColor.dashboardTextPrimary!,
            ),
          ),
          content: Text(
            message,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: customColor.dashboardTextSecondary!,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              style: TextButton.styleFrom(
                foregroundColor: customColor.dashboardTextPrimary,
                textStyle:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              child: const Text("Cancel"),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: _danger,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              child: Text(confirmLabel),
            ),
          ],
        ),
      );

      return result ?? false;
    }

    return Container(
      padding: EdgeInsets.symmetric(vertical: 6, horizontal: 14),
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: customColor.dashboardCardColor,
        borderRadius: BorderRadius.all(Radius.circular(20)),
        border: Border.all(
          color: customColor.dashboardStrongBorderColor!,
          width: 1.2,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                widget.projectEntity.projectName,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: customColor.dashboardTextPrimary!,
                ),
              ),
              MenuAnchor(
                alignmentOffset: const Offset(0, 8),
                style: MenuStyle(
                  backgroundColor: const WidgetStatePropertyAll(_menuBg),
                  elevation: const WidgetStatePropertyAll(12),
                  shadowColor: WidgetStatePropertyAll(
                      Colors.black.withValues(alpha: 0.5)),
                  padding: const WidgetStatePropertyAll(
                      EdgeInsets.symmetric(vertical: 8)),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(color: _menuBorder),
                    ),
                  ),
                ),
                menuChildren: [
                  MenuItemButton(
                    onPressed: () {
                      // open project detail (to-do page)
                      context.push(
                          "/project-detail/${widget.projectEntity.projectId}");
                    },
                    style: _itemStyle(Colors.white),
                    leadingIcon: const Icon(Icons.person, size: 18),
                    child: const Text('View project'),
                  ),
                  MenuItemButton(
                    onPressed: () async {
                      final bool ok = await _confirm(
                        title: "Delete project?",
                        message:
                            "\"${widget.projectEntity.projectName}\" will be removed from team projects. This can't be undone.",
                        confirmLabel: "Delete",
                      );

                      if (ok) {
                        // remove from team
                      }
                    },
                    style: _itemStyle(_danger),
                    leadingIcon:
                        const Icon(Icons.person_off_outlined, size: 18),
                    child: const Text('Remove from team projects'),
                  ),
                ],
                builder: (context, controller, child) {
                  final isOpen = controller.isOpen;
                  return Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () =>
                          isOpen ? controller.close() : controller.open(),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isOpen ? _accent : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          LucideIcons.ellipsisVertical,
                          color: Colors.white70,
                          size: 20,
                        ),
                      ),
                    ),
                  );
                },
              )
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                decoration: BoxDecoration(
                  color: customColor.dashboardChipNeutralBg!,
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
                child: Text(
                  widget.projectEntity.projectStatus,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: customColor.dashboardChipNeutralText!,
                  ),
                ),
              ),
              SizedBox(
                width: 4,
              ),
              Text(
                "Created ${_formatDate(widget.projectEntity.createdAt)}",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: customColor.dashboardChipNeutralText!,
                ),
              )
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            widget.projectEntity.projectDescription,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: customColor.dashboardChartLabel!,
            ),
            textAlign: TextAlign.justify,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(
            height: 8,
          ),
          getToDoProjectProvider.when(data: (data) {
            if (data == null) {
              return _toDoPercentageSectionShimmer();
            }

            // get all data
            final getAllDataNum = data.length;
            final getDoneToDo = data
                .where((element) => element.toDoState == "FINISHED_TO_DO")
                .length;

            return _toDoPercentageSection(
                getAllDataNum, getDoneToDo, customColor);
          }, error: (error, stackTrace) {
            return Text(
              "${error.toString()} ${stackTrace.toString()}",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: customColor.errorColor!,
              ),
              textAlign: TextAlign.justify,
            );
          }, loading: () {
            return _toDoPercentageSectionShimmer();
          }),
          SizedBox(
            height: 8,
          ),
          Divider(
            height: 12,
            thickness: 1.5,
            color: customColor.dashboardDividerColor!,
          ),
          SizedBox(
            height: 8,
          ),
          getLeaderDetailProvider.when(data: (data) {
            if (data == null) {
              return _leaderProjectSectionShimmer();
            }

            return _leaderProjectSection(data, customColor);
          }, error: (error, stackTrace) {
            return Text(
              "${error.toString()} ${stackTrace.toString()}",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: customColor.errorColor!,
              ),
              textAlign: TextAlign.justify,
            );
          }, loading: () {
            return _leaderProjectSectionShimmer();
          })
        ],
      ),
    );
  }

  ButtonStyle _itemStyle(Color color) {
    return ButtonStyle(
      foregroundColor: WidgetStatePropertyAll(color),
      iconColor: WidgetStatePropertyAll(color),
      overlayColor: WidgetStatePropertyAll(color.withValues(alpha: 0.08)),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      ),
      textStyle: const WidgetStatePropertyAll(
        TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    );
  }
}

Widget _toDoPercentageSection(
    int numToDo, int numToDoDone, AppCustomColors customColor) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // header
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "To-dos",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: customColor.dashboardTextSecondary!,
            ),
          ),
          Text(
            "$numToDoDone of $numToDo done",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: customColor.dashboardTextSecondary!,
            ),
          )
        ],
      ),
      SizedBox(
        height: 6,
      ),
      StatBarRow(
        item: StatBarData("", numToDoDone, needsAction: false),
        color: customColor.dashboardChartTrackColor!,
        fill: customColor.dashboardConnected!,
        fraction: numToDo == 0 ? 0 : numToDoDone / numToDo,
      ),
    ],
  );
}

Widget _toDoPercentageSectionShimmer() {
  return AppShimmer(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Flexible(
              child: ShimmerBone(height: 16, width: 70),
            ),
            Spacer(),
            Flexible(
              child: ShimmerBone(height: 16, width: 110),
            ),
          ],
        ),
        SizedBox(
          height: 6,
        ),
        // progress bar (full width)
        ShimmerBone(
          height: 10,
          radius: 5,
        ),
      ],
    ),
  );
}

Widget _leaderProjectSection(UserModel user, AppCustomColors customColor) {
  // get login user
  final getLoginUserId = sl<SharedPreferences>().getString("user_id") ?? "";

  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TeamAvatar(
            id: user.userId,
            name: "${user.firstName} ${user.lastName}",
            size: 43,
            circle: true,
          ),
          SizedBox(
            width: 12,
          ),
          Text(
            "Led by",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: customColor.dashboardTextSecondary!,
            ),
          ),
          SizedBox(
            width: 3,
          ),
          Text(
            user.userName,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w900,
              color: customColor.dashboardTextPrimary!,
            ),
          )
        ],
      ),
      if (getLoginUserId.isNotEmpty && getLoginUserId == user.userId)
        Container(
          padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            color: customColor.dashboardChipNeutralBg,
          ),
          child: Text(
            "You",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: customColor.dashboardChipNeutralText!,
            ),
          ),
        ),
    ],
  );
}

Widget _leaderProjectSectionShimmer() {
  return AppShimmer(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ShimmerBone(
          width: 43,
          height: 43,
          circle: true,
        ),
        SizedBox(
          width: 12,
        ),
        // "Led by"
        ShimmerBone(
          height: 16,
          width: 50,
        ),
        SizedBox(
          width: 6,
        ),
        Flexible(
          child: ShimmerBone(
            height: 16,
            width: 130,
          ),
        ),
      ],
    ),
  );
}

String _formatDate(String isoDate) {
  final DateTime? date = DateTime.tryParse(isoDate);
  if (date == null) return isoDate;
  return DateFormat('d MMM yyyy').format(date.toLocal());
}
