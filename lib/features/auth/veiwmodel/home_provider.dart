import 'dart:convert';

import 'package:bold_driver/features/home/model/rideaccept_model.dart';
import 'package:bold_driver/features/auth/repositories/auth_remote.dart';
import 'package:bold_driver/util/variable.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_provider.g.dart';

@riverpod
class HomeProviderModel extends _$HomeProviderModel {
  late AuthRemoteRepository authRemoteRepository;

  @override
  AsyncValue<dynamic>? build() {
    // authRemoteRepository = ref.watch(authRemoteRepositoryProvider);
    return null;
  }

  Future<bool> acceptRide({
    required String rideId,
  }) async {
    print('pressed');
    final res = await authRemoteRepository.acceptRate(rideId: rideId);

    return res.fold(
      (l) {
        print('accept ride ${l.toString()}');
        return false;
      },
      (r) {
        var decodedResponse = json.decode(r);
        rideAcceptedModel = RideAcceptedModel.fromJson(decodedResponse);
        return true;
      },
    );
  }
}
