// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppUser {

/// User ID.
 String get $id;/// User creation date in ISO 8601 format.
 String get $createdAt;/// User update date in ISO 8601 format.
 String get $updatedAt;/// User name.
 String get name;/// Hashed user password.
 String? get password;/// Password hashing algorithm.
 String? get hash;/// Password hashing algorithm configuration.
 Map? get hashOptions;/// User registration date in ISO 8601 format.
 String get registration;/// User status. Pass `true` for enabled and `false` for disabled.
 bool get status;/// Labels for the user.
 List<String> get labels;/// Password update time in ISO 8601 format.
 String get passwordUpdate;/// User email address.
 String get email;/// User phone number in E.164 format.
 String get phone;/// Email verification status.
 bool get emailVerification;/// Phone verification status.
 bool get phoneVerification;/// Multi factor authentication status.
 bool get mfa;/// Most recent access date in ISO 8601 format. This attribute is only updated again after 24 hours.
 String get accessedAt; List<Target> get targets; Profile? get profile;
/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppUserCopyWith<AppUser> get copyWith => _$AppUserCopyWithImpl<AppUser>(this as AppUser, _$identity);

  /// Serializes this AppUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppUser&&(identical(other.$id, $id) || other.$id == $id)&&(identical(other.$createdAt, $createdAt) || other.$createdAt == $createdAt)&&(identical(other.$updatedAt, $updatedAt) || other.$updatedAt == $updatedAt)&&(identical(other.name, name) || other.name == name)&&(identical(other.password, password) || other.password == password)&&(identical(other.hash, hash) || other.hash == hash)&&const DeepCollectionEquality().equals(other.hashOptions, hashOptions)&&(identical(other.registration, registration) || other.registration == registration)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.labels, labels)&&(identical(other.passwordUpdate, passwordUpdate) || other.passwordUpdate == passwordUpdate)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.emailVerification, emailVerification) || other.emailVerification == emailVerification)&&(identical(other.phoneVerification, phoneVerification) || other.phoneVerification == phoneVerification)&&(identical(other.mfa, mfa) || other.mfa == mfa)&&(identical(other.accessedAt, accessedAt) || other.accessedAt == accessedAt)&&const DeepCollectionEquality().equals(other.targets, targets)&&(identical(other.profile, profile) || other.profile == profile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,$id,$createdAt,$updatedAt,name,password,hash,const DeepCollectionEquality().hash(hashOptions),registration,status,const DeepCollectionEquality().hash(labels),passwordUpdate,email,phone,emailVerification,phoneVerification,mfa,accessedAt,const DeepCollectionEquality().hash(targets),profile]);

@override
String toString() {
  return 'AppUser(\$id: ${$id}, \$createdAt: ${$createdAt}, \$updatedAt: ${$updatedAt}, name: $name, password: $password, hash: $hash, hashOptions: $hashOptions, registration: $registration, status: $status, labels: $labels, passwordUpdate: $passwordUpdate, email: $email, phone: $phone, emailVerification: $emailVerification, phoneVerification: $phoneVerification, mfa: $mfa, accessedAt: $accessedAt, targets: $targets, profile: $profile)';
}


}

