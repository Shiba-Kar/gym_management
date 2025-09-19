import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../config/utils.dart';
import '../../../providers/providers.dart';
import '../../auth/providers/providers.dart';
import '../../models/models.dart';
import '../customers.dart';
part 'customer_providers.g.dart';

@Riverpod(keepAlive: false)
class CustomerServiceP extends _$CustomerServiceP {
  late CustomerService _customerService;
  @override
  Future<List<CustomerTicket>> build() async {
    // Initialize customer service
    Utils.debLog("Customer service provider initialized");
    _customerService = CustomerService(
      ref.read(appwriteFunctionProvider),
      ref.read(appwriteStorageProvider),
      ref.read(appwriteDatabaseProvider),
    );
    final customerId = ref.read(authProvider).value?.$id;
    if (customerId != null) {
      _initRealTime(customerId);
    }
    return await _customerService.getCustomerTickets(customerId);
  }

  Future<CustomerTicket?> createTicket(TicketBody ticketBody) async {
    Utils.debLog("Creating ticket");
    try {
      final success = await _customerService.createTicket(ticketBody);
      if (success) {
        ref.invalidateSelf();
        // Return the created ticket by fetching it from the updated list
        final tickets = await _customerService.getCustomerTickets(
          ref.read(authProvider).value?.$id,
        );
        // Return the most recent ticket (assuming it's the one just created)
        return tickets.isNotEmpty ? tickets.first : null;
      }
      return null;
    } catch (e) {
      Utils.debLog("Create ticket error: $e");
      return null;
    }
  }

  Future<void> _initRealTime(String customerId) async {
    final rs = CustomerService.subscribeCustomerTickets(
      ref.read(appwriteRealtimeProvider),
      customerId,
    );

    final st = rs.stream.listen((event) async {
      Utils.debLog(
        "Customer ticket triggered ${event.timestamp}<-->${event.events}",
      );

      // Only process events for the current customer's tickets
      if (event.payload['customer_id'] == customerId) {
        final ticket = CustomerTicket.fromJson(event.payload);
        var temp = state.requireValue;
        List<CustomerTicket> tickets = List.from(temp);

        if (event.events.any((e) => e.contains('create'))) {
          // Add new ticket and sort
          tickets.add(ticket);
          tickets = _sortTicketsByPriority(tickets);
          state = AsyncData(tickets);
        } else if (event.events.any((e) => e.contains('update'))) {
          // Update existing ticket and sort
          final index = tickets.indexWhere((t) => t.id == ticket.id);
          if (index != -1) {
            tickets[index] = ticket;
            tickets = _sortTicketsByPriority(tickets);
            state = AsyncData(tickets);
          }
        } else if (event.events.any((e) => e.contains('delete'))) {
          // Remove deleted ticket
          tickets.removeWhere((t) => t.id == ticket.id);
          state = AsyncData(tickets);
        }
      }
    });

    ref.onDispose(() async {
      await st.cancel();
      Utils.debLog("--------- Customer tickets disposed --------");
    });
  }

  /// Sort tickets by priority (critical first) and then by creation date (newest first)
  List<CustomerTicket> _sortTicketsByPriority(List<CustomerTicket> tickets) {
    tickets.sort((a, b) {
      // First sort by priority
      final priorityOrder = {
        TicketPriority.critical: 0,
        TicketPriority.urgent: 1,
        TicketPriority.high: 2,
        TicketPriority.medium: 3,
        TicketPriority.low: 4,
      };

      final aPriorityOrder = priorityOrder[a.priority] ?? 5;
      final bPriorityOrder = priorityOrder[b.priority] ?? 5;

      if (aPriorityOrder != bPriorityOrder) {
        return aPriorityOrder.compareTo(bPriorityOrder);
      }

      // If same priority, sort by creation date (newest first)
      return b.createdAt.compareTo(a.createdAt);
    });

    return tickets;
  }
}
