// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'customer_ticket.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CustomerTicket {

@JsonKey(name: '\$id') String get id;@JsonKey(name: 'ticket_number') String get ticketNumber;@JsonKey(name: 'customer_id') String get customerId;@JsonKey(includeFromJson: false, includeToJson: false) Profile? get profile;@JsonKey(name: 'assigned_technician_id') String? get assignedTechnicianId;@JsonKey(includeFromJson: false, includeToJson: false) Profile? get technicianProfile;@JsonKey(name: 'assigned_by_admin_id') String? get assignedByAdminId;@JsonKey(name: 'status') TicketStatus get status;@JsonKey(name: 'priority') TicketPriority get priority;@JsonKey(name: 'issue_description') String get issueDescription;@JsonKey(name: 'location') String get location;@JsonKey(name: 'scheduled_date') DateTime? get scheduledDate;@JsonKey(name: '\$createdAt') DateTime get createdAt;@JsonKey(name: '\$updatedAt') DateTime get updatedAt;@JsonKey(name: 'media') List<String> get media;@JsonKey(includeFromJson: false, includeToJson: false) List<Uint8List>? get images;
/// Create a copy of CustomerTicket
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerTicketCopyWith<CustomerTicket> get copyWith => _$CustomerTicketCopyWithImpl<CustomerTicket>(this as CustomerTicket, _$identity);

  /// Serializes this CustomerTicket to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerTicket&&(identical(other.id, id) || other.id == id)&&(identical(other.ticketNumber, ticketNumber) || other.ticketNumber == ticketNumber)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.assignedTechnicianId, assignedTechnicianId) || other.assignedTechnicianId == assignedTechnicianId)&&(identical(other.technicianProfile, technicianProfile) || other.technicianProfile == technicianProfile)&&(identical(other.assignedByAdminId, assignedByAdminId) || other.assignedByAdminId == assignedByAdminId)&&(identical(other.status, status) || other.status == status)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.issueDescription, issueDescription) || other.issueDescription == issueDescription)&&(identical(other.location, location) || other.location == location)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.media, media)&&const DeepCollectionEquality().equals(other.images, images));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,ticketNumber,customerId,profile,assignedTechnicianId,technicianProfile,assignedByAdminId,status,priority,issueDescription,location,scheduledDate,createdAt,updatedAt,const DeepCollectionEquality().hash(media),const DeepCollectionEquality().hash(images));

@override
String toString() {
  return 'CustomerTicket(id: $id, ticketNumber: $ticketNumber, customerId: $customerId, profile: $profile, assignedTechnicianId: $assignedTechnicianId, technicianProfile: $technicianProfile, assignedByAdminId: $assignedByAdminId, status: $status, priority: $priority, issueDescription: $issueDescription, location: $location, scheduledDate: $scheduledDate, createdAt: $createdAt, updatedAt: $updatedAt, media: $media, images: $images)';
}


}

/// @nodoc
abstract mixin class $CustomerTicketCopyWith<$Res>  {
  factory $CustomerTicketCopyWith(CustomerTicket value, $Res Function(CustomerTicket) _then) = _$CustomerTicketCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '\$id') String id,@JsonKey(name: 'ticket_number') String ticketNumber,@JsonKey(name: 'customer_id') String customerId,@JsonKey(includeFromJson: false, includeToJson: false) Profile? profile,@JsonKey(name: 'assigned_technician_id') String? assignedTechnicianId,@JsonKey(includeFromJson: false, includeToJson: false) Profile? technicianProfile,@JsonKey(name: 'assigned_by_admin_id') String? assignedByAdminId,@JsonKey(name: 'status') TicketStatus status,@JsonKey(name: 'priority') TicketPriority priority,@JsonKey(name: 'issue_description') String issueDescription,@JsonKey(name: 'location') String location,@JsonKey(name: 'scheduled_date') DateTime? scheduledDate,@JsonKey(name: '\$createdAt') DateTime createdAt,@JsonKey(name: '\$updatedAt') DateTime updatedAt,@JsonKey(name: 'media') List<String> media,@JsonKey(includeFromJson: false, includeToJson: false) List<Uint8List>? images
});


