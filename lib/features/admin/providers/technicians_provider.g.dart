// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'technicians_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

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

String _$techniciansHash() => r'693b19018d65a56d7f360e0ac8557432a4895e84';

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
