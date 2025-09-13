// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'register_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RegisterBody {

 String get id; String get name; String get email; String get employeeId; String? get profilePicture; String? get phoneNumber; String? get department; String? get designation;
/// Create a copy of RegisterBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisterBodyCopyWith<RegisterBody> get copyWith => _$RegisterBodyCopyWithImpl<RegisterBody>(this as RegisterBody, _$identity);

  /// Serializes this RegisterBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterBody&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.profilePicture, profilePicture) || other.profilePicture == profilePicture)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.department, department) || other.department == department)&&(identical(other.designation, designation) || other.designation == designation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,email,employeeId,profilePicture,phoneNumber,department,designation);

@override
String toString() {
  return 'RegisterBody(id: $id, name: $name, email: $email, employeeId: $employeeId, profilePicture: $profilePicture, phoneNumber: $phoneNumber, department: $department, designation: $designation)';
}


}

/// @nodoc
abstract mixin class $RegisterBodyCopyWith<$Res>  {
  factory $RegisterBodyCopyWith(RegisterBody value, $Res Function(RegisterBody) _then) = _$RegisterBodyCopyWithImpl;
@useResult
$Res call({
 String id, String name, String email, String employeeId, String? profilePicture, String? phoneNumber, String? department, String? designation
});




}
/// @nodoc
class _$RegisterBodyCopyWithImpl<$Res>
    implements $RegisterBodyCopyWith<$Res> {
  _$RegisterBodyCopyWithImpl(this._self, this._then);

  final RegisterBody _self;
  final $Res Function(RegisterBody) _then;

/// Create a copy of RegisterBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? employeeId = null,Object? profilePicture = freezed,Object? phoneNumber = freezed,Object? department = freezed,Object? designation = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,profilePicture: freezed == profilePicture ? _self.profilePicture : profilePicture // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,designation: freezed == designation ? _self.designation : designation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RegisterBody].
extension RegisterBodyPatterns on RegisterBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegisterBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisterBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegisterBody value)  $default,){
final _that = this;
switch (_that) {
case _RegisterBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegisterBody value)?  $default,){
final _that = this;
switch (_that) {
case _RegisterBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String email,  String employeeId,  String? profilePicture,  String? phoneNumber,  String? department,  String? designation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegisterBody() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.employeeId,_that.profilePicture,_that.phoneNumber,_that.department,_that.designation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String email,  String employeeId,  String? profilePicture,  String? phoneNumber,  String? department,  String? designation)  $default,) {final _that = this;
switch (_that) {
case _RegisterBody():
return $default(_that.id,_that.name,_that.email,_that.employeeId,_that.profilePicture,_that.phoneNumber,_that.department,_that.designation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String email,  String employeeId,  String? profilePicture,  String? phoneNumber,  String? department,  String? designation)?  $default,) {final _that = this;
switch (_that) {
case _RegisterBody() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.employeeId,_that.profilePicture,_that.phoneNumber,_that.department,_that.designation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegisterBody implements RegisterBody {
  const _RegisterBody({required this.id, required this.name, required this.email, required this.employeeId, this.profilePicture, this.phoneNumber, this.department, this.designation});
  factory _RegisterBody.fromJson(Map<String, dynamic> json) => _$RegisterBodyFromJson(json);

@override final  String id;
@override final  String name;
@override final  String email;
@override final  String employeeId;
@override final  String? profilePicture;
@override final  String? phoneNumber;
@override final  String? department;
@override final  String? designation;

/// Create a copy of RegisterBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterBodyCopyWith<_RegisterBody> get copyWith => __$RegisterBodyCopyWithImpl<_RegisterBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegisterBodyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterBody&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.profilePicture, profilePicture) || other.profilePicture == profilePicture)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.department, department) || other.department == department)&&(identical(other.designation, designation) || other.designation == designation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,email,employeeId,profilePicture,phoneNumber,department,designation);

@override
String toString() {
  return 'RegisterBody(id: $id, name: $name, email: $email, employeeId: $employeeId, profilePicture: $profilePicture, phoneNumber: $phoneNumber, department: $department, designation: $designation)';
}


}

/// @nodoc
abstract mixin class _$RegisterBodyCopyWith<$Res> implements $RegisterBodyCopyWith<$Res> {
  factory _$RegisterBodyCopyWith(_RegisterBody value, $Res Function(_RegisterBody) _then) = __$RegisterBodyCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String email, String employeeId, String? profilePicture, String? phoneNumber, String? department, String? designation
});




}
/// @nodoc
class __$RegisterBodyCopyWithImpl<$Res>
    implements _$RegisterBodyCopyWith<$Res> {
  __$RegisterBodyCopyWithImpl(this._self, this._then);

  final _RegisterBody _self;
  final $Res Function(_RegisterBody) _then;

/// Create a copy of RegisterBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? employeeId = null,Object? profilePicture = freezed,Object? phoneNumber = freezed,Object? department = freezed,Object? designation = freezed,}) {
  return _then(_RegisterBody(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,profilePicture: freezed == profilePicture ? _self.profilePicture : profilePicture // ignore: cast_nullable_to_non_nullable
as String?,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,designation: freezed == designation ? _self.designation : designation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
