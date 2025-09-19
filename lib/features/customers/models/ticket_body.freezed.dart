// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ticket_body.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TicketBody {

@JsonKey(name: 'ticket_number') String? get ticketNumber;@JsonKey(name: 'priority') TicketPriority get priority;@JsonKey(name: 'status') TicketStatus get status;@JsonKey(name: 'customer_id') String get customerId;@JsonKey(name: 'issue_description') String get issueDescription;@JsonKey(name: 'location') String get location;@JsonKey(name: 'scheduled_date') DateTime? get scheduledDate;@JsonKey(includeFromJson: false, includeToJson: false) List<XFile> get media;
/// Create a copy of TicketBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TicketBodyCopyWith<TicketBody> get copyWith => _$TicketBodyCopyWithImpl<TicketBody>(this as TicketBody, _$identity);

  /// Serializes this TicketBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TicketBody&&(identical(other.ticketNumber, ticketNumber) || other.ticketNumber == ticketNumber)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.status, status) || other.status == status)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.issueDescription, issueDescription) || other.issueDescription == issueDescription)&&(identical(other.location, location) || other.location == location)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&const DeepCollectionEquality().equals(other.media, media));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ticketNumber,priority,status,customerId,issueDescription,location,scheduledDate,const DeepCollectionEquality().hash(media));

@override
String toString() {
  return 'TicketBody(ticketNumber: $ticketNumber, priority: $priority, status: $status, customerId: $customerId, issueDescription: $issueDescription, location: $location, scheduledDate: $scheduledDate, media: $media)';
}


}

/// @nodoc
abstract mixin class $TicketBodyCopyWith<$Res>  {
  factory $TicketBodyCopyWith(TicketBody value, $Res Function(TicketBody) _then) = _$TicketBodyCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'ticket_number') String? ticketNumber,@JsonKey(name: 'priority') TicketPriority priority,@JsonKey(name: 'status') TicketStatus status,@JsonKey(name: 'customer_id') String customerId,@JsonKey(name: 'issue_description') String issueDescription,@JsonKey(name: 'location') String location,@JsonKey(name: 'scheduled_date') DateTime? scheduledDate,@JsonKey(includeFromJson: false, includeToJson: false) List<XFile> media
});




}
/// @nodoc
class _$TicketBodyCopyWithImpl<$Res>
    implements $TicketBodyCopyWith<$Res> {
  _$TicketBodyCopyWithImpl(this._self, this._then);

  final TicketBody _self;
  final $Res Function(TicketBody) _then;

/// Create a copy of TicketBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ticketNumber = freezed,Object? priority = null,Object? status = null,Object? customerId = null,Object? issueDescription = null,Object? location = null,Object? scheduledDate = freezed,Object? media = null,}) {
  return _then(_self.copyWith(
ticketNumber: freezed == ticketNumber ? _self.ticketNumber : ticketNumber // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TicketPriority,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TicketStatus,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,issueDescription: null == issueDescription ? _self.issueDescription : issueDescription // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,scheduledDate: freezed == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime?,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<XFile>,
  ));
}

}