$ProfileCopyWith<$Res>? get profile;$ProfileCopyWith<$Res>? get technicianProfile;

}
/// @nodoc
class _$CustomerTicketCopyWithImpl<$Res>
    implements $CustomerTicketCopyWith<$Res> {
  _$CustomerTicketCopyWithImpl(this._self, this._then);

  final CustomerTicket _self;
  final $Res Function(CustomerTicket) _then;

/// Create a copy of CustomerTicket
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ticketNumber = null,Object? customerId = null,Object? profile = freezed,Object? assignedTechnicianId = freezed,Object? technicianProfile = freezed,Object? assignedByAdminId = freezed,Object? status = null,Object? priority = null,Object? issueDescription = null,Object? location = null,Object? scheduledDate = freezed,Object? createdAt = null,Object? updatedAt = null,Object? media = null,Object? images = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ticketNumber: null == ticketNumber ? _self.ticketNumber : ticketNumber // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile?,assignedTechnicianId: freezed == assignedTechnicianId ? _self.assignedTechnicianId : assignedTechnicianId // ignore: cast_nullable_to_non_nullable
as String?,technicianProfile: freezed == technicianProfile ? _self.technicianProfile : technicianProfile // ignore: cast_nullable_to_non_nullable
as Profile?,assignedByAdminId: freezed == assignedByAdminId ? _self.assignedByAdminId : assignedByAdminId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TicketStatus,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TicketPriority,issueDescription: null == issueDescription ? _self.issueDescription : issueDescription // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,scheduledDate: freezed == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<String>,images: freezed == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<Uint8List>?,
  ));
}
/// Create a copy of CustomerTicket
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
}/// Create a copy of CustomerTicket
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res>? get technicianProfile {
    if (_self.technicianProfile == null) {
    return null;
  }

  return $ProfileCopyWith<$Res>(_self.technicianProfile!, (value) {
    return _then(_self.copyWith(technicianProfile: value));
  });
}
}


