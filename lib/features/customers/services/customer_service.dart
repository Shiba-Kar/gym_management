import 'dart:async';
import 'package:appwrite/appwrite.dart';
import 'package:gym_management/config/appwrite_config.dart';
import 'package:gym_management/config/utils.dart';
import '../../models/models.dart';
import '../models/ticket_body.dart';

class CustomerService {
  final Functions functions;
  final Storage storage;
  final TablesDB databases;

  CustomerService(this.functions, this.storage, this.databases);

  // Create a new service ticket
  Future<bool> createTicket(TicketBody ticketBody) async {
    try {
      final ticketNumber = _generateTicketNumber();
      List<String> uploadedMediaIds = [];

      // Upload images if any
      if (ticketBody.media.isNotEmpty) {
        try {
          final uploadResults = await Future.wait(
            ticketBody.media.map(
              (xFile) => storage.createFile(
                bucketId: AppwriteConfig.mediaBucketId,
                fileId: ID.unique(),
                file: InputFile.fromPath(path: xFile.path),
                permissions: [
                  Permission.delete(Role.user(ticketBody.customerId)),
                  Permission.read(Role.user(ticketBody.customerId)),
                  Permission.update(Role.user(ticketBody.customerId)),
                ],
              ),
            ),
          );
          uploadedMediaIds = uploadResults.map((result) => result.$id).toList();
        } on AppwriteException catch (e) {
          Utils.debLog('Error uploading media: $e');
          Utils.toast('Failed to upload images: ${e.message}');
          return false;
        }
      }

      // Create ticket data (excluding media field)
      final data = ticketBody
          .copyWith(ticketNumber: ticketNumber, status: TicketStatus.open)
          .toJson();

      // Add media IDs to the data map manually
      if (uploadedMediaIds.isNotEmpty) {
        data['media'] = uploadedMediaIds;
      }

      final result = await databases.createRow(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.serviceTicketsCollectionId,
        rowId: ID.unique(),
        data: data,
        // permissions: [
        //   Permission.read(Role.user(ticketBody.customerId)),
        //   Permission.delete(Role.user(ticketBody.customerId)),
        //   Permission.update(Role.user(ticketBody.customerId)),
        //   Permission.update(Role.label('ADMIN')),
        // ],
      );

      if (result.$id.isNotEmpty) {
        return true;
      }
      return false;
    } on AppwriteException catch (e) {
      Utils.debLog('Error creating ticket: $e');
      Utils.toast(e.message ?? 'Failed to create ticket');
      return false;
    }
  }

  // Get tickets for a specific customer
  Future<List<CustomerTicket>> getCustomerTickets(String? customerId) async {
    if (customerId == null) {
      return [];
    }

    try {
      final result = await databases.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.serviceTicketsCollectionId,
        queries: [Query.equal('customer_id', customerId)],
      );

      final tickets = result.rows
          .map((row) => CustomerTicket.fromJson(row.data))
          .toList();

      // Sort tickets by priority (critical first) and then by creation date (newest first)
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
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching tickets: $e');
      Utils.toast(e.message ?? 'Failed to fetch tickets');
      return [];
    }
  }

  // Get a specific ticket by ID
  Future<CustomerTicket?> getTicket(String ticketId) async {
    try {
      final result = await databases.getRow(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.serviceTicketsCollectionId,
        rowId: ticketId,
      );

      return CustomerTicket.fromJson(result.data);
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching ticket: $e');
      Utils.toast(e.message ?? 'Failed to fetch ticket');
      return null;
    }
  }

  // Update ticket status
  Future<bool> updateTicketStatus(String ticketId, TicketStatus status) async {
    try {
      await databases.updateRow(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.serviceTicketsCollectionId,
        rowId: ticketId,
        data: {
          'status': status.name,
          'updated_at': DateTime.now().toIso8601String(),
        },
      );
      return true;
    } on AppwriteException catch (e) {
      Utils.debLog('Error updating ticket status: $e');
      Utils.toast(e.message ?? 'Failed to update ticket status');
      return false;
    }
  }

  // Upload media for a ticket
  Future<bool> uploadTicketMedia(
    String ticketId,
    List<String> filePaths,
  ) async {
    try {
      final results = await Future.wait(
        filePaths.map(
          (filePath) => storage.createFile(
            bucketId: AppwriteConfig.mediaBucketId,
            fileId: ID.unique(),
            file: InputFile.fromPath(path: filePath),
          ),
        ),
      );
      final docs = await databases.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.serviceTicketsCollectionId,
        queries: [Query.equal('id', ticketId)],
      );
      if (docs.total != 1) return false;
      await databases.updateRow(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.serviceTicketsCollectionId,
        rowId: docs.rows.first.$id,
        data: {
          'media': [
            ...docs.rows.first.data['media'],
            ...results.map((result) => result.$id),
          ],
        },
      );
      return true;
    } on AppwriteException catch (e) {
      Utils.debLog('Error uploading media: $e');
      Utils.toast(e.message ?? 'Failed to upload media');
      return false;
    }
  }

  // Generate unique ticket number
  String _generateTicketNumber() {
    final now = DateTime.now();
    final timestamp = now.millisecondsSinceEpoch.toString().substring(8);
    return 'TKT-$timestamp';
  }

  // Real-time subscription for customer tickets
  static RealtimeSubscription subscribeCustomerTickets(
    Realtime realtime,
    String customerId,
  ) {
    return realtime.subscribe([
      'databases.${AppwriteConfig.databaseId}.collections.${AppwriteConfig.serviceTicketsCollectionId}.documents',
    ]);
  }
}
