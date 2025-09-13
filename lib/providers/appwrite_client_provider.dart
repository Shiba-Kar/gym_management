import 'package:appwrite/appwrite.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../config/appwrite_config.dart';
part 'appwrite_client_provider.g.dart';

@Riverpod(keepAlive: true)
class AppwriteClient extends _$AppwriteClient {
  @override
  Client build() {
    return Client(endPoint: AppwriteConfig.endpoint, selfSigned: false)
      ..setProject(AppwriteConfig.projectId);
  }

  Future<String> ping() async {
    return await state.ping();
  }
}
