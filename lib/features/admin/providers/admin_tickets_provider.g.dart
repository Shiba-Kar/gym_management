// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_tickets_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Admin tickets provider for managing all service tickets
///
/// This provider handles:
/// - Listing all tickets with filtering and pagination
/// - Ticket status management and updates
/// - Ticket assignment to technicians
/// - Real-time ticket monitoring
/// - Search and filtering capabilities

@ProviderFor(AdminTickets)
const adminTicketsProvider = AdminTicketsProvider._();

/// Admin tickets provider for managing all service tickets
///
/// This provider handles:
/// - Listing all tickets with filtering and pagination
/// - Ticket status management and updates
/// - Ticket assignment to technicians
/// - Real-time ticket monitoring
/// - Search and filtering capabilities
final class AdminTicketsProvider
    extends $AsyncNotifierProvider<AdminTickets, List<CustomerTicket>> {
  /// Admin tickets provider for managing all service tickets
  ///
  /// This provider handles:
  /// - Listing all tickets with filtering and pagination
  /// - Ticket status management and updates
  /// - Ticket assignment to technicians
  /// - Real-time ticket monitoring
  /// - Search and filtering capabilities
  const AdminTicketsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminTicketsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminTicketsHash();

  @$internal
  @override
  AdminTickets create() => AdminTickets();
}

String _$adminTicketsHash() => r'81bd8f60725cb75c725ebe9f425ded94e56b5631';

/// Admin tickets provider for managing all service tickets
///
/// This provider handles:
/// - Listing all tickets with filtering and pagination
/// - Ticket status management and updates
/// - Ticket assignment to technicians
/// - Real-time ticket monitoring
/// - Search and filtering capabilities

