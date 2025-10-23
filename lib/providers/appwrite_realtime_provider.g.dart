// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appwrite_realtime_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AppwriteRealtime)
const appwriteRealtimeProvider = AppwriteRealtimeProvider._();

final class AppwriteRealtimeProvider
    extends $NotifierProvider<AppwriteRealtime, Realtime> {
  const AppwriteRealtimeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appwriteRealtimeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appwriteRealtimeHash();

  @$internal
  @override
  AppwriteRealtime create() => AppwriteRealtime();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Realtime value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Realtime>(value),
    );
  }
}

String _$appwriteRealtimeHash() => r'b8920c69e5d72752ecea3fedd5a5dd81345ed152';

abstract class _$AppwriteRealtime extends $Notifier<Realtime> {
  Realtime build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Realtime, Realtime>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Realtime, Realtime>,
              Realtime,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
