import 'dart:typed_data';
import 'package:appwrite/appwrite.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:gym_management/config/appwrite_config.dart';
import 'package:gym_management/config/utils.dart';
import 'package:image_picker/image_picker.dart';
import '../../../providers/appwrite_database_provider.dart';
import '../../../providers/appwrite_realtime_provider.dart';
import '../../../providers/appwrite_storage_provider.dart';
import '../../models/models.dart';
import '../../auth/providers/auth_provider.dart';
import '../../auth/models/profile.dart';
part 'admin_tickets_provider.g.dart';

/// Admin tickets provider for managing all service tickets
///
/// This provider handles:
/// - Listing all tickets with filtering and pagination
/// - Ticket status management and updates
/// - Ticket assignment to technicians
/// - Real-time ticket monitoring
/// - Search and filtering capabilities
@riverpod
class AdminTickets extends _$AdminTickets {
  @override
  Future<List<CustomerTicket>> build() async {
    final tickets = await _fetchAllTickets();
    _initRealTime();
    return tickets;
  }

  /// Initialize real-time subscription for all tickets
  Future<void> _initRealTime() async {
    try {
      final realtime = ref.read(appwriteRealtimeProvider);

      // Subscribe to all ticket changes
      final subscription = realtime.subscribe([
        'databases.${AppwriteConfig.databaseId}.collections.${AppwriteConfig.serviceTicketsCollectionId}.documents',
      ]);

      final stream = subscription.stream.listen((event) async {
        Utils.debLog(
          "Admin tickets real-time event: ${event.timestamp} - ${event.events}",
        );

        // Process the real-time event
        await _handleRealtimeEvent(event);
      });

      // Store the subscription for cleanup
      ref.onDispose(() async {
        await stream.cancel();
        await subscription.close();
        Utils.debLog("--------- Admin tickets real-time disposed --------");
      });
    } catch (e) {
      Utils.debLog("Error initializing admin tickets real-time: $e");
    }
  }

  /// Handle real-time events for tickets
  Future<void> _handleRealtimeEvent(RealtimeMessage event) async {
    try {
      final ticket = CustomerTicket.fromJson(event.payload);
      final currentTickets = state.requireValue;
      List<CustomerTicket> updatedTickets = List.from(currentTickets);

      if (event.events.any((e) => e.contains('create'))) {
        // Add new ticket with profile and sort
        final ticketWithProfile = await _fetchProfileForTicket(ticket);
        updatedTickets.add(ticketWithProfile);
        updatedTickets = _sortTicketsByPriority(updatedTickets);
        state = AsyncData(updatedTickets);
        Utils.debLog("New ticket added via real-time: ${ticket.ticketNumber}");
      } else if (event.events.any((e) => e.contains('update'))) {
        // Update existing ticket with profile and sort
        final index = updatedTickets.indexWhere((t) => t.id == ticket.id);
        if (index != -1) {
          final ticketWithProfile = await _fetchProfileForTicket(ticket);
          updatedTickets[index] = ticketWithProfile;
          updatedTickets = _sortTicketsByPriority(updatedTickets);
          state = AsyncData(updatedTickets);
          Utils.debLog("Ticket updated via real-time: ${ticket.ticketNumber}");
        }
      } else if (event.events.any((e) => e.contains('delete'))) {
        // Remove deleted ticket
        updatedTickets.removeWhere((t) => t.id == ticket.id);
        state = AsyncData(updatedTickets);
        Utils.debLog("Ticket deleted via real-time: ${ticket.ticketNumber}");
      }
    } catch (e) {
      Utils.debLog("Error handling real-time event: $e");
    }
  }

