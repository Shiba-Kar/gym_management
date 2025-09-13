import 'package:appwrite/appwrite.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'appwrite_client_provider.dart';
part 'appwrite_database_provider.g.dart';

@riverpod
class AppwriteDatabase extends _$AppwriteDatabase {
  @override
  Databases build() => Databases(ref.read(appwriteClientProvider));
}
