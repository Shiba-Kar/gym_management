import 'package:appwrite/appwrite.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'traced_client.dart';
import 'signoz_provider.dart';

import '../config/appwrite_config.dart';
part 'appwrite_client_provider.g.dart';

@Riverpod(keepAlive: true)
class AppwriteClient extends _$AppwriteClient {
  @override
  Client build() {
    final client = Client(endPoint: AppwriteConfig.endpoint, selfSigned: false)
      ..setProject(AppwriteConfig.projectId);
    final tracer = ref.read(otelTracerProvider);
    return TracedClient(client, tracer);
  }

  Future<String> ping() async {
    return await state.ping();
  }
}
