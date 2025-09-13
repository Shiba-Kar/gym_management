// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'technician_dashboard_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(TechnicianDashboardNotifier)
const technicianDashboardNotifierProvider =
    TechnicianDashboardNotifierProvider._();

final class TechnicianDashboardNotifierProvider
    extends
        $AsyncNotifierProvider<
          TechnicianDashboardNotifier,
          TechnicianDashboardData
        > {
  const TechnicianDashboardNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'technicianDashboardNotifierProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$technicianDashboardNotifierHash();

  @$internal
  @override
  TechnicianDashboardNotifier create() => TechnicianDashboardNotifier();
}

String _$technicianDashboardNotifierHash() =>
    r'd57b9d982d8dec9903bb9ad468d42f82400cc58c';

abstract class _$TechnicianDashboardNotifier
    extends $AsyncNotifier<TechnicianDashboardData> {
  FutureOr<TechnicianDashboardData> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<TechnicianDashboardData>,
              TechnicianDashboardData
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<TechnicianDashboardData>,
                TechnicianDashboardData
              >,
              AsyncValue<TechnicianDashboardData>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
