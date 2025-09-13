// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_dashboard_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(AdminDashboardNotifier)
const adminDashboardNotifierProvider = AdminDashboardNotifierProvider._();

final class AdminDashboardNotifierProvider
    extends $AsyncNotifierProvider<AdminDashboardNotifier, AdminDashboardData> {
  const AdminDashboardNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminDashboardNotifierProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminDashboardNotifierHash();

  @$internal
  @override
  AdminDashboardNotifier create() => AdminDashboardNotifier();
}

String _$adminDashboardNotifierHash() =>
    r'c40b20412be2d41d0aac18b635eaf2ec5bac53cd';

abstract class _$AdminDashboardNotifier
    extends $AsyncNotifier<AdminDashboardData> {
  FutureOr<AdminDashboardData> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<AdminDashboardData>, AdminDashboardData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AdminDashboardData>, AdminDashboardData>,
              AsyncValue<AdminDashboardData>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
