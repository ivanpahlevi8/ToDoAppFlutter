import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:to_do_app_flutter/core/models/user_model.dart';
import 'package:to_do_app_flutter/core/services/service_locator.dart';
import 'package:to_do_app_flutter/features/ManageProject/domain/usecase/manage_project_usecase.dart';

part 'get_leader_detail_provider.g.dart';

@riverpod
class GetLeaderDetailProvider extends _$GetLeaderDetailProvider {
  @override
  FutureOr<UserModel?> build() {
    return null;
  }

  Future<void> getLeaderDetail({required String userId}) async {
    state = AsyncValue.loading();

    final result = await sl<ManageProjectUsecase>()
        .getUserLeaderDetail(userId: userId)
        .run();

    result.fold((l) {
      state = AsyncValue.error(l.error!, l.stackTrace!);
    }, (r) {
      state = AsyncValue.data(r);
    });
  }
}