/// @nodoc
abstract mixin class $AppUserCopyWith<$Res>  {
  factory $AppUserCopyWith(AppUser value, $Res Function(AppUser) _then) = _$AppUserCopyWithImpl;
@useResult
$Res call({
 String $id, String $createdAt, String $updatedAt, String name, String? password, String? hash, Map? hashOptions, String registration, bool status, List<String> labels, String passwordUpdate, String email, String phone, bool emailVerification, bool phoneVerification, bool mfa, String accessedAt, List<Target> targets, Profile? profile
});


$ProfileCopyWith<$Res>? get profile;

}
/// @nodoc
class _$AppUserCopyWithImpl<$Res>
    implements $AppUserCopyWith<$Res> {
  _$AppUserCopyWithImpl(this._self, this._then);

  final AppUser _self;
  final $Res Function(AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? $id = null,Object? $createdAt = null,Object? $updatedAt = null,Object? name = null,Object? password = freezed,Object? hash = freezed,Object? hashOptions = freezed,Object? registration = null,Object? status = null,Object? labels = null,Object? passwordUpdate = null,Object? email = null,Object? phone = null,Object? emailVerification = null,Object? phoneVerification = null,Object? mfa = null,Object? accessedAt = null,Object? targets = null,Object? profile = freezed,}) {
  return _then(_self.copyWith(
$id: null == $id ? _self.$id : $id // ignore: cast_nullable_to_non_nullable
as String,$createdAt: null == $createdAt ? _self.$createdAt : $createdAt // ignore: cast_nullable_to_non_nullable
as String,$updatedAt: null == $updatedAt ? _self.$updatedAt : $updatedAt // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,hash: freezed == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String?,hashOptions: freezed == hashOptions ? _self.hashOptions : hashOptions // ignore: cast_nullable_to_non_nullable
as Map?,registration: null == registration ? _self.registration : registration // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,labels: null == labels ? _self.labels : labels // ignore: cast_nullable_to_non_nullable
as List<String>,passwordUpdate: null == passwordUpdate ? _self.passwordUpdate : passwordUpdate // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,emailVerification: null == emailVerification ? _self.emailVerification : emailVerification // ignore: cast_nullable_to_non_nullable
as bool,phoneVerification: null == phoneVerification ? _self.phoneVerification : phoneVerification // ignore: cast_nullable_to_non_nullable
as bool,mfa: null == mfa ? _self.mfa : mfa // ignore: cast_nullable_to_non_nullable
as bool,accessedAt: null == accessedAt ? _self.accessedAt : accessedAt // ignore: cast_nullable_to_non_nullable
as String,targets: null == targets ? _self.targets : targets // ignore: cast_nullable_to_non_nullable
as List<Target>,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile?,
  ));
}
/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res>? get profile {
    if (_self.profile == null) {
    return null;
  }

  return $ProfileCopyWith<$Res>(_self.profile!, (value) {
    return _then(_self.copyWith(profile: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppUser].
extension AppUserPatterns on AppUser {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppUser value)  $default,){
final _that = this;
switch (_that) {
case _AppUser():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppUser value)?  $default,){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String $id,  String $createdAt,  String $updatedAt,  String name,  String? password,  String? hash,  Map? hashOptions,  String registration,  bool status,  List<String> labels,  String passwordUpdate,  String email,  String phone,  bool emailVerification,  bool phoneVerification,  bool mfa,  String accessedAt,  List<Target> targets,  Profile? profile)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.$id,_that.$createdAt,_that.$updatedAt,_that.name,_that.password,_that.hash,_that.hashOptions,_that.registration,_that.status,_that.labels,_that.passwordUpdate,_that.email,_that.phone,_that.emailVerification,_that.phoneVerification,_that.mfa,_that.accessedAt,_that.targets,_that.profile);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String $id,  String $createdAt,  String $updatedAt,  String name,  String? password,  String? hash,  Map? hashOptions,  String registration,  bool status,  List<String> labels,  String passwordUpdate,  String email,  String phone,  bool emailVerification,  bool phoneVerification,  bool mfa,  String accessedAt,  List<Target> targets,  Profile? profile)  $default,) {final _that = this;
switch (_that) {
case _AppUser():
return $default(_that.$id,_that.$createdAt,_that.$updatedAt,_that.name,_that.password,_that.hash,_that.hashOptions,_that.registration,_that.status,_that.labels,_that.passwordUpdate,_that.email,_that.phone,_that.emailVerification,_that.phoneVerification,_that.mfa,_that.accessedAt,_that.targets,_that.profile);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String $id,  String $createdAt,  String $updatedAt,  String name,  String? password,  String? hash,  Map? hashOptions,  String registration,  bool status,  List<String> labels,  String passwordUpdate,  String email,  String phone,  bool emailVerification,  bool phoneVerification,  bool mfa,  String accessedAt,  List<Target> targets,  Profile? profile)?  $default,) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.$id,_that.$createdAt,_that.$updatedAt,_that.name,_that.password,_that.hash,_that.hashOptions,_that.registration,_that.status,_that.labels,_that.passwordUpdate,_that.email,_that.phone,_that.emailVerification,_that.phoneVerification,_that.mfa,_that.accessedAt,_that.targets,_that.profile);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppUser implements AppUser {
  const _AppUser({required this.$id, required this.$createdAt, required this.$updatedAt, required this.name, required this.password, required this.hash, required final  Map? hashOptions, required this.registration, required this.status, required final  List<String> labels, required this.passwordUpdate, required this.email, required this.phone, required this.emailVerification, required this.phoneVerification, required this.mfa, required this.accessedAt, final  List<Target> targets = const [], this.profile}): _hashOptions = hashOptions,_labels = labels,_targets = targets;
  factory _AppUser.fromJson(Map<String, dynamic> json) => _$AppUserFromJson(json);

/// User ID.
@override final  String $id;
/// User creation date in ISO 8601 format.
@override final  String $createdAt;
/// User update date in ISO 8601 format.
@override final  String $updatedAt;
/// User name.
@override final  String name;
/// Hashed user password.
@override final  String? password;
/// Password hashing algorithm.
@override final  String? hash;
/// Password hashing algorithm configuration.
 final  Map? _hashOptions;
/// Password hashing algorithm configuration.
@override Map? get hashOptions {
  final value = _hashOptions;
  if (value == null) return null;
  if (_hashOptions is EqualUnmodifiableMapView) return _hashOptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// User registration date in ISO 8601 format.
@override final  String registration;
/// User status. Pass `true` for enabled and `false` for disabled.
@override final  bool status;
/// Labels for the user.
 final  List<String> _labels;
/// Labels for the user.
@override List<String> get labels {
  if (_labels is EqualUnmodifiableListView) return _labels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_labels);
}

/// Password update time in ISO 8601 format.
@override final  String passwordUpdate;
/// User email address.
@override final  String email;
/// User phone number in E.164 format.
@override final  String phone;
/// Email verification status.
@override final  bool emailVerification;
/// Phone verification status.
@override final  bool phoneVerification;
/// Multi factor authentication status.
@override final  bool mfa;
/// Most recent access date in ISO 8601 format. This attribute is only updated again after 24 hours.
@override final  String accessedAt;
 final  List<Target> _targets;
@override@JsonKey() List<Target> get targets {
  if (_targets is EqualUnmodifiableListView) return _targets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_targets);
}

