// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appwrite_database_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(AppwriteDatabase)
const appwriteDatabaseProvider = AppwriteDatabaseProvider._();

final class AppwriteDatabaseProvider
    extends $NotifierProvider<AppwriteDatabase, Databases> {
  const AppwriteDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appwriteDatabaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appwriteDatabaseHash();

  @$internal
  @override
  AppwriteDatabase create() => AppwriteDatabase();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Databases value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Databases>(value),
    );
  }
}

String _$appwriteDatabaseHash() => r'42d2e5f6ad0b65df681dc58e5a80ffc2ca2ff728';

abstract class _$AppwriteDatabase extends $Notifier<Databases> {
  Databases build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Databases, Databases>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Databases, Databases>,
              Databases,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
