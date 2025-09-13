import 'package:appwrite/appwrite.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'appwrite_client_provider.dart';
part 'appwrite_realtime_provider.g.dart';

@riverpod
class AppwriteRealtime extends _$AppwriteRealtime {
  @override
  Realtime build() => Realtime(ref.read(appwriteClientProvider));
}
