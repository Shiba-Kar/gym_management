// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appwrite_database_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AppwriteDatabase)
const appwriteDatabaseProvider = AppwriteDatabaseProvider._();

final class AppwriteDatabaseProvider
    extends $NotifierProvider<AppwriteDatabase, TablesDB> {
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
  Override overrideWithValue(TablesDB value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TablesDB>(value),
    );
  }
}

String _$appwriteDatabaseHash() => r'1d268d38975ef92ef0bf31da5b957d67ad9becfa';

abstract class _$AppwriteDatabase extends $Notifier<TablesDB> {
  TablesDB build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<TablesDB, TablesDB>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TablesDB, TablesDB>,
              TablesDB,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
