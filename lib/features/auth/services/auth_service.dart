import 'dart:async';
import 'dart:convert';
import 'package:appwrite/appwrite.dart';
import 'package:appwrite/enums.dart';
import 'package:flutter/services.dart';
import 'package:gym_management/config/appwrite_config.dart';
import 'package:gym_management/config/constants.dart';
import 'package:gym_management/config/utils.dart';
import '../models/models.dart';

class AuthService {
  final Account account;
  final Databases databases;
  final Functions functions;
  final Storage storage;
  // late final Box<AppUser> authBox;
  AuthService(this.account, this.databases, this.functions, this.storage);
  //  : authBox = Hive.box('appUserCache');

  Future<AppUser?> getUser() async {
    try {
      final user = await account.get();
      final temp = AppUser.fromJson(user.toMap());
      final profile = await getProfile();
      final sUser = temp.copyWith(profile: profile);
      return sUser;
    } catch (e) {
      Utils.debLog(e);
      return null;
    }
  }

  Future<void> setFCM(AppUser user) async {
    final deviceToken = await Utils.getDeviceToken();
    if (deviceToken == null) return;

    try {
      final identifier = user.targets.map((e) => e.identifier).toList();

      if (!identifier.contains(deviceToken)) {
        await account.createPushTarget(
          targetId: ID.unique(),
          identifier: deviceToken,
        );
        return;
      }
    } catch (e) {
      Utils.debLog(e);
    }
  }

  // Future<void> removeFCM(AppUser user) async {
  //   try {
  //     final ids = user.targets.map((e) => e.id).toList();
  //     for (var target in ids) {
  //         await account.deletePushTarget(targetId: id);
  //     }
  //   } catch (e) {
  //     Utils.debLog(e);
  //   }
  // }

  Future<Profile?> getProfile() async {
    try {
      final user = await account.get();
      final docs = await databases.listDocuments(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.profileCollectionId,
        queries: [Query.equal('user_id', user.$id)],
      );
      if (docs.total != 1) return null;
      return Profile.fromJson(docs.documents.first.data);
    } on AppwriteException catch (e) {
      Utils.debLog(e.message);
      Utils.toast(e.message ?? "");
      return null;
    }
  }

  Future logout() async {
    try {
      // await account.deleteSession(sessionId: 'current');

      await account.deleteSession(sessionId: 'current');
      // await authBox.delete('appUserCache');
      // await authBox.clear();
      return;
    } on AppwriteException catch (e) {
      Utils.debLog(e.message);
      Utils.toast(e.message ?? "");
      return false;
    }
  }

  Future<AppUser?> loginWithGoogle() async {
    try {
      await account.createOAuth2Session(provider: OAuthProvider.google);
      final u = await getUser();
      if (u != null) await setFCM(u);

      return u;
    } on PlatformException catch (e) {
      Utils.debLog(e.message);
      return null;
    }
  }

  Future<bool> registerTechnician(String email, String name) async {
    try {
      await functions.createExecution(
        functionId: 'create_technician',
        body: jsonEncode({
          'email': email,
          'name': name,
          'password': AppConstants.password,
        }),
      );
      return true;
    } on AppwriteException catch (e) {
      Utils.debLog(e);
      Utils.toast(e.message ?? "");
      return false;
    }
  }

  Future<bool> registerCustomer(CustomerRegisterBody reg) async {
    try {
      await databases.createDocument(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.profileCollectionId,
        documentId: ID.unique(),
        data: reg.toJson(),
      );

      return true;
    } on AppwriteException catch (e) {
      Utils.debLog(e);
      Utils.toast(e.message ?? "Registration failed");
      return false;
    }
  }

  Future<bool> updateProfile(CustomerRegisterBody updateProfileData) async {
    try {
      final docs = await databases.listDocuments(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.profileCollectionId,
        queries: [Query.equal('user_id', updateProfileData.userId)],
      );
      if (docs.total != 1) return false;

      await databases.updateDocument(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.profileCollectionId,
        documentId: docs.documents.first.$id,
        data: updateProfileData.toJson(),
      );

      return true;
    } on AppwriteException catch (e) {
      Utils.debLog(e);
      Utils.toast(e.message ?? "Registration failed");
      return false;
    }
  }

  Future<bool> updateTechnician(TechnicianRegistrationBody reg) async {
    try {
      final docs = await databases.listDocuments(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.profileCollectionId,
        queries: [Query.equal('user_id', reg.userId)],
      );
      if (docs.total != 1) return false;

      await databases.updateDocument(
        databaseId: AppwriteConfig.databaseId,
        collectionId: AppwriteConfig.profileCollectionId,
        documentId: docs.documents.first.$id,
        data: reg.toJson(),
      );

      return true;
    } on AppwriteException catch (e) {
      Utils.debLog(e);
      Utils.toast(e.message ?? "Registration failed");
      return false;
    }
  }
}
