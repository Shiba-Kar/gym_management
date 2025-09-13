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
