// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'technicians_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(Technicians)
const techniciansProvider = TechniciansProvider._();

final class TechniciansProvider
    extends $AsyncNotifierProvider<Technicians, List<Profile>> {
  const TechniciansProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'techniciansProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$techniciansHash();

  @$internal
  @override
  Technicians create() => Technicians();
}

String _$techniciansHash() => r'12ae1e17e2c9b865bbaaac97058f877cda582157';

abstract class _$Technicians extends $AsyncNotifier<List<Profile>> {
  FutureOr<List<Profile>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Profile>>, List<Profile>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Profile>>, List<Profile>>,
              AsyncValue<List<Profile>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
