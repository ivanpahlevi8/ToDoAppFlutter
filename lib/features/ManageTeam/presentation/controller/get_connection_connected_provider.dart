import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:to_do_app_flutter/core/services/service_locator.dart';
import 'package:to_do_app_flutter/features/ManageConnections/domain/entities/connection_view_entity.dart';
import 'package:to_do_app_flutter/features/ManageConnections/domain/usecase/connection_remote_usecase.dart';

part 'get_connection_connected_provider.g.dart';

@riverpod
class GetConnectionConnectedProvider extends _$GetConnectionConnectedProvider {
  @override
  FutureOr<List<ConnectionViewEntity>?> build() {
    return null;
  }

  Future<void> getConnectionConnectedUser({required String searchName}) async {
    state = AsyncValue.loading();

    final getData =
        await sl<ConnectionRemoteUsecase>().getAllUserConnection().run();

    getData.fold((l) {
      state = AsyncValue.error(l.error!, l.stackTrace!);
    }, (r) {
      // create for result
      List<ConnectionViewEntity> result = List.empty();

      if (searchName != "") {
        // do a filter based on input
        result = r.filter((t) {
          return t.userModel.userName.contains(searchName);
        }).toList();
      } else {
        result = r;
      }

      state = AsyncValue.data(result);
    });
  }
}
