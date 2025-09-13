// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_register_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CustomerRegisterBody _$CustomerRegisterBodyFromJson(
  Map<String, dynamic> json,
) => _CustomerRegisterBody(
  name: json['name'] as String,
  userId: json['user_id'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String,
  address: json['address'] as String,
  latitude: json['latitude'] as String?,
  longitude: json['longitude'] as String?,
);

Map<String, dynamic> _$CustomerRegisterBodyToJson(
  _CustomerRegisterBody instance,
) => <String, dynamic>{
  'name': instance.name,
  'user_id': instance.userId,
  'email': instance.email,
  'phone': instance.phone,
  'address': instance.address,
  'latitude': ?instance.latitude,
  'longitude': ?instance.longitude,
};