@override final  Profile? profile;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppUserCopyWith<_AppUser> get copyWith => __$AppUserCopyWithImpl<_AppUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppUserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppUser&&(identical(other.$id, $id) || other.$id == $id)&&(identical(other.$createdAt, $createdAt) || other.$createdAt == $createdAt)&&(identical(other.$updatedAt, $updatedAt) || other.$updatedAt == $updatedAt)&&(identical(other.name, name) || other.name == name)&&(identical(other.password, password) || other.password == password)&&(identical(other.hash, hash) || other.hash == hash)&&const DeepCollectionEquality().equals(other._hashOptions, _hashOptions)&&(identical(other.registration, registration) || other.registration == registration)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._labels, _labels)&&(identical(other.passwordUpdate, passwordUpdate) || other.passwordUpdate == passwordUpdate)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.emailVerification, emailVerification) || other.emailVerification == emailVerification)&&(identical(other.phoneVerification, phoneVerification) || other.phoneVerification == phoneVerification)&&(identical(other.mfa, mfa) || other.mfa == mfa)&&(identical(other.accessedAt, accessedAt) || other.accessedAt == accessedAt)&&const DeepCollectionEquality().equals(other._targets, _targets)&&(identical(other.profile, profile) || other.profile == profile));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,$id,$createdAt,$updatedAt,name,password,hash,const DeepCollectionEquality().hash(_hashOptions),registration,status,const DeepCollectionEquality().hash(_labels),passwordUpdate,email,phone,emailVerification,phoneVerification,mfa,accessedAt,const DeepCollectionEquality().hash(_targets),profile]);

@override
String toString() {
  return 'AppUser(\$id: ${$id}, \$createdAt: ${$createdAt}, \$updatedAt: ${$updatedAt}, name: $name, password: $password, hash: $hash, hashOptions: $hashOptions, registration: $registration, status: $status, labels: $labels, passwordUpdate: $passwordUpdate, email: $email, phone: $phone, emailVerification: $emailVerification, phoneVerification: $phoneVerification, mfa: $mfa, accessedAt: $accessedAt, targets: $targets, profile: $profile)';
}


}

