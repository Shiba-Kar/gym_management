import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_register_body.freezed.dart';
part 'customer_register_body.g.dart';

@freezed
abstract class CustomerRegisterBody with _$CustomerRegisterBody {
  const factory CustomerRegisterBody({
    required String name,
    @JsonKey(name: 'user_id') required String userId,
    required String email,
    required String phone,
    required String address,
    String? latitude,
    String? longitude,
  }) = _CustomerRegisterBody;

  factory CustomerRegisterBody.fromJson(Map<String, dynamic> json) =>
      _$CustomerRegisterBodyFromJson(json);
}
