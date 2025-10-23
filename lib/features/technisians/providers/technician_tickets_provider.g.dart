// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'technician_tickets_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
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

String _$technicianTicketsHash() => r'd27a8439b2c97eff29bab6935a6f2f806f5e5d7b';

/// Technician tickets provider for managing tickets assigned to the current technician
///
/// This provider handles:
/// - Listing all tickets assigned to the current technician
/// - Real-time updates for assigned tickets
/// - Ticket status management
/// - Profile fetching for customers and technicians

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