/// @nodoc
abstract mixin class _$AppUserCopyWith<$Res> implements $AppUserCopyWith<$Res> {
  factory _$AppUserCopyWith(_AppUser value, $Res Function(_AppUser) _then) = __$AppUserCopyWithImpl;
@override @useResult
$Res call({
 String $id, String $createdAt, String $updatedAt, String name, String? password, String? hash, Map? hashOptions, String registration, bool status, List<String> labels, String passwordUpdate, String email, String phone, bool emailVerification, bool phoneVerification, bool mfa, String accessedAt, List<Target> targets, Profile? profile
});


@override $ProfileCopyWith<$Res>? get profile;

}
/// @nodoc
class __$AppUserCopyWithImpl<$Res>
    implements _$AppUserCopyWith<$Res> {
  __$AppUserCopyWithImpl(this._self, this._then);

  final _AppUser _self;
  final $Res Function(_AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? $id = null,Object? $createdAt = null,Object? $updatedAt = null,Object? name = null,Object? password = freezed,Object? hash = freezed,Object? hashOptions = freezed,Object? registration = null,Object? status = null,Object? labels = null,Object? passwordUpdate = null,Object? email = null,Object? phone = null,Object? emailVerification = null,Object? phoneVerification = null,Object? mfa = null,Object? accessedAt = null,Object? targets = null,Object? profile = freezed,}) {
  return _then(_AppUser(
$id: null == $id ? _self.$id : $id // ignore: cast_nullable_to_non_nullable
as String,$createdAt: null == $createdAt ? _self.$createdAt : $createdAt // ignore: cast_nullable_to_non_nullable
as String,$updatedAt: null == $updatedAt ? _self.$updatedAt : $updatedAt // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,hash: freezed == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String?,hashOptions: freezed == hashOptions ? _self._hashOptions : hashOptions // ignore: cast_nullable_to_non_nullable
as Map?,registration: null == registration ? _self.registration : registration // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as bool,labels: null == labels ? _self._labels : labels // ignore: cast_nullable_to_non_nullable
as List<String>,passwordUpdate: null == passwordUpdate ? _self.passwordUpdate : passwordUpdate // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,emailVerification: null == emailVerification ? _self.emailVerification : emailVerification // ignore: cast_nullable_to_non_nullable
as bool,phoneVerification: null == phoneVerification ? _self.phoneVerification : phoneVerification // ignore: cast_nullable_to_non_nullable
as bool,mfa: null == mfa ? _self.mfa : mfa // ignore: cast_nullable_to_non_nullable
as bool,accessedAt: null == accessedAt ? _self.accessedAt : accessedAt // ignore: cast_nullable_to_non_nullable
as String,targets: null == targets ? _self._targets : targets // ignore: cast_nullable_to_non_nullable
as List<Target>,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile?,
  ));
}

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res>? get profile {
    if (_self.profile == null) {
    return null;
  }

  return $ProfileCopyWith<$Res>(_self.profile!, (value) {
    return _then(_self.copyWith(profile: value));
  });
}
}


/// @nodoc
mixin _$Target {

@JsonKey(name: '\$id') String? get id;@JsonKey(name: '\$createdAt') String? get createdAt;@JsonKey(name: '\$updatedAt') String? get updatedAt;/// Target Name.
 String get name;/// User ID.
 String get userId;/// Provider ID.
 String? get providerId;/// The target provider type. Can be one of the following: `email`, `sms` or `push`.
 String get providerType;/// The target identifier.
 String get identifier;
/// Create a copy of Target
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TargetCopyWith<Target> get copyWith => _$TargetCopyWithImpl<Target>(this as Target, _$identity);

  /// Serializes this Target to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Target&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.name, name) || other.name == name)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.providerId, providerId) || other.providerId == providerId)&&(identical(other.providerType, providerType) || other.providerType == providerType)&&(identical(other.identifier, identifier) || other.identifier == identifier));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,updatedAt,name,userId,providerId,providerType,identifier);

@override
String toString() {
  return 'Target(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, name: $name, userId: $userId, providerId: $providerId, providerType: $providerType, identifier: $identifier)';
}


}