abstract class _$AdminTickets extends $AsyncNotifier<List<CustomerTicket>> {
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

/// Provider for ticket statistics

@ProviderFor(ticketStatistics)
const ticketStatisticsProvider = TicketStatisticsProvider._();

/// Provider for ticket statistics

final class TicketStatisticsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, int>>,
          Map<String, int>,
          FutureOr<Map<String, int>>
        >
    with $FutureModifier<Map<String, int>>, $FutureProvider<Map<String, int>> {
  /// Provider for ticket statistics
  const TicketStatisticsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ticketStatisticsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ticketStatisticsHash();

  @$internal
  @override
  $FutureProviderElement<Map<String, int>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<String, int>> create(Ref ref) {
    return ticketStatistics(ref);
  }
}

String _$ticketStatisticsHash() => r'd48f5007c497d071408e188659610001f08e526a';

/// Provider for recent tickets

@ProviderFor(recentTickets)
const recentTicketsProvider = RecentTicketsFamily._();

/// Provider for recent tickets

final class RecentTicketsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CustomerTicket>>,
          List<CustomerTicket>,
          FutureOr<List<CustomerTicket>>
        >
    with
        $FutureModifier<List<CustomerTicket>>,
        $FutureProvider<List<CustomerTicket>> {
  /// Provider for recent tickets
  const RecentTicketsProvider._({
    required RecentTicketsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'recentTicketsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$recentTicketsHash();

  @override
  String toString() {
    return r'recentTicketsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<CustomerTicket>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CustomerTicket>> create(Ref ref) {
    final argument = this.argument as int;
    return recentTickets(ref, limit: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is RecentTicketsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$recentTicketsHash() => r'c328a7c4f5125864648f08f5f165a8dfd303d41c';

/// Provider for recent tickets

final class RecentTicketsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<CustomerTicket>>, int> {
  const RecentTicketsFamily._()
    : super(
        retry: null,
        name: r'recentTicketsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider for recent tickets

  RecentTicketsProvider call({int limit = 10}) =>
      RecentTicketsProvider._(argument: limit, from: this);

  @override
  String toString() => r'recentTicketsProvider';
}

/// Provider for tickets by status

@ProviderFor(ticketsByStatus)
const ticketsByStatusProvider = TicketsByStatusFamily._();

/// Provider for tickets by status

final class TicketsByStatusProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CustomerTicket>>,
          List<CustomerTicket>,
          FutureOr<List<CustomerTicket>>
        >
    with
        $FutureModifier<List<CustomerTicket>>,
        $FutureProvider<List<CustomerTicket>> {
  /// Provider for tickets by status
  const TicketsByStatusProvider._({
    required TicketsByStatusFamily super.from,
    required TicketStatus super.argument,
  }) : super(
         retry: null,
         name: r'ticketsByStatusProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$ticketsByStatusHash();

  @override
  String toString() {
    return r'ticketsByStatusProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<CustomerTicket>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CustomerTicket>> create(Ref ref) {
    final argument = this.argument as TicketStatus;
    return ticketsByStatus(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TicketsByStatusProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$ticketsByStatusHash() => r'1082220e5455b853c45db7909b8922ea5baca2e2';

/// Provider for tickets by status

final class TicketsByStatusFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<CustomerTicket>>,
          TicketStatus
        > {
  const TicketsByStatusFamily._()
    : super(
        retry: null,
        name: r'ticketsByStatusProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider for tickets by status

  TicketsByStatusProvider call(TicketStatus status) =>
      TicketsByStatusProvider._(argument: status, from: this);

  @override
  String toString() => r'ticketsByStatusProvider';
}

/// Provider for tickets by priority

@ProviderFor(ticketsByPriority)
const ticketsByPriorityProvider = TicketsByPriorityFamily._();

/// Provider for tickets by priority

final class TicketsByPriorityProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CustomerTicket>>,
          List<CustomerTicket>,
          FutureOr<List<CustomerTicket>>
        >
    with
        $FutureModifier<List<CustomerTicket>>,
        $FutureProvider<List<CustomerTicket>> {
  /// Provider for tickets by priority
  const TicketsByPriorityProvider._({
    required TicketsByPriorityFamily super.from,
    required TicketPriority super.argument,
  }) : super(
         retry: null,
         name: r'ticketsByPriorityProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$ticketsByPriorityHash();

  @override
  String toString() {
    return r'ticketsByPriorityProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<CustomerTicket>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CustomerTicket>> create(Ref ref) {
    final argument = this.argument as TicketPriority;
    return ticketsByPriority(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TicketsByPriorityProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$ticketsByPriorityHash() => r'd270b90f9b1fa839899d51302a930e0603ac808b';

/// Provider for tickets by priority

final class TicketsByPriorityFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<CustomerTicket>>,
          TicketPriority
        > {
  const TicketsByPriorityFamily._()
    : super(
        retry: null,
        name: r'ticketsByPriorityProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider for tickets by priority

  TicketsByPriorityProvider call(TicketPriority priority) =>
      TicketsByPriorityProvider._(argument: priority, from: this);

  @override
  String toString() => r'ticketsByPriorityProvider';
}

/// Provider for tickets by technician

@ProviderFor(ticketsByTechnician)
const ticketsByTechnicianProvider = TicketsByTechnicianFamily._();

/// Provider for tickets by technician

final class TicketsByTechnicianProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CustomerTicket>>,
          List<CustomerTicket>,
          FutureOr<List<CustomerTicket>>
        >
    with
        $FutureModifier<List<CustomerTicket>>,
        $FutureProvider<List<CustomerTicket>> {
  /// Provider for tickets by technician
  const TicketsByTechnicianProvider._({
    required TicketsByTechnicianFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'ticketsByTechnicianProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$ticketsByTechnicianHash();

  @override
  String toString() {
    return r'ticketsByTechnicianProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<CustomerTicket>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CustomerTicket>> create(Ref ref) {
    final argument = this.argument as String;
    return ticketsByTechnician(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TicketsByTechnicianProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$ticketsByTechnicianHash() =>
    r'bf59b6fba70343ec5dec564c731820c8662f173f';

/// Provider for tickets by technician

final class TicketsByTechnicianFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<CustomerTicket>>, String> {
  const TicketsByTechnicianFamily._()
    : super(
        retry: null,
        name: r'ticketsByTechnicianProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider for tickets by technician

  TicketsByTechnicianProvider call(String technicianId) =>
      TicketsByTechnicianProvider._(argument: technicianId, from: this);

  @override
  String toString() => r'ticketsByTechnicianProvider';
}

/// Provider for tickets by customer

@ProviderFor(ticketsByCustomer)
const ticketsByCustomerProvider = TicketsByCustomerFamily._();

/// Provider for tickets by customer

final class TicketsByCustomerProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CustomerTicket>>,
          List<CustomerTicket>,
          FutureOr<List<CustomerTicket>>
        >
    with
        $FutureModifier<List<CustomerTicket>>,
        $FutureProvider<List<CustomerTicket>> {
  /// Provider for tickets by customer
  const TicketsByCustomerProvider._({
    required TicketsByCustomerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'ticketsByCustomerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$ticketsByCustomerHash();

  @override
  String toString() {
    return r'ticketsByCustomerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<CustomerTicket>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CustomerTicket>> create(Ref ref) {
    final argument = this.argument as String;
    return ticketsByCustomer(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TicketsByCustomerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$ticketsByCustomerHash() => r'751610ea219b7892070f2387be096bc119eb89e3';

/// Provider for tickets by customer

final class TicketsByCustomerFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<CustomerTicket>>, String> {
  const TicketsByCustomerFamily._()
    : super(
        retry: null,
        name: r'ticketsByCustomerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider for tickets by customer

  TicketsByCustomerProvider call(String customerId) =>
      TicketsByCustomerProvider._(argument: customerId, from: this);

  @override
  String toString() => r'ticketsByCustomerProvider';
}

/// Provider for ticket search

@ProviderFor(ticketSearch)
const ticketSearchProvider = TicketSearchFamily._();

/// Provider for ticket search

final class TicketSearchProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CustomerTicket>>,
          List<CustomerTicket>,
          FutureOr<List<CustomerTicket>>
        >
    with
        $FutureModifier<List<CustomerTicket>>,
        $FutureProvider<List<CustomerTicket>> {
  /// Provider for ticket search
  const TicketSearchProvider._({
    required TicketSearchFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'ticketSearchProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$ticketSearchHash();

  @override
  String toString() {
    return r'ticketSearchProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<CustomerTicket>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CustomerTicket>> create(Ref ref) {
    final argument = this.argument as String;
    return ticketSearch(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TicketSearchProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$ticketSearchHash() => r'8ec74c3c8107c1a644544936b9c082d436345cc3';

/// Provider for ticket search

final class TicketSearchFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<CustomerTicket>>, String> {
  const TicketSearchFamily._()
    : super(
        retry: null,
        name: r'ticketSearchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider for ticket search

  TicketSearchProvider call(String searchQuery) =>
      TicketSearchProvider._(argument: searchQuery, from: this);

  @override
  String toString() => r'ticketSearchProvider';
}

/// Provider for paginated tickets

@ProviderFor(paginatedTickets)
const paginatedTicketsProvider = PaginatedTicketsFamily._();

/// Provider for paginated tickets

final class PaginatedTicketsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, dynamic>>,
          Map<String, dynamic>,
          FutureOr<Map<String, dynamic>>
        >
    with
        $FutureModifier<Map<String, dynamic>>,
        $FutureProvider<Map<String, dynamic>> {
  /// Provider for paginated tickets
  const PaginatedTicketsProvider._({
    required PaginatedTicketsFamily super.from,
    required ({
      int offset,
      int limit,
      TicketStatus? status,
      TicketPriority? priority,
      String? technicianId,
      String? customerId,
    })
    super.argument,
  }) : super(
         retry: null,
         name: r'paginatedTicketsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$paginatedTicketsHash();

  @override
  String toString() {
    return r'paginatedTicketsProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<Map<String, dynamic>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<String, dynamic>> create(Ref ref) {
    final argument =
        this.argument
            as ({
              int offset,
              int limit,
              TicketStatus? status,
              TicketPriority? priority,
              String? technicianId,
              String? customerId,
            });
    return paginatedTickets(
      ref,
      offset: argument.offset,
      limit: argument.limit,
      status: argument.status,
      priority: argument.priority,
      technicianId: argument.technicianId,
      customerId: argument.customerId,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PaginatedTicketsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$paginatedTicketsHash() => r'fbdcacad0da441761bfe40d461a380570a639bd1';

/// Provider for paginated tickets

final class PaginatedTicketsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Map<String, dynamic>>,
          ({
            int offset,
            int limit,
            TicketStatus? status,
            TicketPriority? priority,
            String? technicianId,
            String? customerId,
          })
        > {
  const PaginatedTicketsFamily._()
    : super(
        retry: null,
        name: r'paginatedTicketsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider for paginated tickets

  PaginatedTicketsProvider call({
    int offset = 0,
    int limit = 20,
    TicketStatus? status,
    TicketPriority? priority,
    String? technicianId,
    String? customerId,
  }) => PaginatedTicketsProvider._(
    argument: (
      offset: offset,
      limit: limit,
      status: status,
      priority: priority,
      technicianId: technicianId,
      customerId: customerId,
    ),
    from: this,
  );

  @override
  String toString() => r'paginatedTicketsProvider';
}

/// Provider for fetching media images as Uint8List

@ProviderFor(mediaImages)
const mediaImagesProvider = MediaImagesFamily._();

/// Provider for fetching media images as Uint8List

final class MediaImagesProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, Uint8List>>,
          Map<String, Uint8List>,
          FutureOr<Map<String, Uint8List>>
        >
    with
        $FutureModifier<Map<String, Uint8List>>,
        $FutureProvider<Map<String, Uint8List>> {
  /// Provider for fetching media images as Uint8List
  const MediaImagesProvider._({
    required MediaImagesFamily super.from,
    required List<String> super.argument,
  }) : super(
         retry: null,
         name: r'mediaImagesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mediaImagesHash();

  @override
  String toString() {
    return r'mediaImagesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Map<String, Uint8List>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<String, Uint8List>> create(Ref ref) {
    final argument = this.argument as List<String>;
    return mediaImages(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MediaImagesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mediaImagesHash() => r'b1d578ab3a4d61d65e8a3946cdd8014d0d739b05';

/// Provider for fetching media images as Uint8List

final class MediaImagesFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<Map<String, Uint8List>>,
          List<String>
        > {
  const MediaImagesFamily._()
    : super(
        retry: null,
        name: r'mediaImagesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider for fetching media images as Uint8List

  MediaImagesProvider call(List<String> mediaIds) =>
      MediaImagesProvider._(argument: mediaIds, from: this);

  @override
  String toString() => r'mediaImagesProvider';
}

/// Provider for fetching a single image as Uint8List

@ProviderFor(singleMediaImage)
const singleMediaImageProvider = SingleMediaImageFamily._();

/// Provider for fetching a single image as Uint8List

final class SingleMediaImageProvider
    extends
        $FunctionalProvider<
          AsyncValue<Uint8List?>,
          Uint8List?,
          FutureOr<Uint8List?>
        >
    with $FutureModifier<Uint8List?>, $FutureProvider<Uint8List?> {
  /// Provider for fetching a single image as Uint8List
  const SingleMediaImageProvider._({
    required SingleMediaImageFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'singleMediaImageProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$singleMediaImageHash();

  @override
  String toString() {
    return r'singleMediaImageProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Uint8List?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Uint8List?> create(Ref ref) {
    final argument = this.argument as String;
    return singleMediaImage(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SingleMediaImageProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$singleMediaImageHash() => r'6a55a43aaa0ec65ef3d1f16d1804b806348dd8fd';

/// Provider for fetching a single image as Uint8List

final class SingleMediaImageFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Uint8List?>, String> {
  const SingleMediaImageFamily._()
    : super(
        retry: null,
        name: r'singleMediaImageProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider for fetching a single image as Uint8List

  SingleMediaImageProvider call(String mediaId) =>
      SingleMediaImageProvider._(argument: mediaId, from: this);

  @override
  String toString() => r'singleMediaImageProvider';
}

/// Provider for getting media preview URL

@ProviderFor(mediaPreviewUrl)
const mediaPreviewUrlProvider = MediaPreviewUrlFamily._();

/// Provider for getting media preview URL

final class MediaPreviewUrlProvider
    extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  /// Provider for getting media preview URL
  const MediaPreviewUrlProvider._({
    required MediaPreviewUrlFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'mediaPreviewUrlProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mediaPreviewUrlHash();

  @override
  String toString() {
    return r'mediaPreviewUrlProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    final argument = this.argument as String;
    return mediaPreviewUrl(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is MediaPreviewUrlProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mediaPreviewUrlHash() => r'4e2df2ac4c0955f40ae878379b71ac1c0b8abb61';

/// Provider for getting media preview URL

final class MediaPreviewUrlFamily extends $Family
    with $FunctionalFamilyOverride<String, String> {
  const MediaPreviewUrlFamily._()
    : super(
        retry: null,
        name: r'mediaPreviewUrlProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider for getting media preview URL

  MediaPreviewUrlProvider call(String mediaId) =>
      MediaPreviewUrlProvider._(argument: mediaId, from: this);

  @override
  String toString() => r'mediaPreviewUrlProvider';
}

/// Provider for getting media view URL

@ProviderFor(mediaViewUrl)
const mediaViewUrlProvider = MediaViewUrlFamily._();

/// Provider for getting media view URL

final class MediaViewUrlProvider
    extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  /// Provider for getting media view URL
  const MediaViewUrlProvider._({
    required MediaViewUrlFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'mediaViewUrlProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$mediaViewUrlHash();

  @override
  String toString() {
    return r'mediaViewUrlProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    final argument = this.argument as String;
    return mediaViewUrl(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is MediaViewUrlProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$mediaViewUrlHash() => r'b99f54a096794dfb6c707d4f211a14b6d8ef57c0';

/// Provider for getting media view URL

final class MediaViewUrlFamily extends $Family
    with $FunctionalFamilyOverride<String, String> {
  const MediaViewUrlFamily._()
    : super(
        retry: null,
        name: r'mediaViewUrlProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider for getting media view URL

  MediaViewUrlProvider call(String mediaId) =>
      MediaViewUrlProvider._(argument: mediaId, from: this);

  @override
  String toString() => r'mediaViewUrlProvider';
}
