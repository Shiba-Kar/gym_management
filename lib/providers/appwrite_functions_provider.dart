import 'package:appwrite/appwrite.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'appwrite_client_provider.dart';
part 'appwrite_functions_provider.g.dart';

@riverpod
class AppwriteFunction extends _$AppwriteFunction {
  @override
  Functions build() => Functions(ref.read(appwriteClientProvider));
}
