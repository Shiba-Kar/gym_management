// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'technician_tickets_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

/// Technician tickets provider for managing tickets assigned to the current technician
///
/// This provider handles:
/// - Listing all tickets assigned to the current technician
/// - Real-time updates for assigned tickets
/// - Ticket status management
/// - Profile fetching for customers and technicians
@ProviderFor(TechnicianTickets)
const technicianTicketsProvider = TechnicianTicketsProvider._();

/// Technician tickets provider for managing tickets assigned to the current technician
///
/// This provider handles:
/// - Listing all tickets assigned to the current technician
/// - Real-time updates for assigned tickets
/// - Ticket status management
/// - Profile fetching for customers and technicians
final class TechnicianTicketsProvider
    extends $AsyncNotifierProvider<TechnicianTickets, List<CustomerTicket>> {
  /// Technician tickets provider for managing tickets assigned to the current technician
  ///
  /// This provider handles:
  /// - Listing all tickets assigned to the current technician
  /// - Real-time updates for assigned tickets
  /// - Ticket status management
  /// - Profile fetching for customers and technicians
  const TechnicianTicketsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'technicianTicketsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$technicianTicketsHash();

  @$internal
  @override
  TechnicianTickets create() => TechnicianTickets();
}

String _$technicianTicketsHash() => r'fce80493fc5496963fd417c5270c7cf2a74bb79c';

abstract class _$TechnicianTickets
    extends $AsyncNotifier<List<CustomerTicket>> {
  FutureOr<List<CustomerTicket>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<AsyncValue<List<CustomerTicket>>, List<CustomerTicket>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<CustomerTicket>>,
                List<CustomerTicket>
              >,
              AsyncValue<List<CustomerTicket>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
