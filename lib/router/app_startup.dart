import 'package:gym_management/providers/signoz_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/auth/providers/providers.dart';
import '../config/utils.dart';
part 'app_startup.g.dart';

@Riverpod(keepAlive: false)
Future<void> appStartup(Ref ref) async {
  // Initialize OpenTelemetry traces, metrics, and error hooks
  initOpenTelemetry();

  ref.onDispose(() {
    ref.invalidate(authProvider);
    // ref.invalidate(interestProvider);
    // ref.invalidate(subacriptionPProvider);
    // ref.invalidate(spaceRecProvider);
    // ref.invalidate(postRecProvider);
  });

  // Initialize RevenueCat early in the app startup
  try {
    // await RevenueCatService.instance.initialize();
  } catch (e) {
    // Log error but don't fail app startup
    Utils.debLog('Failed to initialize RevenueCat: $e');
  }

  //await Utils.checkPermissions();
  //await Future.delayed(Duration(seconds: 100000000));
  final auth = await ref.read(authProvider.future);
  // await ref.read(interestProvider.future);
  // await ref.read(onboardingProvider.future);
  // // await ref.read(notificationPProvider.future);
  if (auth == null) return;
  // await ref.read(postRecProvider.future);
  // await ref.read(spaceRecProvider.future);
  return;
}