/// @nodoc
abstract mixin class $TargetCopyWith<$Res>  {
  factory $TargetCopyWith(Target value, $Res Function(Target) _then) = _$TargetCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '\$id') String? id,@JsonKey(name: '\$createdAt') String? createdAt,@JsonKey(name: '\$updatedAt') String? updatedAt, String name, String userId, String? providerId, String providerType, String identifier
});




}
/// @nodoc
class _$TargetCopyWithImpl<$Res>
    implements $TargetCopyWith<$Res> {
  _$TargetCopyWithImpl(this._self, this._then);

  final Target _self;
  final $Res Function(Target) _then;

/// Create a copy of Target
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? name = null,Object? userId = null,Object? providerId = freezed,Object? providerType = null,Object? identifier = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,providerId: freezed == providerId ? _self.providerId : providerId // ignore: cast_nullable_to_non_nullable
as String?,providerType: null == providerType ? _self.providerType : providerType // ignore: cast_nullable_to_non_nullable
as String,identifier: null == identifier ? _self.identifier : identifier // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Target].
extension TargetPatterns on Target {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Target value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Target() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Target value)  $default,){
final _that = this;
switch (_that) {
case _Target():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Target value)?  $default,){
final _that = this;
switch (_that) {
case _Target() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String? id, @JsonKey(name: '\$createdAt')  String? createdAt, @JsonKey(name: '\$updatedAt')  String? updatedAt,  String name,  String userId,  String? providerId,  String providerType,  String identifier)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Target() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.name,_that.userId,_that.providerId,_that.providerType,_that.identifier);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String? id, @JsonKey(name: '\$createdAt')  String? createdAt, @JsonKey(name: '\$updatedAt')  String? updatedAt,  String name,  String userId,  String? providerId,  String providerType,  String identifier)  $default,) {final _that = this;
switch (_that) {
case _Target():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.name,_that.userId,_that.providerId,_that.providerType,_that.identifier);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '\$id')  String? id, @JsonKey(name: '\$createdAt')  String? createdAt, @JsonKey(name: '\$updatedAt')  String? updatedAt,  String name,  String userId,  String? providerId,  String providerType,  String identifier)?  $default,) {final _that = this;
switch (_that) {
case _Target() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.name,_that.userId,_that.providerId,_that.providerType,_that.identifier);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Target implements Target {
  const _Target({@JsonKey(name: '\$id') this.id, @JsonKey(name: '\$createdAt') this.createdAt, @JsonKey(name: '\$updatedAt') this.updatedAt, required this.name, required this.userId, this.providerId, required this.providerType, required this.identifier});
  factory _Target.fromJson(Map<String, dynamic> json) => _$TargetFromJson(json);

@override@JsonKey(name: '\$id') final  String? id;
@override@JsonKey(name: '\$createdAt') final  String? createdAt;
@override@JsonKey(name: '\$updatedAt') final  String? updatedAt;
/// Target Name.
@override final  String name;
/// User ID.
@override final  String userId;
/// Provider ID.
@override final  String? providerId;
/// The target provider type. Can be one of the following: `email`, `sms` or `push`.
@override final  String providerType;
/// The target identifier.
@override final  String identifier;

/// Create a copy of Target
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TargetCopyWith<_Target> get copyWith => __$TargetCopyWithImpl<_Target>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TargetToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Target&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.name, name) || other.name == name)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.providerId, providerId) || other.providerId == providerId)&&(identical(other.providerType, providerType) || other.providerType == providerType)&&(identical(other.identifier, identifier) || other.identifier == identifier));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,updatedAt,name,userId,providerId,providerType,identifier);

@override
String toString() {
  return 'Target(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, name: $name, userId: $userId, providerId: $providerId, providerType: $providerType, identifier: $identifier)';
}


}

/// @nodoc
abstract mixin class _$TargetCopyWith<$Res> implements $TargetCopyWith<$Res> {
  factory _$TargetCopyWith(_Target value, $Res Function(_Target) _then) = __$TargetCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '\$id') String? id,@JsonKey(name: '\$createdAt') String? createdAt,@JsonKey(name: '\$updatedAt') String? updatedAt, String name, String userId, String? providerId, String providerType, String identifier
});




}
/// @nodoc
class __$TargetCopyWithImpl<$Res>
    implements _$TargetCopyWith<$Res> {
  __$TargetCopyWithImpl(this._self, this._then);

  final _Target _self;
  final $Res Function(_Target) _then;

/// Create a copy of Target
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? name = null,Object? userId = null,Object? providerId = freezed,Object? providerType = null,Object? identifier = null,}) {
  return _then(_Target(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,providerId: freezed == providerId ? _self.providerId : providerId // ignore: cast_nullable_to_non_nullable
as String?,providerType: null == providerType ? _self.providerType : providerType // ignore: cast_nullable_to_non_nullable
as String,identifier: null == identifier ? _self.identifier : identifier // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
