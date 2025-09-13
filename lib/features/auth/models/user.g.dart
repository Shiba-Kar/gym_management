// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  employeeId: json['employeeId'] as String,
  profilePicture: json['profilePicture'] as String?,
  phoneNumber: json['phoneNumber'] as String?,
  department: json['department'] as String?,
  designation: json['designation'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'employeeId': instance.employeeId,
  'profilePicture': instance.profilePicture,
  'phoneNumber': instance.phoneNumber,
  'department': instance.department,
  'designation': instance.designation,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