/// Adds pattern-matching-related methods to [TicketBody].
extension TicketBodyPatterns on TicketBody {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TicketBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TicketBody() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TicketBody value)  $default,){
final _that = this;
switch (_that) {
case _TicketBody():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TicketBody value)?  $default,){
final _that = this;
switch (_that) {
case _TicketBody() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'ticket_number')  String? ticketNumber, @JsonKey(name: 'priority')  TicketPriority priority, @JsonKey(name: 'status')  TicketStatus status, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'issue_description')  String issueDescription, @JsonKey(name: 'location')  String location, @JsonKey(name: 'scheduled_date')  DateTime? scheduledDate, @JsonKey(includeFromJson: false, includeToJson: false)  List<XFile> media)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TicketBody() when $default != null:
return $default(_that.ticketNumber,_that.priority,_that.status,_that.customerId,_that.issueDescription,_that.location,_that.scheduledDate,_that.media);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'ticket_number')  String? ticketNumber, @JsonKey(name: 'priority')  TicketPriority priority, @JsonKey(name: 'status')  TicketStatus status, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'issue_description')  String issueDescription, @JsonKey(name: 'location')  String location, @JsonKey(name: 'scheduled_date')  DateTime? scheduledDate, @JsonKey(includeFromJson: false, includeToJson: false)  List<XFile> media)  $default,) {final _that = this;
switch (_that) {
case _TicketBody():
return $default(_that.ticketNumber,_that.priority,_that.status,_that.customerId,_that.issueDescription,_that.location,_that.scheduledDate,_that.media);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'ticket_number')  String? ticketNumber, @JsonKey(name: 'priority')  TicketPriority priority, @JsonKey(name: 'status')  TicketStatus status, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(name: 'issue_description')  String issueDescription, @JsonKey(name: 'location')  String location, @JsonKey(name: 'scheduled_date')  DateTime? scheduledDate, @JsonKey(includeFromJson: false, includeToJson: false)  List<XFile> media)?  $default,) {final _that = this;
switch (_that) {
case _TicketBody() when $default != null:
return $default(_that.ticketNumber,_that.priority,_that.status,_that.customerId,_that.issueDescription,_that.location,_that.scheduledDate,_that.media);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TicketBody implements TicketBody {
  const _TicketBody({@JsonKey(name: 'ticket_number') this.ticketNumber, @JsonKey(name: 'priority') required this.priority, @JsonKey(name: 'status') required this.status, @JsonKey(name: 'customer_id') required this.customerId, @JsonKey(name: 'issue_description') required this.issueDescription, @JsonKey(name: 'location') required this.location, @JsonKey(name: 'scheduled_date') this.scheduledDate, @JsonKey(includeFromJson: false, includeToJson: false) final  List<XFile> media = const []}): _media = media;
  factory _TicketBody.fromJson(Map<String, dynamic> json) => _$TicketBodyFromJson(json);

@override@JsonKey(name: 'ticket_number') final  String? ticketNumber;
@override@JsonKey(name: 'priority') final  TicketPriority priority;
@override@JsonKey(name: 'status') final  TicketStatus status;
@override@JsonKey(name: 'customer_id') final  String customerId;
@override@JsonKey(name: 'issue_description') final  String issueDescription;
@override@JsonKey(name: 'location') final  String location;
@override@JsonKey(name: 'scheduled_date') final  DateTime? scheduledDate;
 final  List<XFile> _media;
@override@JsonKey(includeFromJson: false, includeToJson: false) List<XFile> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}


/// Create a copy of TicketBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TicketBodyCopyWith<_TicketBody> get copyWith => __$TicketBodyCopyWithImpl<_TicketBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TicketBodyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TicketBody&&(identical(other.ticketNumber, ticketNumber) || other.ticketNumber == ticketNumber)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.status, status) || other.status == status)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.issueDescription, issueDescription) || other.issueDescription == issueDescription)&&(identical(other.location, location) || other.location == location)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&const DeepCollectionEquality().equals(other._media, _media));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ticketNumber,priority,status,customerId,issueDescription,location,scheduledDate,const DeepCollectionEquality().hash(_media));

@override
String toString() {
  return 'TicketBody(ticketNumber: $ticketNumber, priority: $priority, status: $status, customerId: $customerId, issueDescription: $issueDescription, location: $location, scheduledDate: $scheduledDate, media: $media)';
}


}

/// @nodoc
abstract mixin class _$TicketBodyCopyWith<$Res> implements $TicketBodyCopyWith<$Res> {
  factory _$TicketBodyCopyWith(_TicketBody value, $Res Function(_TicketBody) _then) = __$TicketBodyCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'ticket_number') String? ticketNumber,@JsonKey(name: 'priority') TicketPriority priority,@JsonKey(name: 'status') TicketStatus status,@JsonKey(name: 'customer_id') String customerId,@JsonKey(name: 'issue_description') String issueDescription,@JsonKey(name: 'location') String location,@JsonKey(name: 'scheduled_date') DateTime? scheduledDate,@JsonKey(includeFromJson: false, includeToJson: false) List<XFile> media
});




}
/// @nodoc
class __$TicketBodyCopyWithImpl<$Res>
    implements _$TicketBodyCopyWith<$Res> {
  __$TicketBodyCopyWithImpl(this._self, this._then);

  final _TicketBody _self;
  final $Res Function(_TicketBody) _then;

/// Create a copy of TicketBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ticketNumber = freezed,Object? priority = null,Object? status = null,Object? customerId = null,Object? issueDescription = null,Object? location = null,Object? scheduledDate = freezed,Object? media = null,}) {
  return _then(_TicketBody(
ticketNumber: freezed == ticketNumber ? _self.ticketNumber : ticketNumber // ignore: cast_nullable_to_non_nullable
as String?,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TicketPriority,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TicketStatus,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,issueDescription: null == issueDescription ? _self.issueDescription : issueDescription // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,scheduledDate: freezed == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime?,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<XFile>,
  ));
}


}

// dart format on
