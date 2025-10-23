// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Profile _$ProfileFromJson(Map<String, dynamic> json) => _Profile(
  id: json['user_id'] as String,
  role: $enumDecode(_$UserRoleEnumMap, json['role']),
  status: $enumDecode(_$UserStatusEnumMap, json['status']),
  email: json['email'] as String,
  name: json['name'] as String,
  phone: json['phone'] as String?,
  address: json['address'] as String?,
);

Map<String, dynamic> _$ProfileToJson(_Profile instance) => <String, dynamic>{
  'user_id': instance.id,
  'role': _$UserRoleEnumMap[instance.role]!,
  'status': _$UserStatusEnumMap[instance.status]!,
  'email': instance.email,
  'name': instance.name,
  'phone': ?instance.phone,
  'address': ?instance.address,
};

const _$UserRoleEnumMap = {
  UserRole.admin: 'ADMIN',
  UserRole.technician: 'TECHNICIAN',
  UserRole.customer: 'CUSTOMER',
};

const _$UserStatusEnumMap = {
  UserStatus.AVAILABLE: 'AVAILABLE',
  UserStatus.BUSY: 'BUSY',
  UserStatus.DEACTIVATED: 'DEACTIVATED',
  UserStatus.OFFLINE: 'OFFLINE',
};
