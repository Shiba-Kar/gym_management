// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tec_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(Ticket)
const ticketProvider = TicketProvider._();

final class TicketProvider extends $AsyncNotifierProvider<Ticket, Profile?> {
  const TicketProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ticketProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ticketHash();

  @$internal
  @override
  Ticket create() => Ticket();
}

String _$ticketHash() => r'1641cff1d8cd3bfeaec657e0efa00ae7d511692b';

abstract class _$Ticket extends $AsyncNotifier<Profile?> {
  FutureOr<Profile?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<Profile?>, Profile?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<Profile?>, Profile?>,
              AsyncValue<Profile?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
