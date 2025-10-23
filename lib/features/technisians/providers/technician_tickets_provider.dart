import 'dart:typed_data';
import 'package:appwrite/appwrite.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../config/appwrite_config.dart';
import '../../../config/utils.dart';
import '../../../providers/providers.dart';
import '../../models/models.dart';
import '../../auth/providers/auth_provider.dart';
import '../../auth/models/profile.dart';

part 'technician_tickets_provider.g.dart';

/// Technician tickets provider for managing tickets assigned to the current technician
///
/// This provider handles:
/// - Listing all tickets assigned to the current technician
/// - Real-time updates for assigned tickets
/// - Ticket status management
/// - Profile fetching for customers and technicians
@riverpod
class TechnicianTickets extends _$TechnicianTickets {
  @override
  Future<List<CustomerTicket>> build() async {
    final tickets = await _fetchTechnicianTickets();
    _initRealTime();
    return tickets;
  }

  /// Initialize real-time subscription for technician's assigned tickets
  Future<void> _initRealTime() async {
    try {
      final realtime = ref.read(appwriteRealtimeProvider);
      final currentUser = ref.read(authProvider).value;

      if (currentUser?.profile?.id == null) {
        Utils.debLog(
          "No current user or profile found for real-time subscription",
        );
        return;
      }

      // Subscribe to ticket changes for this technician
      final subscription = realtime.subscribe([
        'databases.${AppwriteConfig.databaseId}.collections.${AppwriteConfig.serviceTicketsCollectionId}.documents',
      ]);

      Utils.debLog(
        "Real-time subscription established for technician: ${currentUser?.profile?.id}",
      );

      final stream = subscription.stream.listen((event) async {
        Utils.debLog(
          "Technician tickets real-time event: ${event.timestamp} - ${event.events}",
        );
        Utils.debLog("Event payload: ${event.payload}");

        // Process the real-time event
        await _handleRealtimeEvent(event);
      });

      // Store the subscription for cleanup
      ref.onDispose(() async {
        await stream.cancel();
        await subscription.close();
        Utils.debLog(
          "--------- Technician tickets real-time disposed --------",
        );
      });
    } catch (e) {
      Utils.debLog("Error initializing technician tickets real-time: $e");
    }
  }

  /// Handle real-time events for technician's tickets
  Future<void> _handleRealtimeEvent(RealtimeMessage event) async {
    try {
      final currentUser = ref.read(authProvider).value;

      if (currentUser?.profile?.id == null) {
        Utils.debLog("No current user or profile found for real-time event");
        return;
      }

      final ticket = CustomerTicket.fromJson(event.payload);
      final currentTickets = state.requireValue;
      List<CustomerTicket> updatedTickets = List.from(currentTickets);

      Utils.debLog(
        "Processing real-time event for ticket: ${ticket.ticketNumber}, assigned to: ${ticket.assignedTechnicianId}, current user: ${currentUser?.profile?.id}",
      );

      if (event.events.any((e) => e.contains('create'))) {
        // Only add if ticket is assigned to this technician
        if (ticket.assignedTechnicianId == currentUser?.profile?.id) {
          final ticketWithProfiles = await _fetchProfilesForTicket(ticket);
          updatedTickets.add(ticketWithProfiles);
          updatedTickets = _sortTicketsByPriority(updatedTickets);
          state = AsyncData(updatedTickets);
          Utils.debLog(
            "New ticket assigned via real-time: ${ticket.ticketNumber}",
          );
        } else {
          Utils.debLog(
            "New ticket created but not assigned to current technician: ${ticket.ticketNumber}",
          );
        }
      } else if (event.events.any((e) => e.contains('update'))) {
        // Check if this ticket was previously assigned to this technician
        final existingTicketIndex = updatedTickets.indexWhere(
          (t) => t.id == ticket.id,
        );

        if (existingTicketIndex != -1) {
          // Ticket was previously assigned to this technician
          if (ticket.assignedTechnicianId == currentUser?.profile?.id) {
            // Still assigned to this technician - update it
            final ticketWithProfiles = await _fetchProfilesForTicket(ticket);
            updatedTickets[existingTicketIndex] = ticketWithProfiles;
            updatedTickets = _sortTicketsByPriority(updatedTickets);
            state = AsyncData(updatedTickets);
            Utils.debLog(
              "Ticket updated via real-time: ${ticket.ticketNumber}",
            );
          } else {
            // No longer assigned to this technician - remove it
            updatedTickets.removeAt(existingTicketIndex);
            state = AsyncData(updatedTickets);
            Utils.debLog(
              "Ticket unassigned via real-time: ${ticket.ticketNumber}",
            );
          }
        } else if (ticket.assignedTechnicianId == currentUser?.profile?.id) {
          // Ticket is now assigned to this technician but wasn't before
          // This handles admin assignments and reassignments
          final ticketWithProfiles = await _fetchProfilesForTicket(ticket);
          updatedTickets.add(ticketWithProfiles);
          updatedTickets = _sortTicketsByPriority(updatedTickets);
          state = AsyncData(updatedTickets);
          Utils.debLog(
            "Ticket newly assigned to current technician via real-time: ${ticket.ticketNumber}",
          );
        } else {
          Utils.debLog(
            "Ticket updated but not assigned to current technician: ${ticket.ticketNumber}",
          );
        }
      } else if (event.events.any((e) => e.contains('delete'))) {
        // Remove deleted ticket if it was assigned to this technician
        final existingTicketIndex = updatedTickets.indexWhere(
          (t) => t.id == ticket.id,
        );
        if (existingTicketIndex != -1) {
          updatedTickets.removeAt(existingTicketIndex);
          state = AsyncData(updatedTickets);
          Utils.debLog("Ticket deleted via real-time: ${ticket.ticketNumber}");
        }
      }
    } catch (e) {
      Utils.debLog("Error handling technician real-time event: $e");
    }
  }