/// Adds pattern-matching-related methods to [CustomerTicket].
extension CustomerTicketPatterns on CustomerTicket {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerTicket value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerTicket() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerTicket value)  $default,){
final _that = this;
switch (_that) {
case _CustomerTicket():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerTicket value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerTicket() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'ticket_number')  String ticketNumber, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(includeFromJson: false, includeToJson: false)  Profile? profile, @JsonKey(name: 'assigned_technician_id')  String? assignedTechnicianId, @JsonKey(includeFromJson: false, includeToJson: false)  Profile? technicianProfile, @JsonKey(name: 'assigned_by_admin_id')  String? assignedByAdminId, @JsonKey(name: 'status')  TicketStatus status, @JsonKey(name: 'priority')  TicketPriority priority, @JsonKey(name: 'issue_description')  String issueDescription, @JsonKey(name: 'location')  String location, @JsonKey(name: 'scheduled_date')  DateTime? scheduledDate, @JsonKey(name: '\$createdAt')  DateTime createdAt, @JsonKey(name: '\$updatedAt')  DateTime updatedAt, @JsonKey(name: 'media')  List<String> media, @JsonKey(includeFromJson: false, includeToJson: false)  List<Uint8List>? images)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerTicket() when $default != null:
return $default(_that.id,_that.ticketNumber,_that.customerId,_that.profile,_that.assignedTechnicianId,_that.technicianProfile,_that.assignedByAdminId,_that.status,_that.priority,_that.issueDescription,_that.location,_that.scheduledDate,_that.createdAt,_that.updatedAt,_that.media,_that.images);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'ticket_number')  String ticketNumber, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(includeFromJson: false, includeToJson: false)  Profile? profile, @JsonKey(name: 'assigned_technician_id')  String? assignedTechnicianId, @JsonKey(includeFromJson: false, includeToJson: false)  Profile? technicianProfile, @JsonKey(name: 'assigned_by_admin_id')  String? assignedByAdminId, @JsonKey(name: 'status')  TicketStatus status, @JsonKey(name: 'priority')  TicketPriority priority, @JsonKey(name: 'issue_description')  String issueDescription, @JsonKey(name: 'location')  String location, @JsonKey(name: 'scheduled_date')  DateTime? scheduledDate, @JsonKey(name: '\$createdAt')  DateTime createdAt, @JsonKey(name: '\$updatedAt')  DateTime updatedAt, @JsonKey(name: 'media')  List<String> media, @JsonKey(includeFromJson: false, includeToJson: false)  List<Uint8List>? images)  $default,) {final _that = this;
switch (_that) {
case _CustomerTicket():
return $default(_that.id,_that.ticketNumber,_that.customerId,_that.profile,_that.assignedTechnicianId,_that.technicianProfile,_that.assignedByAdminId,_that.status,_that.priority,_that.issueDescription,_that.location,_that.scheduledDate,_that.createdAt,_that.updatedAt,_that.media,_that.images);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '\$id')  String id, @JsonKey(name: 'ticket_number')  String ticketNumber, @JsonKey(name: 'customer_id')  String customerId, @JsonKey(includeFromJson: false, includeToJson: false)  Profile? profile, @JsonKey(name: 'assigned_technician_id')  String? assignedTechnicianId, @JsonKey(includeFromJson: false, includeToJson: false)  Profile? technicianProfile, @JsonKey(name: 'assigned_by_admin_id')  String? assignedByAdminId, @JsonKey(name: 'status')  TicketStatus status, @JsonKey(name: 'priority')  TicketPriority priority, @JsonKey(name: 'issue_description')  String issueDescription, @JsonKey(name: 'location')  String location, @JsonKey(name: 'scheduled_date')  DateTime? scheduledDate, @JsonKey(name: '\$createdAt')  DateTime createdAt, @JsonKey(name: '\$updatedAt')  DateTime updatedAt, @JsonKey(name: 'media')  List<String> media, @JsonKey(includeFromJson: false, includeToJson: false)  List<Uint8List>? images)?  $default,) {final _that = this;
switch (_that) {
case _CustomerTicket() when $default != null:
return $default(_that.id,_that.ticketNumber,_that.customerId,_that.profile,_that.assignedTechnicianId,_that.technicianProfile,_that.assignedByAdminId,_that.status,_that.priority,_that.issueDescription,_that.location,_that.scheduledDate,_that.createdAt,_that.updatedAt,_that.media,_that.images);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CustomerTicket implements CustomerTicket {
  const _CustomerTicket({@JsonKey(name: '\$id') required this.id, @JsonKey(name: 'ticket_number') required this.ticketNumber, @JsonKey(name: 'customer_id') required this.customerId, @JsonKey(includeFromJson: false, includeToJson: false) this.profile, @JsonKey(name: 'assigned_technician_id') this.assignedTechnicianId, @JsonKey(includeFromJson: false, includeToJson: false) this.technicianProfile, @JsonKey(name: 'assigned_by_admin_id') this.assignedByAdminId, @JsonKey(name: 'status') required this.status, @JsonKey(name: 'priority') required this.priority, @JsonKey(name: 'issue_description') required this.issueDescription, @JsonKey(name: 'location') required this.location, @JsonKey(name: 'scheduled_date') this.scheduledDate, @JsonKey(name: '\$createdAt') required this.createdAt, @JsonKey(name: '\$updatedAt') required this.updatedAt, @JsonKey(name: 'media') required final  List<String> media, @JsonKey(includeFromJson: false, includeToJson: false) final  List<Uint8List>? images}): _media = media,_images = images;
  factory _CustomerTicket.fromJson(Map<String, dynamic> json) => _$CustomerTicketFromJson(json);

@override@JsonKey(name: '\$id') final  String id;
@override@JsonKey(name: 'ticket_number') final  String ticketNumber;
@override@JsonKey(name: 'customer_id') final  String customerId;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  Profile? profile;
@override@JsonKey(name: 'assigned_technician_id') final  String? assignedTechnicianId;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  Profile? technicianProfile;
@override@JsonKey(name: 'assigned_by_admin_id') final  String? assignedByAdminId;
@override@JsonKey(name: 'status') final  TicketStatus status;
@override@JsonKey(name: 'priority') final  TicketPriority priority;
@override@JsonKey(name: 'issue_description') final  String issueDescription;
@override@JsonKey(name: 'location') final  String location;
@override@JsonKey(name: 'scheduled_date') final  DateTime? scheduledDate;
@override@JsonKey(name: '\$createdAt') final  DateTime createdAt;
@override@JsonKey(name: '\$updatedAt') final  DateTime updatedAt;
 final  List<String> _media;
@override@JsonKey(name: 'media') List<String> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}

 final  List<Uint8List>? _images;
@override@JsonKey(includeFromJson: false, includeToJson: false) List<Uint8List>? get images {
  final value = _images;
  if (value == null) return null;
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of CustomerTicket
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerTicketCopyWith<_CustomerTicket> get copyWith => __$CustomerTicketCopyWithImpl<_CustomerTicket>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CustomerTicketToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerTicket&&(identical(other.id, id) || other.id == id)&&(identical(other.ticketNumber, ticketNumber) || other.ticketNumber == ticketNumber)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.assignedTechnicianId, assignedTechnicianId) || other.assignedTechnicianId == assignedTechnicianId)&&(identical(other.technicianProfile, technicianProfile) || other.technicianProfile == technicianProfile)&&(identical(other.assignedByAdminId, assignedByAdminId) || other.assignedByAdminId == assignedByAdminId)&&(identical(other.status, status) || other.status == status)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.issueDescription, issueDescription) || other.issueDescription == issueDescription)&&(identical(other.location, location) || other.location == location)&&(identical(other.scheduledDate, scheduledDate) || other.scheduledDate == scheduledDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other._media, _media)&&const DeepCollectionEquality().equals(other._images, _images));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,ticketNumber,customerId,profile,assignedTechnicianId,technicianProfile,assignedByAdminId,status,priority,issueDescription,location,scheduledDate,createdAt,updatedAt,const DeepCollectionEquality().hash(_media),const DeepCollectionEquality().hash(_images));