  /// Fetch profile for a single ticket
  Future<CustomerTicket> _fetchProfileForTicket(CustomerTicket ticket) async {
    try {
      // Fetch customer profile
      final customerProfileResult = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.profileCollectionId,
            queries: [Query.equal('user_id', ticket.assignedTechnicianId)],
          );

      Profile? customerProfile;
      if (customerProfileResult.rows.isNotEmpty) {
        customerProfile = Profile.fromJson(
          customerProfileResult.rows.first.data,
        );
      }

      // Fetch technician profile if assigned
      Profile? technicianProfile;
      if (ticket.assignedTechnicianId != null) {
        final technicianProfileResult = await ref
            .read(appwriteDatabaseProvider)
            .listRows(
              databaseId: AppwriteConfig.databaseId,
              tableId: AppwriteConfig.profileCollectionId,
              queries: [Query.equal('user_id', ticket.assignedTechnicianId!)],
            );

        if (technicianProfileResult.rows.isNotEmpty) {
          technicianProfile = Profile.fromJson(
            technicianProfileResult.rows.first.data,
          );
        }
      }

      return ticket.copyWith(
        profile: customerProfile,
        technicianProfile: technicianProfile,
      );
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching profile for ticket: $e');
      return ticket;
    }
  }

  /// Fetch all tickets from the database
  ///
  /// Returns a list of all service tickets sorted by priority and creation date
  Future<List<CustomerTicket>> _fetchAllTickets() async {
    try {
      final result = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            queries: [
              Query.orderDesc(
                '\$createdAt',
              ), // Sort by creation date (newest first)
            ],
          );

      final tickets = result.rows
          .map((doc) => CustomerTicket.fromJson(doc.data))
          .toList();

      // Fetch profiles for all tickets
      final ticketsWithProfiles = await _fetchProfilesForTickets(tickets);

      // Sort tickets by priority (critical first) and then by creation date (newest first)
      return _sortTicketsByPriority(ticketsWithProfiles);
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching all tickets: $e');
      Utils.toast('Failed to fetch tickets: ${e.message}');
      rethrow;
    }
  }

  /// Fetch profiles for tickets
  Future<List<CustomerTicket>> _fetchProfilesForTickets(
    List<CustomerTicket> tickets,
  ) async {
    try {
      final profilesResult = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.profileCollectionId,
          );

      final profiles = profilesResult.rows
          .map((row) => Profile.fromJson(row.data))
          .toList();

      // Create a map of user ID to profile for quick lookup
      final profileMap = <String, Profile>{};
      for (final profile in profiles) {
        profileMap[profile.id] = profile;
      }

      // Update tickets with their corresponding profiles
      return tickets.map((ticket) {
        final customerProfile = profileMap[ticket.customerId];
        final technicianProfile = ticket.assignedTechnicianId != null
            ? profileMap[ticket.assignedTechnicianId!]
            : null;

        return ticket.copyWith(
          profile: customerProfile,
          technicianProfile: technicianProfile,
        );
      }).toList();
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching profiles for tickets: $e');
      // Return tickets without profiles if profile fetch fails
      return tickets;
    }
  }

  /// Sort tickets by priority and creation date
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

  /// Refresh all tickets data
  Future<void> refreshTickets() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchAllTickets());
  }

  /// Get tickets filtered by status
  Future<List<CustomerTicket>> getTicketsByStatus(TicketStatus status) async {
    try {
      final result = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            queries: [
              Query.equal('status', status.name),
              Query.orderDesc('\$createdAt'),
            ],
          );

      final tickets = result.rows
          .map((row) => CustomerTicket.fromJson(row.data))
          .toList();

      // Fetch profiles for tickets
      final ticketsWithProfiles = await _fetchProfilesForTickets(tickets);

      return _sortTicketsByPriority(ticketsWithProfiles);
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching tickets by status: $e');
      Utils.toast('Failed to fetch tickets: ${e.message}');
      return [];
    }
  }

  /// Get tickets filtered by priority
  Future<List<CustomerTicket>> getTicketsByPriority(
    TicketPriority priority,
  ) async {
    try {
      final result = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            queries: [
              Query.equal('priority', priority.name),
              Query.orderDesc('\$createdAt'),
            ],
          );

      final tickets = result.rows
          .map((row) => CustomerTicket.fromJson(row.data))
          .toList();

      // Fetch profiles for tickets
      final ticketsWithProfiles = await _fetchProfilesForTickets(tickets);

      return _sortTicketsByPriority(ticketsWithProfiles);
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching tickets by priority: $e');
      Utils.toast('Failed to fetch tickets: ${e.message}');
      return [];
    }
  }

  /// Get tickets assigned to a specific technician
  Future<List<CustomerTicket>> getTicketsByTechnician(
    String technicianId,
  ) async {
    try {
      final result = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            queries: [
              Query.equal('assigned_technician_id', technicianId),
              Query.orderDesc('\$createdAt'),
            ],
          );

      final tickets = result.rows
          .map((row) => CustomerTicket.fromJson(row.data))
          .toList();

      // Fetch profiles for tickets
      final ticketsWithProfiles = await _fetchProfilesForTickets(tickets);

      return _sortTicketsByPriority(ticketsWithProfiles);
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching tickets by technician: $e');
      Utils.toast('Failed to fetch tickets: ${e.message}');
      return [];
    }
  }

  /// Get tickets for a specific customer
  Future<List<CustomerTicket>> getTicketsByCustomer(String customerId) async {
    try {
      final result = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            queries: [
              Query.equal('customer_id', customerId),
              Query.orderDesc('\$createdAt'),
            ],
          );

      final tickets = result.rows
          .map((row) => CustomerTicket.fromJson(row.data))
          .toList();

      // Fetch profiles for tickets
      final ticketsWithProfiles = await _fetchProfilesForTickets(tickets);

      return _sortTicketsByPriority(ticketsWithProfiles);
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching tickets by customer: $e');
      Utils.toast('Failed to fetch tickets: ${e.message}');
      return [];
    }
  }

  /// Search tickets by ticket number or issue description
  Future<List<CustomerTicket>> searchTickets(String searchQuery) async {
    if (searchQuery.trim().isEmpty) {
      return await _fetchAllTickets();
    }

    try {
      final result = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            queries: [
              Query.search('ticket_number', searchQuery),
              Query.orderDesc('\$createdAt'),
            ],
          );

      final tickets = result.rows
          .map((row) => CustomerTicket.fromJson(row.data))
          .toList();

      // Also search in issue description
      final descriptionResult = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            queries: [
              Query.search('issue_description', searchQuery),
              Query.orderDesc('\$createdAt'),
            ],
          );

      final descriptionTickets = descriptionResult.rows
          .map((row) => CustomerTicket.fromJson(row.data))
          .toList();

      // Combine and remove duplicates
      final allTickets = [...tickets, ...descriptionTickets];
      final uniqueTickets = <String, CustomerTicket>{};

      for (final ticket in allTickets) {
        uniqueTickets[ticket.id] = ticket;
      }

      // Fetch profiles for tickets
      final ticketsWithProfiles = await _fetchProfilesForTickets(
        uniqueTickets.values.toList(),
      );

      return _sortTicketsByPriority(ticketsWithProfiles);
    } on AppwriteException catch (e) {
      Utils.debLog('Error searching tickets: $e');
      Utils.toast('Failed to search tickets: ${e.message}');
      return [];
    }
  }

  /// Update ticket status
  Future<bool> updateTicketStatus(
    String ticketId,
    TicketStatus newStatus,
  ) async {
    try {
      await ref
          .read(appwriteDatabaseProvider)
          .updateRow(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            rowId: ticketId,
            data: {
              'status': newStatus.name,
              '\$updatedAt': DateTime.now().toIso8601String(),
            },
          );

      // Refresh the tickets list
      await refreshTickets();

      Utils.toast('Ticket status updated successfully');
      return true;
    } on AppwriteException catch (e) {
      Utils.debLog('Error updating ticket status: $e');
      Utils.toast('Failed to update ticket status: ${e.message}');
      return false;
    }
  }

  /// Assign ticket to technician
  Future<bool> assignTicketToTechnician(
    CustomerTicket ticket,
    String adminId,
  ) async {
    try {
      await ref
          .read(appwriteDatabaseProvider)
          .updateRow(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            rowId: ticket.id,
            data: {
              'assigned_technician_id': ticket.assignedTechnicianId,
              'assigned_by_admin_id': adminId,
              'status': TicketStatus.assigned.name,
            },
            // permissions: [
            //   // Customer permissions
            //   Permission.read(Role.user(ticket.customerId)),
            //   Permission.write(Role.user(ticket.customerId)),
            //   Permission.delete(Role.user(ticket.customerId)),
            //   Permission.update(Role.user(ticket.customerId)),
            //   // Technician permissions
            //   Permission.read(Role.user(ticket.assignedTechnicianId!)),
            //   Permission.write(Role.user(ticket.assignedTechnicianId!)),
            //   // Admin permissions - ensure admin can still access the document
            //   Permission.read(Role.user(adminId)),
            //   Permission.write(Role.user(adminId)),
            //   Permission.delete(Role.user(adminId)),
            //   Permission.update(Role.user(adminId)),
            //   // Also allow any admin with ADMIN label
            //   Permission.read(Role.label('ADMIN')),
            //   Permission.write(Role.label('ADMIN')),
            //   Permission.delete(Role.label('ADMIN')),
            //   Permission.update(Role.label('ADMIN')),
            // ],
          );

      // Refresh the tickets list
      await refreshTickets();

      Utils.toast('Ticket assigned successfully');
      return true;
    } on AppwriteException catch (e) {
      Utils.debLog('Error assigning ticket: $e');
      Utils.toast('Failed to assign ticket: ${e.message}');
      return false;
    }
  }

  /// Unassign ticket from technician
  Future<bool> unassignTicket(String ticketId) async {
    try {
      await ref
          .read(appwriteDatabaseProvider)
          .updateRow(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            rowId: ticketId,
            data: {
              'assigned_technician_id': null,
              'assigned_by_admin_id': null,
              'status': TicketStatus.open.name,
              '\$updatedAt': DateTime.now().toIso8601String(),
            },
          );

      // Refresh the tickets list
      await refreshTickets();

      Utils.toast('Ticket unassigned successfully');
      return true;
    } on AppwriteException catch (e) {
      Utils.debLog('Error unassigning ticket: $e');
      Utils.toast('Failed to unassign ticket: ${e.message}');
      return false;
    }
  }

  /// Update ticket priority
  Future<bool> updateTicketPriority(
    String ticketId,
    TicketPriority newPriority,
  ) async {
    try {
      await ref
          .read(appwriteDatabaseProvider)
          .updateRow(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            rowId: ticketId,
            data: {
              'priority': newPriority.name,
              '\$updatedAt': DateTime.now().toIso8601String(),
            },
          );

      // Refresh the tickets list
      await refreshTickets();

      Utils.toast('Ticket priority updated successfully');
      return true;
    } on AppwriteException catch (e) {
      Utils.debLog('Error updating ticket priority: $e');
      Utils.toast('Failed to update ticket priority: ${e.message}');
      return false;
    }
  }

  /// Update ticket scheduled date
  Future<bool> updateTicketScheduledDate(
    String ticketId,
    DateTime? scheduledDate,
  ) async {
    try {
      await ref
          .read(appwriteDatabaseProvider)
          .updateRow(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            rowId: ticketId,
            data: {
              'scheduled_date': scheduledDate?.toIso8601String(),
              '\$updatedAt': DateTime.now().toIso8601String(),
            },
          );

      // Refresh the tickets list
      await refreshTickets();

      Utils.toast('Ticket scheduled date updated successfully');
      return true;
    } on AppwriteException catch (e) {
      Utils.debLog('Error updating scheduled date: $e');
      Utils.toast('Failed to update scheduled date: ${e.message}');
      return false;
    }
  }

  /// Update ticket details
  Future<bool> updateTicketDetails(
    String ticketId, {
    TicketPriority? priority,
    String? issueDescription,
    String? location,
    DateTime? scheduledDate,
    String? assignedTechnicianId,
    List<XFile>? media,
  }) async {
    try {
      final updateData = <String, dynamic>{
        '\$updatedAt': DateTime.now().toIso8601String(),
      };

      if (priority != null) {
        updateData['priority'] = priority.name;
      }
      if (issueDescription != null) {
        updateData['issue_description'] = issueDescription;
      }
      if (location != null) {
        updateData['location'] = location;
      }
      if (scheduledDate != null) {
        updateData['scheduled_date'] = scheduledDate.toIso8601String();
      }
      if (assignedTechnicianId != null) {
        updateData['assigned_technician_id'] = assignedTechnicianId;
        updateData['assigned_by_admin_id'] =
            ref.read(authProvider).value?.$id ?? '';
        updateData['status'] = TicketStatus.assigned.name;
      }

      await ref
          .read(appwriteDatabaseProvider)
          .updateRow(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            rowId: ticketId,
            data: updateData,
          );

      // Refresh the tickets list
      await refreshTickets();

      Utils.toast('Ticket updated successfully');
      return true;
    } on AppwriteException catch (e) {
      Utils.debLog('Error updating ticket details: $e');
      Utils.toast('Failed to update ticket: ${e.message}');
      return false;
    }
  }

  /// Delete a ticket
  Future<bool> deleteTicket(String ticketId) async {
    try {
      await ref
          .read(appwriteDatabaseProvider)
          .deleteRow(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            rowId: ticketId,
          );

      // Refresh the tickets list
      await refreshTickets();

      Utils.toast('Ticket deleted successfully');
      return true;
    } on AppwriteException catch (e) {
      Utils.debLog('Error deleting ticket: $e');
      Utils.toast('Failed to delete ticket: ${e.message}');
      return false;
    }
  }

  /// Get ticket statistics
  Future<Map<String, int>> getTicketStatistics() async {
    try {
      final allTickets = await _fetchAllTickets();

      final stats = <String, int>{
        'total': allTickets.length,
        'open': allTickets.where((t) => t.status == TicketStatus.open).length,
        'assigned': allTickets
            .where((t) => t.status == TicketStatus.assigned)
            .length,
        'in_progress': allTickets
            .where((t) => t.status == TicketStatus.in_progress)
            .length,
        'completed': allTickets
            .where((t) => t.status == TicketStatus.completed)
            .length,
        'cancelled': allTickets
            .where((t) => t.status == TicketStatus.cancelled)
            .length,
        'on_hold': allTickets
            .where((t) => t.status == TicketStatus.on_hold)
            .length,
        'critical': allTickets
            .where((t) => t.priority == TicketPriority.critical)
            .length,
        'urgent': allTickets
            .where((t) => t.priority == TicketPriority.urgent)
            .length,
        'high': allTickets
            .where((t) => t.priority == TicketPriority.high)
            .length,
        'medium': allTickets
            .where((t) => t.priority == TicketPriority.medium)
            .length,
        'low': allTickets.where((t) => t.priority == TicketPriority.low).length,
      };

      return stats;
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching ticket statistics: $e');
      Utils.toast('Failed to fetch ticket statistics: ${e.message}');
      return {};
    }
  }

  /// Get recent tickets (last 10)
  Future<List<CustomerTicket>> getRecentTickets({int limit = 10}) async {
    try {
      final result = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            queries: [Query.orderDesc('\$createdAt'), Query.limit(limit)],
          );

      final tickets = result.rows
          .map((doc) => CustomerTicket.fromJson(doc.data))
          .toList();

      // Fetch profiles for tickets
      final ticketsWithProfiles = await _fetchProfilesForTickets(tickets);

      return _sortTicketsByPriority(ticketsWithProfiles);
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching recent tickets: $e');
      Utils.toast('Failed to fetch recent tickets: ${e.message}');
      return [];
    }
  }

  /// Get tickets with pagination
  Future<Map<String, dynamic>> getTicketsWithPagination({
    int offset = 0,
    int limit = 20,
    TicketStatus? status,
    TicketPriority? priority,
    String? technicianId,
    String? customerId,
  }) async {
    try {
      final queries = <String>[
        Query.orderDesc('\$createdAt'),
        Query.offset(offset),
        Query.limit(limit),
      ];

      if (status != null) {
        queries.add(Query.equal('status', status.name));
      }

      if (priority != null) {
        queries.add(Query.equal('priority', priority.name));
      }

      if (technicianId != null) {
        queries.add(Query.equal('assigned_technician_id', technicianId));
      }

      if (customerId != null) {
        queries.add(Query.equal('customer_id', customerId));
      }

      final result = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            queries: queries,
          );

      final tickets = result.rows
          .map((row) => CustomerTicket.fromJson(row.data))
          .toList();

      // Fetch profiles for tickets
      final ticketsWithProfiles = await _fetchProfilesForTickets(tickets);

      return {
        'tickets': _sortTicketsByPriority(ticketsWithProfiles),
        'total': result.total,
        'offset': offset,
        'limit': limit,
        'hasMore': (offset + limit) < result.total,
      };
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching tickets with pagination: $e');
      Utils.toast('Failed to fetch tickets: ${e.message}');
      return {
        'tickets': <CustomerTicket>[],
        'total': 0,
        'offset': offset,
        'limit': limit,
        'hasMore': false,
      };
    }
  }

  /// Fetch images from Appwrite storage and convert to Uint8List
  ///
  /// Takes a list of media IDs and returns a map of fileId to Uint8List
  Future<Map<String, Uint8List>> fetchMediaImages(List<String> mediaIds) async {
    final Map<String, Uint8List> mediaData = {};

    if (mediaIds.isEmpty) {
      return mediaData;
    }

    try {
      final storage = ref.read(appwriteStorageProvider);

      // Fetch all media files in parallel
      final futures = mediaIds.map((mediaId) async {
        try {
          final bytes = await storage.getFileDownload(
            bucketId: AppwriteConfig.mediaBucketId,
            fileId: mediaId,
          );

          mediaData[mediaId] = bytes;

          Utils.debLog(
            'Successfully fetched media: $mediaId (${bytes.length} bytes)',
          );
        } catch (e) {
          Utils.debLog('Error fetching media $mediaId: $e');
          // Continue with other files even if one fails
        }
      });

      await Future.wait(futures);

      Utils.debLog(
        'Fetched ${mediaData.length} out of ${mediaIds.length} media files',
      );
      return mediaData;
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching media from storage: $e');
      Utils.toast('Failed to fetch media files: ${e.message}');
      return mediaData;
    } catch (e) {
      Utils.debLog('Unexpected error fetching media: $e');
      Utils.toast('Failed to fetch media files: $e');
      return mediaData;
    }
  }

  /// Fetch a single image from Appwrite storage
  ///
  /// Returns Uint8List of the image data or null if failed
  Future<Uint8List?> fetchSingleImage(String mediaId) async {
    try {
      final storage = ref.read(appwriteStorageProvider);

      final bytes = await storage.getFileDownload(
        bucketId: AppwriteConfig.mediaBucketId,
        fileId: mediaId,
      );

      Utils.debLog(
        'Successfully fetched single media: $mediaId (${bytes.length} bytes)',
      );
      return bytes;
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching single media $mediaId: $e');
      Utils.toast('Failed to fetch media file: ${e.message}');
      return null;
    } catch (e) {
      Utils.debLog('Unexpected error fetching single media: $e');
      Utils.toast('Failed to fetch media file: $e');
      return null;
    }
  }

  /// Get media preview URL for display
  ///
  /// Returns a URL that can be used to display the image
  String getMediaPreviewUrl(String mediaId) {
    final storage = ref.read(appwriteStorageProvider);

    return storage
        .getFilePreview(bucketId: AppwriteConfig.mediaBucketId, fileId: mediaId)
        .toString();
  }

  /// Get media view URL for download
  ///
  /// Returns a URL that can be used to download the file
  String getMediaViewUrl(String mediaId) {
    final storage = ref.read(appwriteStorageProvider);

    return storage
        .getFileView(bucketId: AppwriteConfig.mediaBucketId, fileId: mediaId)
        .toString();
  }
}

