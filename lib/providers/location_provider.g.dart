// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(Location)
const locationProvider = LocationProvider._();

final class LocationProvider
    extends $AsyncNotifierProvider<Location, CustomPlacemark> {
  const LocationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'locationProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$locationHash();

  @$internal
  @override
  Location create() => Location();
}

String _$locationHash() => r'ad65e4eb21c990c83eefa02dd7419b092864ffcc';

abstract class _$Location extends $AsyncNotifier<CustomPlacemark> {
  FutureOr<CustomPlacemark> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<CustomPlacemark>, CustomPlacemark>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<CustomPlacemark>, CustomPlacemark>,
              AsyncValue<CustomPlacemark>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
