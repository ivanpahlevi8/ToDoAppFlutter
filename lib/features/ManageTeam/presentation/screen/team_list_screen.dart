import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';
import 'package:to_do_app_flutter/features/ManageTeam/domain/entities/team_entity.dart';
import 'package:to_do_app_flutter/features/ManageTeam/domain/entities/team_list_view_entity.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/async_ui.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/controller/create_team_provider.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/controller/delete_team_provider.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/controller/get_teams_byuserid_provider.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/controller/leave_team_provider.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/widget/team_list_item_widget.dart';
import 'package:to_do_app_flutter/features/ManageTeam/presentation/widget/team_list_item_widget_shimmer.dart';

class TeamListScreen extends ConsumerStatefulWidget {
  const TeamListScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TeamListScreenState();
}

class _TeamListScreenState extends ConsumerState<TeamListScreen> {
  @override
  void initState() {
    Future.microtask(() {
      ref.read(getTeamsByuseridProviderProvider.notifier).getTeamsByUserId();
    });
    super.initState();
  }

  bool _ownsTeamAction = false;

  void _deleteTeam(int teamId) {
    _ownsTeamAction = true;
    ref.read(deleteTeamProviderProvider.notifier).deleteTeam(teamId: teamId);
  }

  void _leaveTeam(int teamId) {
    _ownsTeamAction = true;
    ref.read(leaveTeamProviderProvider.notifier).leaveTeam(teamId: teamId);
  }

  @override
  Widget build(BuildContext context) {
    final getAllTeamProvider = ref.watch(getTeamsByuseridProviderProvider);

    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    // listne on create team
    ref.listen<AsyncValue<TeamEntity?>>(createTeamProviderProvider, (
      prev,
      next,
    ) {
      next.onCreateTeam(context, ref);
    });

    // listen on create team
    ref.listen<AsyncValue<String?>>(deleteTeamProviderProvider, (prev, next) {
      if (!_ownsTeamAction) return;
      if (!next.isLoading) _ownsTeamAction = false; // finished
      next.onDeleteTeam(context, ref);
    });

    // listen on leave team
    ref.listen<AsyncValue<String?>>(leaveTeamProviderProvider, (prev, next) {
      if (!_ownsTeamAction) return;
      if (!next.isLoading) _ownsTeamAction = false; // finished
      next.onLeaveTeam(context, ref);
    });

    return Column(
      children: [
        Expanded(
          child: getAllTeamProvider.when(
            data: (data) {
              if (data != null) {
                // create list for data as lead and member
                List<TeamListViewEntity> teamAsLeader =
                    data.filter((t) => t.isTeamLead == true).toList();

                List<TeamListViewEntity> teamAsMember =
                    data.filter((t) => t.isTeamLead == false).toList();

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // as lead
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "Teams you lead",
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w900,
                                      color: customColor.dashboardTextPrimary!,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 2,
                                  ),
                                  Container(
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: customColor.dashboardCardColor!,
                                    ),
                                    child: Text(
                                      teamAsLeader.length.toString(),
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color:
                                            customColor.dashboardTextSecondary!,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(
                                height: 8,
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 16, horizontal: 12),
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(18)),
                                  color: customColor.dashboardCardColor!,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ...teamAsLeader.map((team) {
                                      return Column(
                                        children: [
                                          TeamListItemWidget(
                                              teamListViewEntity: team,
                                              onDelete: _deleteTeam,
                                              onLeave: _leaveTeam),
                                          if (team.teamEntity.teamId !=
                                              teamAsLeader[
                                                      teamAsLeader.length - 1]
                                                  .teamEntity
                                                  .teamId)
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10.0),
                                              child: Divider(
                                                height: 12,
                                                thickness: 1.5,
                                                color: customColor
                                                    .dashboardDividerColor!,
                                              ),
                                            ),
                                        ],
                                      );
                                    })
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      // as member
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "Teams you're in",
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w900,
                                      color: customColor.dashboardTextPrimary!,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 2,
                                  ),
                                  Container(
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: customColor.dashboardCardColor!,
                                    ),
                                    child: Text(
                                      teamAsMember.length.toString(),
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color:
                                            customColor.dashboardTextSecondary!,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(
                                height: 8,
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 16, horizontal: 12),
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(18)),
                                  color: customColor.dashboardCardColor!,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ...teamAsMember.map((team) {
                                      return Column(
                                        children: [
                                          TeamListItemWidget(
                                              teamListViewEntity: team,
                                              onDelete: _deleteTeam,
                                              onLeave: _leaveTeam),
                                          if (team.teamEntity.teamId !=
                                              teamAsMember[
                                                      teamAsMember.length - 1]
                                                  .teamEntity
                                                  .teamId)
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10.0),
                                              child: Divider(
                                                height: 12,
                                                thickness: 1.5,
                                                color: customColor
                                                    .dashboardDividerColor!,
                                              ),
                                            ),
                                        ],
                                      );
                                    })
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                );
              }

              return const TeamListShimmer();
            },
            error: (error, stackTrace) {
              return Center(
                child: Text(
                  "${error.toString()}, ${stackTrace.toString()}",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Colors.red,
                  ),
                ),
              );
            },
            loading: () {
              return const TeamListShimmer();
            },
          ),
        ),
      ],
    );
  }
}