/// Provider for ticket statistics
@riverpod
Future<Map<String, int>> ticketStatistics(Ref ref) async {
  final adminTicketsNotifier = ref.read(adminTicketsProvider.notifier);
  return await adminTicketsNotifier.getTicketStatistics();
}

/// Provider for recent tickets
@riverpod
Future<List<CustomerTicket>> recentTickets(Ref ref, {int limit = 10}) async {
  final adminTicketsNotifier = ref.read(adminTicketsProvider.notifier);
  return await adminTicketsNotifier.getRecentTickets(limit: limit);
}

/// Provider for tickets by status
@riverpod
Future<List<CustomerTicket>> ticketsByStatus(
  Ref ref,
  TicketStatus status,
) async {
  final adminTicketsNotifier = ref.read(adminTicketsProvider.notifier);
  return await adminTicketsNotifier.getTicketsByStatus(status);
}

/// Provider for tickets by priority
@riverpod
Future<List<CustomerTicket>> ticketsByPriority(
  Ref ref,
  TicketPriority priority,
) async {
  final adminTicketsNotifier = ref.read(adminTicketsProvider.notifier);
  return await adminTicketsNotifier.getTicketsByPriority(priority);
}

/// Provider for tickets by technician
@riverpod
Future<List<CustomerTicket>> ticketsByTechnician(
  Ref ref,
  String technicianId,
) async {
  final adminTicketsNotifier = ref.read(adminTicketsProvider.notifier);
  return await adminTicketsNotifier.getTicketsByTechnician(technicianId);
}

