import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_body.freezed.dart';
part 'register_body.g.dart';

@freezed
abstract class RegisterBody with _$RegisterBody {
  const factory RegisterBody({
    required String id,
    required String name,
    required String email,
    required String employeeId,
    String? profilePicture,
    String? phoneNumber,
    String? department,
    String? designation,
  }) = _RegisterBody;

  factory RegisterBody.fromJson(Map<String, dynamic> json) =>
      _$RegisterBodyFromJson(json);
}
