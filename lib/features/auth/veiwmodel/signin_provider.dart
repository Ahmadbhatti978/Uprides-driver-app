import 'dart:developer';

import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../util/variable.dart';
import '../repositories/auth_remote.dart';
part 'signin_provider.g.dart';

@riverpod
class SigninProvider extends _$SigninProvider {
  late AuthRemoteRepository authRemoteRepository;
  String? token;
  String? name;

  @override
  AsyncValue<dynamic>? build() {
    // authRemoteRepository = ref.watch(authRemoteRepositoryProvider);
    return null;
  }

  Future<bool> loginWithEmail() async {
    final res = await authRemoteRepository.loginWithEmail(token ?? "");

    return res.fold((l) {
      print(l.message);
      return false;
    }, (r) {
      log('VALUE OF $r');
      driverModel = r;
      // AuthLocalRepo.saveModel(r);
      return true;
    });
  }

  Future<bool> updateOtp(String otp) async {
    final res = await authRemoteRepository.verifyEmail(
      otp: otp,
      emailToken: token ?? '',
    );
    log('token is $res');
    return res.fold((l) {
      print(l.message);
      return false;
    }, (r) {
      return true;
    });
  }

  Future<bool> updateEmail() async {
    final res = await authRemoteRepository.sentEmail(email: name ?? '');
    log('token is $res');
    return res.fold((l) {
      print(l.message);
      return false;
    }, (r) {
      token = r.toString();
      return true;
    });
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
