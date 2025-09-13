// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'technician_registration_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TechnicianRegistrationBody {

@JsonKey(name: 'user_id') String get userId; String get name; String get email; String get phone; String get address; String? get latitude; String? get longitude;
/// Create a copy of TechnicianRegistrationBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TechnicianRegistrationBodyCopyWith<TechnicianRegistrationBody> get copyWith => _$TechnicianRegistrationBodyCopyWithImpl<TechnicianRegistrationBody>(this as TechnicianRegistrationBody, _$identity);

  /// Serializes this TechnicianRegistrationBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TechnicianRegistrationBody&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.address, address) || other.address == address)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,name,email,phone,address,latitude,longitude);

@override
String toString() {
  return 'TechnicianRegistrationBody(userId: $userId, name: $name, email: $email, phone: $phone, address: $address, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class $TechnicianRegistrationBodyCopyWith<$Res>  {
  factory $TechnicianRegistrationBodyCopyWith(TechnicianRegistrationBody value, $Res Function(TechnicianRegistrationBody) _then) = _$TechnicianRegistrationBodyCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'user_id') String userId, String name, String email, String phone, String address, String? latitude, String? longitude
});




}
/// @nodoc
class _$TechnicianRegistrationBodyCopyWithImpl<$Res>
    implements $TechnicianRegistrationBodyCopyWith<$Res> {
  _$TechnicianRegistrationBodyCopyWithImpl(this._self, this._then);

  final TechnicianRegistrationBody _self;
  final $Res Function(TechnicianRegistrationBody) _then;

/// Create a copy of TechnicianRegistrationBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? name = null,Object? email = null,Object? phone = null,Object? address = null,Object? latitude = freezed,Object? longitude = freezed,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TechnicianRegistrationBody].
extension TechnicianRegistrationBodyPatterns on TechnicianRegistrationBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TechnicianRegistrationBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TechnicianRegistrationBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TechnicianRegistrationBody value)  $default,){
final _that = this;
switch (_that) {
case _TechnicianRegistrationBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TechnicianRegistrationBody value)?  $default,){
final _that = this;
switch (_that) {
case _TechnicianRegistrationBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'user_id')  String userId,  String name,  String email,  String phone,  String address,  String? latitude,  String? longitude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TechnicianRegistrationBody() when $default != null:
return $default(_that.userId,_that.name,_that.email,_that.phone,_that.address,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'user_id')  String userId,  String name,  String email,  String phone,  String address,  String? latitude,  String? longitude)  $default,) {final _that = this;
switch (_that) {
case _TechnicianRegistrationBody():
return $default(_that.userId,_that.name,_that.email,_that.phone,_that.address,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'user_id')  String userId,  String name,  String email,  String phone,  String address,  String? latitude,  String? longitude)?  $default,) {final _that = this;
switch (_that) {
case _TechnicianRegistrationBody() when $default != null:
return $default(_that.userId,_that.name,_that.email,_that.phone,_that.address,_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TechnicianRegistrationBody implements TechnicianRegistrationBody {
  const _TechnicianRegistrationBody({@JsonKey(name: 'user_id') required this.userId, required this.name, required this.email, required this.phone, required this.address, this.latitude, this.longitude});
  factory _TechnicianRegistrationBody.fromJson(Map<String, dynamic> json) => _$TechnicianRegistrationBodyFromJson(json);

@override@JsonKey(name: 'user_id') final  String userId;
@override final  String name;
@override final  String email;
@override final  String phone;
@override final  String address;
@override final  String? latitude;
@override final  String? longitude;

/// Create a copy of TechnicianRegistrationBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TechnicianRegistrationBodyCopyWith<_TechnicianRegistrationBody> get copyWith => __$TechnicianRegistrationBodyCopyWithImpl<_TechnicianRegistrationBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TechnicianRegistrationBodyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TechnicianRegistrationBody&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.address, address) || other.address == address)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,name,email,phone,address,latitude,longitude);

@override
String toString() {
  return 'TechnicianRegistrationBody(userId: $userId, name: $name, email: $email, phone: $phone, address: $address, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$TechnicianRegistrationBodyCopyWith<$Res> implements $TechnicianRegistrationBodyCopyWith<$Res> {
  factory _$TechnicianRegistrationBodyCopyWith(_TechnicianRegistrationBody value, $Res Function(_TechnicianRegistrationBody) _then) = __$TechnicianRegistrationBodyCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'user_id') String userId, String name, String email, String phone, String address, String? latitude, String? longitude
});




}
/// @nodoc
class __$TechnicianRegistrationBodyCopyWithImpl<$Res>
    implements _$TechnicianRegistrationBodyCopyWith<$Res> {
  __$TechnicianRegistrationBodyCopyWithImpl(this._self, this._then);

  final _TechnicianRegistrationBody _self;
  final $Res Function(_TechnicianRegistrationBody) _then;

/// Create a copy of TechnicianRegistrationBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? name = null,Object? email = null,Object? phone = null,Object? address = null,Object? latitude = freezed,Object? longitude = freezed,}) {
  return _then(_TechnicianRegistrationBody(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as String?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
