// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'technician_registration_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TechnicianRegistrationBody _$TechnicianRegistrationBodyFromJson(
  Map<String, dynamic> json,
) => _TechnicianRegistrationBody(
  userId: json['user_id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String,
  address: json['address'] as String,
  latitude: json['latitude'] as String?,
  longitude: json['longitude'] as String?,
);

Map<String, dynamic> _$TechnicianRegistrationBodyToJson(
  _TechnicianRegistrationBody instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'name': instance.name,
  'email': instance.email,
  'phone': instance.phone,
  'address': instance.address,
  'latitude': ?instance.latitude,
  'longitude': ?instance.longitude,
};
