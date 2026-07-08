import 'package:firebase_core/firebase_core.dart';
import 'package:gym_management/app.dart';
import 'package:gym_management/config/utils.dart';
import 'package:gym_management/firebase_options.dart';
import 'package:gym_management/providers/signoz_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  //await setupFlutterNotifications();
  // showFlutterNotification(message);
  // If you're going to use other Firebase services in the background, such as Firestore,
  // make sure you call `initializeApp` before using other Firebase services.
  Utils.debLog('Handling a background message ${message.messageId}');
}

bool isFlutterLocalNotificationsInitialized = false;
//ॐ ☸ ✟ ﷲ ☬ ☯︎
void main() async {
  appStartTimestamp = DateTime.now().millisecondsSinceEpoch;
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  !kIsWeb ? FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding) : null;
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // await Hive.initFlutter();

  // Hive.registerAdapter(SpaceAdapter());
  // Hive.registerAdapter(ProfileAdapter());
  // Hive.registerAdapter(LoginSourceAdapter());
  //Hive.registerAdapter(AppUserAdapter());
  // Hive.registerAdapter(TargetAdapter());

  // await Hive.openBox<bool>('onboarding');
  //await Hive.openBox<Space>('spaceCache');
  //await Hive.openBox<AppUser>('appUserCache');

  !kIsWeb ? FlutterNativeSplash.remove() : null;

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  // !kIsWeb ? await _checkPermissions() : null;
  runApp(
    ProviderScope(
      observers: [
        OtelProviderObserver(),
      ],
      child: const RootAppWidget(),
    ),
  );
}
