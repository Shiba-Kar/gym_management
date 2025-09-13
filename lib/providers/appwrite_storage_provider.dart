import 'package:appwrite/appwrite.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'appwrite_client_provider.dart';
part 'appwrite_storage_provider.g.dart';

@riverpod
class AppwriteStorage extends _$AppwriteStorage {
  @override
  Storage build() => Storage(ref.read(appwriteClientProvider));
}
