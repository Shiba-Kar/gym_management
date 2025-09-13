// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppUser _$AppUserFromJson(Map<String, dynamic> json) => _AppUser(
  $id: json[r'$id'] as String,
  $createdAt: json[r'$createdAt'] as String,
  $updatedAt: json[r'$updatedAt'] as String,
  name: json['name'] as String,
  password: json['password'] as String?,
  hash: json['hash'] as String?,
  hashOptions: json['hashOptions'] as Map<String, dynamic>?,
  registration: json['registration'] as String,
  status: json['status'] as bool,
  labels: (json['labels'] as List<dynamic>).map((e) => e as String).toList(),
  passwordUpdate: json['passwordUpdate'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String,
  emailVerification: json['emailVerification'] as bool,
  phoneVerification: json['phoneVerification'] as bool,
  mfa: json['mfa'] as bool,
  accessedAt: json['accessedAt'] as String,
  targets:
      (json['targets'] as List<dynamic>?)
          ?.map((e) => Target.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  profile: json['profile'] == null
      ? null
      : Profile.fromJson(json['profile'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AppUserToJson(_AppUser instance) => <String, dynamic>{
  r'$id': instance.$id,
  r'$createdAt': instance.$createdAt,
  r'$updatedAt': instance.$updatedAt,
  'name': instance.name,
  'password': ?instance.password,
  'hash': ?instance.hash,
  'hashOptions': ?instance.hashOptions,
  'registration': instance.registration,
  'status': instance.status,
  'labels': instance.labels,
  'passwordUpdate': instance.passwordUpdate,
  'email': instance.email,
  'phone': instance.phone,
  'emailVerification': instance.emailVerification,
  'phoneVerification': instance.phoneVerification,
  'mfa': instance.mfa,
  'accessedAt': instance.accessedAt,
  'targets': instance.targets,
  'profile': ?instance.profile,
};

_Target _$TargetFromJson(Map<String, dynamic> json) => _Target(
  id: json[r'$id'] as String?,
  createdAt: json[r'$createdAt'] as String?,
  updatedAt: json[r'$updatedAt'] as String?,
  name: json['name'] as String,
  userId: json['userId'] as String,
  providerId: json['providerId'] as String?,
  providerType: json['providerType'] as String,
  identifier: json['identifier'] as String,
);

Map<String, dynamic> _$TargetToJson(_Target instance) => <String, dynamic>{
  r'$id': ?instance.id,
  r'$createdAt': ?instance.createdAt,
  r'$updatedAt': ?instance.updatedAt,
  'name': instance.name,
  'userId': instance.userId,
  'providerId': ?instance.providerId,
  'providerType': instance.providerType,
  'identifier': instance.identifier,
};
