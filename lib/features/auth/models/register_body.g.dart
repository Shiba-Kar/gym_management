// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegisterBody _$RegisterBodyFromJson(Map<String, dynamic> json) =>
    _RegisterBody(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      employeeId: json['employeeId'] as String,
      profilePicture: json['profilePicture'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      department: json['department'] as String?,
      designation: json['designation'] as String?,
    );

Map<String, dynamic> _$RegisterBodyToJson(_RegisterBody instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'employeeId': instance.employeeId,
      'profilePicture': ?instance.profilePicture,
      'phoneNumber': ?instance.phoneNumber,
      'department': ?instance.department,
      'designation': ?instance.designation,
    };
