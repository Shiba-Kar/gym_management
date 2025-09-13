// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appwrite_storage_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(AppwriteStorage)
const appwriteStorageProvider = AppwriteStorageProvider._();

final class AppwriteStorageProvider
    extends $NotifierProvider<AppwriteStorage, Storage> {
  const AppwriteStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appwriteStorageProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appwriteStorageHash();

  @$internal
  @override
  AppwriteStorage create() => AppwriteStorage();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Storage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Storage>(value),
    );
  }
}

String _$appwriteStorageHash() => r'd47001678575d231eb18921470373306a949608c';

abstract class _$AppwriteStorage extends $Notifier<Storage> {
  Storage build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Storage, Storage>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Storage, Storage>,
              Storage,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
