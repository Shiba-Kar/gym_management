import 'package:appwrite/appwrite.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'appwrite_client_provider.dart';

part 'appwrite_avatar_provider.g.dart';

@riverpod
class AppwriteAvatar extends _$AppwriteAvatar {
  @override
  Avatars build() => Avatars(ref.read(appwriteClientProvider));
}
