// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tec_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(Tech)
const techProvider = TechProvider._();

final class TechProvider extends $AsyncNotifierProvider<Tech, List<Profile>> {
  const TechProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'techProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$techHash();

  @$internal
  @override
  Tech create() => Tech();
}

String _$techHash() => r'91394a96fe1871af37b30f3bfe6fdfa5c8f4b6fc';

abstract class _$Tech extends $AsyncNotifier<List<Profile>> {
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
