// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_stats_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AdminStatsP)
final adminStatsPProvider = AdminStatsPProvider._();

final class AdminStatsPProvider
    extends $AsyncNotifierProvider<AdminStatsP, AdminStats> {
  AdminStatsPProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminStatsPProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminStatsPHash();

  @$internal
  @override
  AdminStatsP create() => AdminStatsP();
}

String _$adminStatsPHash() => r'da04aafa7ba35bfa634e62763e75e0d3da0eae91';

abstract class _$AdminStatsP extends $AsyncNotifier<AdminStats> {
  FutureOr<AdminStats> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AdminStats>, AdminStats>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AdminStats>, AdminStats>,
              AsyncValue<AdminStats>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
