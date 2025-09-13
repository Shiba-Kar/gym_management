import 'package:freezed_annotation/freezed_annotation.dart';

import 'profile.dart';

part 'app_user.freezed.dart';
part 'app_user.g.dart';

@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    /// User ID.
    required String $id,

    /// User creation date in ISO 8601 format.
    required String $createdAt,

    /// User update date in ISO 8601 format.
    required String $updatedAt,

    /// User name.
    required String name,

    /// Hashed user password.
    required String? password,

    /// Password hashing algorithm.
    required String? hash,

    /// Password hashing algorithm configuration.
    required Map? hashOptions,

    /// User registration date in ISO 8601 format.
    required String registration,

    /// User status. Pass `true` for enabled and `false` for disabled.
    required bool status,

    /// Labels for the user.
    required List<String> labels,

    /// Password update time in ISO 8601 format.
    required String passwordUpdate,

    /// User email address.
    required String email,

    /// User phone number in E.164 format.
    required String phone,

    /// Email verification status.
    required bool emailVerification,

    /// Phone verification status.
    required bool phoneVerification,

    /// Multi factor authentication status.
    required bool mfa,

    /// Most recent access date in ISO 8601 format. This attribute is only updated again after 24 hours.
    required String accessedAt,
    @Default([]) List<Target> targets,
    Profile? profile,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);
}

@freezed
abstract class Target with _$Target {
  const factory Target({
    @JsonKey(name: '\$id') String? id,
    @JsonKey(name: '\$createdAt') String? createdAt,
    @JsonKey(name: '\$updatedAt') String? updatedAt,

    /// Target Name.
    required String name,

    /// User ID.
    required String userId,

    /// Provider ID.
    String? providerId,

    /// The target provider type. Can be one of the following: `email`, `sms` or `push`.
    required String providerType,

    /// The target identifier.
    required String identifier,
  }) = _Target;
  factory Target.fromJson(Map<String, dynamic> json) => _$TargetFromJson(json);
}
