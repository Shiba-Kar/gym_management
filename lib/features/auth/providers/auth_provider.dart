import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../config/utils.dart';
import '../../../providers/providers.dart';
import '../models/models.dart';
import '../services/auth_service.dart';

part 'auth_provider.g.dart';

@Riverpod(keepAlive: false)
class Auth extends _$Auth {
  late AuthService _authService;
  @override
  Future<AppUser?> build() async {
    // Initialize auth state
    Utils.debLog("Auth provider initialized");
    _authService = AuthService(
      ref.read(appwriteAccountProvider),
      ref.read(appwriteDatabaseProvider),
      ref.read(appwriteFunctionProvider),
      ref.read(appwriteStorageProvider),
    );

    final user = await _authService.getUser();
    Utils.debLog("Auth provider user: ${user?.toJson()}");
    return user;
  }

  Future loginWithGoogle() async {
    state = const AsyncLoading();
    await _authService.loginWithGoogle();
    ref.invalidateSelf();
  }

  Future registerTechnician() async {
    Utils.debLog("Registering technician");

    try {
      await _authService.registerTechnician(
        'karrsmithss@gmail.com',
        'Karthik Smith Technician',
      );
    } catch (e) {
      Utils.debLog("Logout error: $e");
      state = AsyncError(e, StackTrace.current);
    }
  }

  /// Register a new customer user
  Future<bool> registerCustomer(CustomerRegisterBody customerData) async {
    Utils.debLog("Registering customer: ${customerData.email}");

    try {
      final success = await _authService.registerCustomer(customerData);
      if (success) {
        // Refresh the auth state after successful registration
        ref.invalidateSelf();
      }
      return success;
    } catch (e) {
      Utils.debLog("Customer registration error: $e");
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// Register a new customer user
  Future<bool> updateProfile(CustomerRegisterBody updateProfileData) async {
    Utils.debLog("Registering customer: ${updateProfileData.userId}");

    try {
      final success = await _authService.updateProfile(updateProfileData);
      if (success) {
        // Refresh the auth state after successful registration
        ref.invalidateSelf();
      }
      return success;
    } catch (e) {
      Utils.debLog("Customer registration error: $e");
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  Future<bool> updateTechnician(
    TechnicianRegistrationBody technicianData,
  ) async {
    Utils.debLog("Registering customer: ${technicianData.email}");

    try {
      final success = await _authService.updateTechnician(technicianData);
      if (success) {
        // Refresh the auth state after successful registration
        ref.invalidateSelf();
      }
      return success;
    } catch (e) {
      Utils.debLog("Customer registration error: $e");
      state = AsyncError(e, StackTrace.current);
      return false;
    }
  }

  /// Update user status
  ///
  /// Example usage:
  /// ```dart
  /// // Set user to online
  /// await ref.read(authProvider.notifier).updateUserStatus(UserStatus.AVAILABLE);
  ///
  /// // Set user to offline
  /// await ref.read(authProvider.notifier).updateUserStatus(UserStatus.OFFLINE);
  ///
  /// // Set user to busy
  /// await ref.read(authProvider.notifier).updateUserStatus(UserStatus.BUSY);
  /// ```
  Future<bool> updateUserStatus(UserStatus newStatus) async {
    Utils.debLog("Updating user status to: ${newStatus.name}");

    try {
      final currentUser = state.value;
      if (currentUser?.profile?.id == null) {
        Utils.debLog("No current user or profile found");
        Utils.toast("User not authenticated");
        return false;
      }

      final success = await _authService.updateUserStatus(
        currentUser!.profile!.id,
        newStatus,
      );

      if (success) {
        // Refresh the auth state to get updated profile
        ref.invalidateSelf();
        Utils.toast("Status updated to ${newStatus.name}");
      }

      return success;
    } catch (e) {
      Utils.debLog("Error updating user status: $e");
      state = AsyncError(e, StackTrace.current);
      Utils.toast("Failed to update status");
      return false;
    }
  }

  /// Logout user and clear state
  Future<void> logout() async {
    Utils.debLog("Logging out user");

    try {
      await _authService.logout();
      ref.invalidateSelf();
    } catch (e) {
      Utils.debLog("Logout error: $e");
      state = AsyncError(e, StackTrace.current);
    }
  }
}
