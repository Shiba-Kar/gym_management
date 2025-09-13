import 'package:freezed_annotation/freezed_annotation.dart';

part 'technician_registration_body.freezed.dart';
part 'technician_registration_body.g.dart';

@freezed
abstract class TechnicianRegistrationBody with _$TechnicianRegistrationBody {
  const factory TechnicianRegistrationBody({
    @JsonKey(name: 'user_id') required String userId,
    required String name,
    required String email,
    required String phone,
    required String address,
    String? latitude,
    String? longitude,
  }) = _TechnicianRegistrationBody;

  factory TechnicianRegistrationBody.fromJson(Map<String, dynamic> json) =>
      _$TechnicianRegistrationBodyFromJson(json);
}
