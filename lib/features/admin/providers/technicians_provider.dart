import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../config/utils.dart';
import '../../../providers/providers.dart';
import '../../auth/models/profile.dart';
import '../services/technicians_service.dart';
part 'technicians_provider.g.dart';

@Riverpod(keepAlive: false)
class Technicians extends _$Technicians {
  late TechniciansService _tecSerive;
  @override
  Future<List<Profile>> build() async {
    // Initialize auth state
    Utils.debLog("Auth provider initialized");
    _tecSerive = TechniciansService(
      ref.read(appwriteDatabaseProvider),
      ref.read(appwriteStorageProvider),
      ref.read(appwriteFunctionProvider),
    );
    _initRealTime();
    return await _tecSerive.getTechnicians();
  }

  Future registerTechnician(String email, String name) async {
    Utils.debLog("Registering technician");

    try {
      await _tecSerive.registerTechnician(email, name);
      // Real-time will handle the update, but we can also refresh manually
      await refreshTechnicians();
    } catch (e) {
      Utils.debLog("Register technician error: $e");
      rethrow;
    }
  }

  Future<void> deactivateTechnician(String email) async {
    Utils.debLog("Deactivating technician");

    try {
      await _tecSerive.deactivateTechnician(email);
      // Real-time will handle the update, but we can also refresh manually
      await refreshTechnicians();
    } catch (e) {
      Utils.debLog("Deactivate technician error: $e");
      rethrow;
    }
  }

  /// Refresh technicians list manually
  Future<void> refreshTechnicians() async {
    Utils.debLog("Manually refreshing technicians list...");
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _tecSerive.getTechnicians());
    Utils.debLog("Technicians list refreshed successfully");
  }

  /// Force refresh real-time subscription
  Future<void> refreshRealTime() async {
    Utils.debLog("Refreshing technicians real-time subscription...");
    await _initRealTime();
    Utils.debLog("Technicians real-time subscription refreshed");
  }

  Future<void> _initRealTime() async {
    try {
      final rs = TechniciansService.subscribeProfiles(
        ref.read(appwriteRealtimeProvider),
      );

      Utils.debLog("Real-time subscription established for technicians");

      final st = rs.stream.listen((event) async {
        Utils.debLog(
          "Technicians real-time event: ${event.timestamp} - ${event.events}",
        );
        Utils.debLog("Event payload: ${event.payload}");

        await _handleRealtimeEvent(event);
      });

      ref.onDispose(() async {
        await st.cancel();
        Utils.debLog("--------- Technicians real-time disposed --------");
      });
    } catch (e) {
      Utils.debLog("Error initializing technicians real-time: $e");
    }
  }

  /// Handle real-time events for technicians
  Future<void> _handleRealtimeEvent(dynamic event) async {
    try {
      final profile = Profile.fromJson(event.payload);
      final currentTechnicians = state.requireValue;
      List<Profile> updatedTechnicians = List.from(currentTechnicians);

      Utils.debLog(
        "Processing real-time event for technician: ${profile.name} (${profile.email})",
      );

      if (event.events.any((e) => e.contains('create'))) {
        // Add new technician if it's a technician role
        if (profile.role == UserRole.technician) {
          updatedTechnicians.add(profile);
          updatedTechnicians = _sortTechniciansByName(updatedTechnicians);
          state = AsyncData(updatedTechnicians);
          Utils.debLog("New technician added via real-time: ${profile.name}");
        } else {
          Utils.debLog("Profile created but not a technician: ${profile.name}");
        }
      } else if (event.events.any((e) => e.contains('update'))) {
        // Update existing technician
        final existingIndex = updatedTechnicians.indexWhere(
          (t) => t.id == profile.id,
        );

        if (existingIndex != -1) {
          // Technician exists in the list
          if (profile.role == UserRole.technician) {
            // Still a technician - update it
            updatedTechnicians[existingIndex] = profile;
            updatedTechnicians = _sortTechniciansByName(updatedTechnicians);
            state = AsyncData(updatedTechnicians);
            Utils.debLog("Technician updated via real-time: ${profile.name}");
          } else {
            // No longer a technician - remove it
            updatedTechnicians.removeAt(existingIndex);
            state = AsyncData(updatedTechnicians);
            Utils.debLog(
              "Technician role changed, removed from list: ${profile.name}",
            );
          }
        } else if (profile.role == UserRole.technician) {
          // New technician that wasn't in the list before
          updatedTechnicians.add(profile);
          updatedTechnicians = _sortTechniciansByName(updatedTechnicians);
          state = AsyncData(updatedTechnicians);
          Utils.debLog("Technician newly added via real-time: ${profile.name}");
        } else {
          Utils.debLog("Profile updated but not a technician: ${profile.name}");
        }
      } else if (event.events.any((e) => e.contains('delete'))) {
        // Remove deleted technician
        final existingIndex = updatedTechnicians.indexWhere(
          (t) => t.id == profile.id,
        );
        if (existingIndex != -1) {
          updatedTechnicians.removeAt(existingIndex);
          state = AsyncData(updatedTechnicians);
          Utils.debLog("Technician deleted via real-time: ${profile.name}");
        }
      }
    } catch (e) {
      Utils.debLog("Error handling technician real-time event: $e");
    }
  }

  /// Get technicians filtered by status
  Future<List<Profile>> getTechniciansByStatus(UserStatus status) async {
    try {
      final allTechnicians = await _tecSerive.getTechnicians();
      return allTechnicians.where((tech) => tech.status == status).toList();
    } catch (e) {
      Utils.debLog('Error fetching technicians by status: $e');
      return [];
    }
  }

  /// Get active technicians only
  Future<List<Profile>> getActiveTechnicians() async {
    return await getTechniciansByStatus(UserStatus.AVAILABLE);
  }

  /// Get technician statistics
  Future<Map<String, int>> getTechnicianStatistics() async {
    try {
      final allTechnicians = await _tecSerive.getTechnicians();

      final stats = <String, int>{
        'total': allTechnicians.length,
        'available': allTechnicians
            .where((t) => t.status == UserStatus.AVAILABLE)
            .length,
        'busy': allTechnicians.where((t) => t.status == UserStatus.BUSY).length,
        'offline': allTechnicians
            .where((t) => t.status == UserStatus.OFFLINE)
            .length,
        'deactivated': allTechnicians
            .where((t) => t.status == UserStatus.DEACTIVATED)
            .length,
      };

      return stats;
    } catch (e) {
      Utils.debLog('Error fetching technician statistics: $e');
      return {};
    }
  }

  /// Sort technicians by name
  List<Profile> _sortTechniciansByName(List<Profile> technicians) {
    technicians.sort(
      (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );
    return technicians;
  }
}
