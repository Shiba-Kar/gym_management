// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cache_manager_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(CacheManager)
const cacheManagerProvider = CacheManagerProvider._();

final class CacheManagerProvider
    extends $NotifierProvider<CacheManager, CachedImageBase64Manager> {
  const CacheManagerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cacheManagerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cacheManagerHash();

  @$internal
  @override
  CacheManager create() => CacheManager();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CachedImageBase64Manager value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CachedImageBase64Manager>(value),
    );
  }
}

String _$cacheManagerHash() => r'78d38513d477fe725c92d543cc86602c62429310';

abstract class _$CacheManager extends $Notifier<CachedImageBase64Manager> {
  CachedImageBase64Manager build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<CachedImageBase64Manager, CachedImageBase64Manager>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CachedImageBase64Manager, CachedImageBase64Manager>,
              CachedImageBase64Manager,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
