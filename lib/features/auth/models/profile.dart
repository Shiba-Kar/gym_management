import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';
part 'profile.g.dart';

enum UserRole {
  @JsonValue('ADMIN')
  admin,
  @JsonValue('TECHNICIAN')
  technician,
  @JsonValue('CUSTOMER')
  customer,
}

enum UserStatus {
  @JsonValue('AVAILABLE')
  AVAILABLE,
  @JsonValue('BUSY')
  BUSY,
  @JsonValue('DEACTIVATED')
  DEACTIVATED,
  @JsonValue('OFFLINE')
  OFFLINE,
}

@freezed
abstract class Profile with _$Profile {
  const factory Profile({
    @JsonKey(name: 'user_id') required String id,
    @JsonKey(name: 'role') required UserRole role,
    @JsonKey(name: 'status') required UserStatus status,
    @JsonKey(name: 'email') required String email,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'phone') String? phone,
    @JsonKey(name: 'address') String? address,
  }) = _Profile;

  factory Profile.fromJson(Map<String, dynamic> json) =>
      _$ProfileFromJson(json);
}
