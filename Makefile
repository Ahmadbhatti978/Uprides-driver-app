# Run app with dev Firebase config
dev:
	make update-api-config-dev
	make switch-firebase-options-dev
	dart tool/switch_firebase.dart dev
	flutter run -t lib/main.dart

# Run app with dev and prod Firebase config
dev-prod:
	make update-api-config-dev
	make switch-firebase-options-prod
	dart tool/switch_firebase.dart prod
	flutter run -t lib/main.dart

# Run app with uat Firebase config
uat:
	make update-api-config-uat
	make switch-firebase-options-uat
	dart tool/switch_firebase.dart dev
	flutter run -t lib/main.dart

# Run app with uat and prod Firebase config
uat-prod:
	make update-api-config-uat
	make switch-firebase-options-prod
	dart tool/switch_firebase.dart prod
	flutter run -t lib/main.dart

# Run app with prod Firebase config
prod:
	make update-api-config-prod
	make switch-firebase-options-prod
	dart tool/switch_firebase.dart prod
	flutter run -t lib/main.dart

# Build release APK for prod
build-prod:
	make update-api-config-prod
	make switch-firebase-options-prod
	dart tool/switch_firebase.dart prod
	flutter build apk --release --no-tree-shake-icons

# Build release APK for dev
build-dev:
	make update-api-config-dev
	make switch-firebase-options-dev
	dart tool/switch_firebase.dart dev
	flutter build apk --release --no-tree-shake-icons

# Build Android App Bundle (AAB) for prod
bundle-prod:
	make update-api-config-prod
	make switch-firebase-options-prod
	dart tool/switch_firebase.dart prod
	flutter build appbundle --release --no-tree-shake-icons

# Build Android App Bundle (AAB) for dev
bundle-dev:
	make update-api-config-dev
	make switch-firebase-options-dev
	dart tool/switch_firebase.dart dev
	flutter build appbundle --release --no-tree-shake-icons

# Build iOS release for prod (requires Xcode & macOS)
ios-prod:
	make update-api-config-prod
	make switch-firebase-options-prod
	dart tool/switch_firebase.dart prod
	flutter build ios --release --no-tree-shake-icons

# Build iOS release for dev
ios-dev:
	make update-api-config-dev
	make switch-firebase-options-dev
	dart tool/switch_firebase.dart dev
	flutter build ios --release --no-tree-shake-icons

# Update api_helper.dart to use dev environment
update-api-config-dev:
	sed -i '' 's|final Environment currentEnv = Environment\..*;|final Environment currentEnv = Environment.dev;|' lib/util/api/api_helper.dart
	sed -i '' 's|final bool usePersona = .*;|final bool usePersona = false;|' lib/util/api/api_helper.dart

# Update api_helper.dart to use uat environment
update-api-config-uat:
	sed -i '' 's|final Environment currentEnv = Environment\..*;|final Environment currentEnv = Environment.uat;|' lib/util/api/api_helper.dart
	sed -i '' 's|final bool usePersona = .*;|final bool usePersona = false;|' lib/util/api/api_helper.dart

# Update api_helper.dart to use prod environment
update-api-config-prod:
	sed -i '' 's|final Environment currentEnv = Environment\..*;|final Environment currentEnv = Environment.prod;|' lib/util/api/api_helper.dart
	sed -i '' 's|final bool usePersona = .*;|final bool usePersona = false;|' lib/util/api/api_helper.dart

# Switch firebase_options.dart for dev
switch-firebase-options-dev:
	cp firebase_configs/firebase_options_dev.dart lib/firebase_options.dart

# Switch firebase_options.dart for uat
switch-firebase-options-uat:
	cp firebase_configs/firebase_options_dev.dart lib/firebase_options.dart

# Switch firebase_options.dart for prod
switch-firebase-options-prod:
	cp firebase_configs/firebase_options_prod.dart lib/firebase_options.dart
