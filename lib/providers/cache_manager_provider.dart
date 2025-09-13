import 'package:cached_memory_image/cached_memory_image.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'cache_manager_provider.g.dart';

@Riverpod(keepAlive: true)
class CacheManager extends _$CacheManager {
  @override
  CachedImageBase64Manager build() => CachedImageBase64Manager.instance();

  Future<bool> exists(String fileID) async {
    final x = await state.isExists(fileID);
    // Utils.debLog("File id $fileID exists: $x");
    return x;
  }
}
