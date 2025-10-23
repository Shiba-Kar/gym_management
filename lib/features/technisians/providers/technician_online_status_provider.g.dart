// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'technician_online_status_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

/// Provider for managing technician online/offline status
@ProviderFor(TechnicianOnlineStatus)
const technicianOnlineStatusProvider = TechnicianOnlineStatusProvider._();

/// Provider for managing technician online/offline status
final class TechnicianOnlineStatusProvider
    extends $NotifierProvider<TechnicianOnlineStatus, bool> {
  /// Provider for managing technician online/offline status
  const TechnicianOnlineStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'technicianOnlineStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$technicianOnlineStatusHash();

  @$internal
  @override
  TechnicianOnlineStatus create() => TechnicianOnlineStatus();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$technicianOnlineStatusHash() =>
    r'7b8748a92da2719e14c971488b92ba80d5030dbb';

abstract class _$TechnicianOnlineStatus extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
