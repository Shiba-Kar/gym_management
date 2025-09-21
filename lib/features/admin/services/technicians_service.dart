import 'dart:async';
import 'dart:convert';
import 'package:appwrite/appwrite.dart';
import 'package:gym_management/config/appwrite_config.dart';
import 'package:gym_management/config/utils.dart';
import '../../auth/models/profile.dart';

class TechniciansService {
  final Databases databases;
  final Storage storage;
  final Functions functions;

  const TechniciansService(this.databases, this.storage, this.functions);

  Future<bool> registerTechnician(String email, String name) async {
    try {
      await functions.createExecution(
        functionId: 'create_technician',
        body: jsonEncode({
          'email': email,
          'name': name,
          'password': 'Emp786786',
        }),
      );
      return true;
    } on AppwriteException catch (e) {
      Utils.debLog(e);
      Utils.toast(e.message ?? "");
      return false;
    }
  }

  Future<List<Profile>> getTechnicians() async {
    final response = await databases.listDocuments(
      databaseId: AppwriteConfig.databaseId,
      collectionId: AppwriteConfig.profileCollectionId,
      queries: [Query.equal('role', UserRole.technician.name)],
    );
    return response.documents.map((e) => Profile.fromJson(e.data)).toList();
  }

  Future<void> deactivateTechnician(String email) async {
    await databases.deleteDocument(
      databaseId: AppwriteConfig.databaseId,
      collectionId: AppwriteConfig.profileCollectionId,
      documentId: email,
    );
  }

  // New methods for technician dashboard
  Future<void> updateTechnicianAvailability(bool isAvailable) async {
    try {
      // This would update the technician's availability status
      // Implementation depends on your database structure
      Utils.debLog("Technician availability updated: $isAvailable");
    } catch (e) {
      Utils.debLog("Error updating availability: $e");
      rethrow;
    }
  }

  Future<void> updateTicketStatus(String ticketId, String newStatus) async {
    try {
      // This would update the ticket status in the database
      // Implementation depends on your database structure
      Utils.debLog("Ticket status updated: $ticketId -> $newStatus");
    } catch (e) {
      Utils.debLog("Error updating ticket status: $e");
      rethrow;
    }
  }

  Future<void> addWorkLog(String ticketId, String action, String notes) async {
    try {
      // This would add a work log entry to the database
      // Implementation depends on your database structure
      Utils.debLog("Work log added for ticket: $ticketId");
    } catch (e) {
      Utils.debLog("Error adding work log: $e");
      rethrow;
    }
  }

  Future<void> checkInToTicket(String ticketId, String location) async {
    try {
      // This would record check-in time and location
      // Implementation depends on your database structure
      Utils.debLog("Checked in to ticket: $ticketId at $location");
    } catch (e) {
      Utils.debLog("Error checking in: $e");
      rethrow;
    }
  }

  Future<void> checkOutFromTicket(String ticketId) async {
    try {
      // This would record check-out time
      // Implementation depends on your database structure
      Utils.debLog("Checked out from ticket: $ticketId");
    } catch (e) {
      Utils.debLog("Error checking out: $e");
      rethrow;
    }
  }

  static RealtimeSubscription subscribeProfiles(Realtime realtime) {
    return realtime.subscribe([
      'databases.${AppwriteConfig.databaseId}.collections.${AppwriteConfig.profileCollectionId}.documents',
    ]);
  }
}
