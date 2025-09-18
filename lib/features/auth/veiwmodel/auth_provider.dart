import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../repositories/auth_remote.dart';

part 'auth_provider.g.dart';

@riverpod
class AuthVeiwModal extends _$AuthVeiwModal {
  late AuthRemoteRepository authRemoteRepository;

  @override
  AsyncValue<dynamic>? build() {
    // authRemoteRepository = ref.watch(authRemoteRepositoryProvider);
    return null;
  }

  Future<void> verifyOtp({
    required String otp,
  }) async {
    print('pressed');
    state = const AsyncValue.loading();
    final res = await authRemoteRepository.loginWithOtp(otp: otp);

    final val = switch (res) {
      Left(value: final l) => state = AsyncValue.error(
          l.message,
          StackTrace.current,
        ),
      Right(value: final r) => state = AsyncValue.data(r),
    };
    print(val);
  }
}
