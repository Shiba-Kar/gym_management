import 'package:appwrite/appwrite.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'appwrite_client_provider.dart';
part 'appwrite_account_provider.g.dart';

@riverpod
class AppwriteAccount extends _$AppwriteAccount {
  @override
  Account build() => Account(ref.read(appwriteClientProvider));
}