  /// Fetch all tickets assigned to the current technician
  Future<List<CustomerTicket>> _fetchTechnicianTickets() async {
    try {
      final currentUser = ref.read(authProvider).value;

      if (currentUser?.profile?.id == null) {
        Utils.debLog("No current user or profile found");
        return [];
      }

      final result = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            queries: [
              Query.equal('assigned_technician_id', currentUser!.profile!.id),
              Query.orderDesc('\$createdAt'),
            ],
          );

      final tickets = result.rows
          .map((row) => CustomerTicket.fromJson(row.data))
          .toList();

      // Fetch profiles for all tickets
      final ticketsWithProfiles = await _fetchProfilesForTickets(tickets);

      // Sort tickets by priority and creation date
      return _sortTicketsByPriority(ticketsWithProfiles);
    } on AppwriteException catch (e) {
      Utils.debLog('Error fetching technician tickets: $e');
      Utils.toast('Failed to fetch tickets: ${e.message}');
      rethrow;
    }
  }

  /// Fetch profiles for a single ticket
  Future<CustomerTicket> _fetchProfilesForTicket(CustomerTicket ticket) async {
    try {
      // Fetch customer profile
      final customerProfileResult = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.profileCollectionId,
            queries: [Query.equal('user_id', ticket.customerId)],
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
      Utils.debLog('Error fetching profiles for ticket: $e');
      return ticket;
    }
  }

  /// Fetch profiles for multiple tickets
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

  /// Refresh technician tickets
  Future<void> refreshTickets() async {
    Utils.debLog("Manually refreshing technician tickets...");
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchTechnicianTickets());
    Utils.debLog("Technician tickets refreshed successfully");
  }

  /// Force refresh real-time subscription
  Future<void> refreshRealTime() async {
    Utils.debLog("Refreshing real-time subscription...");
    await _initRealTime();
    Utils.debLog("Real-time subscription refreshed");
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

  /// Get tickets filtered by status
  Future<List<CustomerTicket>> getTicketsByStatus(TicketStatus status) async {
    try {
      final currentUser = ref.read(authProvider).value;

      if (currentUser?.profile?.id == null) {
        return [];
      }

      final result = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            queries: [
              Query.equal('assigned_technician_id', currentUser!.profile!.id),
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
      final currentUser = ref.read(authProvider).value;

      if (currentUser?.profile?.id == null) {
        return [];
      }

      final result = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            queries: [
              Query.equal('assigned_technician_id', currentUser!.profile!.id),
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

  /// Search tickets by ticket number or issue description
  Future<List<CustomerTicket>> searchTickets(String searchQuery) async {
    if (searchQuery.trim().isEmpty) {
      return await _fetchTechnicianTickets();
    }

    try {
      final currentUser = ref.read(authProvider).value;

      if (currentUser?.profile?.id == null) {
        return [];
      }

      final result = await ref
          .read(appwriteDatabaseProvider)
          .listRows(
            databaseId: AppwriteConfig.databaseId,
            tableId: AppwriteConfig.serviceTicketsCollectionId,
            queries: [
              Query.equal('assigned_technician_id', currentUser!.profile!.id),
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
              Query.equal('assigned_technician_id', currentUser.profile!.id),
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

  /// Get ticket statistics for the technician
  Future<Map<String, int>> getTicketStatistics() async {
    try {
      final allTickets = await _fetchTechnicianTickets();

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

  /// Fetch images from Appwrite storage and convert to Uint8List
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
  String getMediaPreviewUrl(String mediaId) {
    final storage = ref.read(appwriteStorageProvider);

    return storage
        .getFilePreview(bucketId: AppwriteConfig.mediaBucketId, fileId: mediaId)
        .toString();
  }

  /// Get media view URL for download
  String getMediaViewUrl(String mediaId) {
    final storage = ref.read(appwriteStorageProvider);

    return storage
        .getFileView(bucketId: AppwriteConfig.mediaBucketId, fileId: mediaId)
        .toString();
  }
}