@override
String toString() {
  return 'CustomerTicket(id: $id, ticketNumber: $ticketNumber, customerId: $customerId, profile: $profile, assignedTechnicianId: $assignedTechnicianId, technicianProfile: $technicianProfile, assignedByAdminId: $assignedByAdminId, status: $status, priority: $priority, issueDescription: $issueDescription, location: $location, scheduledDate: $scheduledDate, createdAt: $createdAt, updatedAt: $updatedAt, media: $media, images: $images)';
}


}

/// @nodoc
abstract mixin class _$CustomerTicketCopyWith<$Res> implements $CustomerTicketCopyWith<$Res> {
  factory _$CustomerTicketCopyWith(_CustomerTicket value, $Res Function(_CustomerTicket) _then) = __$CustomerTicketCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '\$id') String id,@JsonKey(name: 'ticket_number') String ticketNumber,@JsonKey(name: 'customer_id') String customerId,@JsonKey(includeFromJson: false, includeToJson: false) Profile? profile,@JsonKey(name: 'assigned_technician_id') String? assignedTechnicianId,@JsonKey(includeFromJson: false, includeToJson: false) Profile? technicianProfile,@JsonKey(name: 'assigned_by_admin_id') String? assignedByAdminId,@JsonKey(name: 'status') TicketStatus status,@JsonKey(name: 'priority') TicketPriority priority,@JsonKey(name: 'issue_description') String issueDescription,@JsonKey(name: 'location') String location,@JsonKey(name: 'scheduled_date') DateTime? scheduledDate,@JsonKey(name: '\$createdAt') DateTime createdAt,@JsonKey(name: '\$updatedAt') DateTime updatedAt,@JsonKey(name: 'media') List<String> media,@JsonKey(includeFromJson: false, includeToJson: false) List<Uint8List>? images
});


@override $ProfileCopyWith<$Res>? get profile;@override $ProfileCopyWith<$Res>? get technicianProfile;

}
/// @nodoc
class __$CustomerTicketCopyWithImpl<$Res>
    implements _$CustomerTicketCopyWith<$Res> {
  __$CustomerTicketCopyWithImpl(this._self, this._then);

  final _CustomerTicket _self;
  final $Res Function(_CustomerTicket) _then;

/// Create a copy of CustomerTicket
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ticketNumber = null,Object? customerId = null,Object? profile = freezed,Object? assignedTechnicianId = freezed,Object? technicianProfile = freezed,Object? assignedByAdminId = freezed,Object? status = null,Object? priority = null,Object? issueDescription = null,Object? location = null,Object? scheduledDate = freezed,Object? createdAt = null,Object? updatedAt = null,Object? media = null,Object? images = freezed,}) {
  return _then(_CustomerTicket(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ticketNumber: null == ticketNumber ? _self.ticketNumber : ticketNumber // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as String,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Profile?,assignedTechnicianId: freezed == assignedTechnicianId ? _self.assignedTechnicianId : assignedTechnicianId // ignore: cast_nullable_to_non_nullable
as String?,technicianProfile: freezed == technicianProfile ? _self.technicianProfile : technicianProfile // ignore: cast_nullable_to_non_nullable
as Profile?,assignedByAdminId: freezed == assignedByAdminId ? _self.assignedByAdminId : assignedByAdminId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TicketStatus,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as TicketPriority,issueDescription: null == issueDescription ? _self.issueDescription : issueDescription // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,scheduledDate: freezed == scheduledDate ? _self.scheduledDate : scheduledDate // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<String>,images: freezed == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<Uint8List>?,
  ));
}

/// Create a copy of CustomerTicket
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
}/// Create a copy of CustomerTicket
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileCopyWith<$Res>? get technicianProfile {
    if (_self.technicianProfile == null) {
    return null;
  }

  return $ProfileCopyWith<$Res>(_self.technicianProfile!, (value) {
    return _then(_self.copyWith(technicianProfile: value));
  });
}
}

// dart format on
