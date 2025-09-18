import 'package:bold_driver/features/auth/repositories/user_notifier.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

@riverpod
UserNotifier userRemoteRepository(UserNotifier ref) {
  return UserNotifier();
}
