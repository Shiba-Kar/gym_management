// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appwrite_functions_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(AppwriteFunction)
const appwriteFunctionProvider = AppwriteFunctionProvider._();

final class AppwriteFunctionProvider
    extends $NotifierProvider<AppwriteFunction, Functions> {
  const AppwriteFunctionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appwriteFunctionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appwriteFunctionHash();

  @$internal
  @override
  AppwriteFunction create() => AppwriteFunction();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Functions value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Functions>(value),
    );
  }
}

String _$appwriteFunctionHash() => r'c00fdeac11b1f32fddd1c6063a767a58877ee66d';

abstract class _$AppwriteFunction extends $Notifier<Functions> {
  Functions build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Functions, Functions>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Functions, Functions>,
              Functions,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