/// Provider for tickets by customer
@riverpod
Future<List<CustomerTicket>> ticketsByCustomer(
  Ref ref,
  String customerId,
) async {
  final adminTicketsNotifier = ref.read(adminTicketsProvider.notifier);
  return await adminTicketsNotifier.getTicketsByCustomer(customerId);
}

/// Provider for ticket search
@riverpod
Future<List<CustomerTicket>> ticketSearch(Ref ref, String searchQuery) async {
  final adminTicketsNotifier = ref.read(adminTicketsProvider.notifier);
  return await adminTicketsNotifier.searchTickets(searchQuery);
}

/// Provider for paginated tickets
@riverpod
Future<Map<String, dynamic>> paginatedTickets(
  Ref ref, {
  int offset = 0,
  int limit = 20,
  TicketStatus? status,
  TicketPriority? priority,
  String? technicianId,
  String? customerId,
}) async {
  final adminTicketsNotifier = ref.read(adminTicketsProvider.notifier);
  return await adminTicketsNotifier.getTicketsWithPagination(
    offset: offset,
    limit: limit,
    status: status,
    priority: priority,
    technicianId: technicianId,
    customerId: customerId,
  );
}

/// Provider for fetching media images as Uint8List
@riverpod
Future<Map<String, Uint8List>> mediaImages(
  Ref ref,
  List<String> mediaIds,
) async {
  final adminTicketsNotifier = ref.read(adminTicketsProvider.notifier);
  return await adminTicketsNotifier.fetchMediaImages(mediaIds);
}

/// Provider for fetching a single image as Uint8List
@riverpod
Future<Uint8List?> singleMediaImage(Ref ref, String mediaId) async {
  final adminTicketsNotifier = ref.read(adminTicketsProvider.notifier);
  return await adminTicketsNotifier.fetchSingleImage(mediaId);
}

/// Provider for getting media preview URL
@riverpod
String mediaPreviewUrl(Ref ref, String mediaId) {
  final adminTicketsNotifier = ref.read(adminTicketsProvider.notifier);
  return adminTicketsNotifier.getMediaPreviewUrl(mediaId);
}

/// Provider for getting media view URL
@riverpod
String mediaViewUrl(Ref ref, String mediaId) {
  final adminTicketsNotifier = ref.read(adminTicketsProvider.notifier);
  return adminTicketsNotifier.getMediaViewUrl(mediaId);
}
