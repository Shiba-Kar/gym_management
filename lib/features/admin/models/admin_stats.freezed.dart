// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdminStats {

@JsonKey(name: 'total_tickets') int get totalTickets;@JsonKey(name: 'open_tickets') int get openTickets;@JsonKey(name: 'completed_tickets') int get completedTickets;@JsonKey(name: 'total_customers') int get totalCustomers;@JsonKey(name: 'total_technicians') int get totalTechnicians;@JsonKey(name: 'total_revenue') double get totalRevenue;@JsonKey(name: 'monthly_revenue') double get monthlyRevenue;@JsonKey(name: 'active_sessions') int get activeSessions;
/// Create a copy of AdminStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminStatsCopyWith<AdminStats> get copyWith => _$AdminStatsCopyWithImpl<AdminStats>(this as AdminStats, _$identity);

  /// Serializes this AdminStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminStats&&(identical(other.totalTickets, totalTickets) || other.totalTickets == totalTickets)&&(identical(other.openTickets, openTickets) || other.openTickets == openTickets)&&(identical(other.completedTickets, completedTickets) || other.completedTickets == completedTickets)&&(identical(other.totalCustomers, totalCustomers) || other.totalCustomers == totalCustomers)&&(identical(other.totalTechnicians, totalTechnicians) || other.totalTechnicians == totalTechnicians)&&(identical(other.totalRevenue, totalRevenue) || other.totalRevenue == totalRevenue)&&(identical(other.monthlyRevenue, monthlyRevenue) || other.monthlyRevenue == monthlyRevenue)&&(identical(other.activeSessions, activeSessions) || other.activeSessions == activeSessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalTickets,openTickets,completedTickets,totalCustomers,totalTechnicians,totalRevenue,monthlyRevenue,activeSessions);

@override
String toString() {
  return 'AdminStats(totalTickets: $totalTickets, openTickets: $openTickets, completedTickets: $completedTickets, totalCustomers: $totalCustomers, totalTechnicians: $totalTechnicians, totalRevenue: $totalRevenue, monthlyRevenue: $monthlyRevenue, activeSessions: $activeSessions)';
}


}

/// @nodoc
abstract mixin class $AdminStatsCopyWith<$Res>  {
  factory $AdminStatsCopyWith(AdminStats value, $Res Function(AdminStats) _then) = _$AdminStatsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'total_tickets') int totalTickets,@JsonKey(name: 'open_tickets') int openTickets,@JsonKey(name: 'completed_tickets') int completedTickets,@JsonKey(name: 'total_customers') int totalCustomers,@JsonKey(name: 'total_technicians') int totalTechnicians,@JsonKey(name: 'total_revenue') double totalRevenue,@JsonKey(name: 'monthly_revenue') double monthlyRevenue,@JsonKey(name: 'active_sessions') int activeSessions
});




}
/// @nodoc
class _$AdminStatsCopyWithImpl<$Res>
    implements $AdminStatsCopyWith<$Res> {
  _$AdminStatsCopyWithImpl(this._self, this._then);

  final AdminStats _self;
  final $Res Function(AdminStats) _then;

/// Create a copy of AdminStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalTickets = null,Object? openTickets = null,Object? completedTickets = null,Object? totalCustomers = null,Object? totalTechnicians = null,Object? totalRevenue = null,Object? monthlyRevenue = null,Object? activeSessions = null,}) {
  return _then(_self.copyWith(
totalTickets: null == totalTickets ? _self.totalTickets : totalTickets // ignore: cast_nullable_to_non_nullable
as int,openTickets: null == openTickets ? _self.openTickets : openTickets // ignore: cast_nullable_to_non_nullable
as int,completedTickets: null == completedTickets ? _self.completedTickets : completedTickets // ignore: cast_nullable_to_non_nullable
as int,totalCustomers: null == totalCustomers ? _self.totalCustomers : totalCustomers // ignore: cast_nullable_to_non_nullable
as int,totalTechnicians: null == totalTechnicians ? _self.totalTechnicians : totalTechnicians // ignore: cast_nullable_to_non_nullable
as int,totalRevenue: null == totalRevenue ? _self.totalRevenue : totalRevenue // ignore: cast_nullable_to_non_nullable
as double,monthlyRevenue: null == monthlyRevenue ? _self.monthlyRevenue : monthlyRevenue // ignore: cast_nullable_to_non_nullable
as double,activeSessions: null == activeSessions ? _self.activeSessions : activeSessions // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminStats].
extension AdminStatsPatterns on AdminStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminStats value)  $default,){
final _that = this;
switch (_that) {
case _AdminStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminStats value)?  $default,){
final _that = this;
switch (_that) {
case _AdminStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_tickets')  int totalTickets, @JsonKey(name: 'open_tickets')  int openTickets, @JsonKey(name: 'completed_tickets')  int completedTickets, @JsonKey(name: 'total_customers')  int totalCustomers, @JsonKey(name: 'total_technicians')  int totalTechnicians, @JsonKey(name: 'total_revenue')  double totalRevenue, @JsonKey(name: 'monthly_revenue')  double monthlyRevenue, @JsonKey(name: 'active_sessions')  int activeSessions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminStats() when $default != null:
return $default(_that.totalTickets,_that.openTickets,_that.completedTickets,_that.totalCustomers,_that.totalTechnicians,_that.totalRevenue,_that.monthlyRevenue,_that.activeSessions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'total_tickets')  int totalTickets, @JsonKey(name: 'open_tickets')  int openTickets, @JsonKey(name: 'completed_tickets')  int completedTickets, @JsonKey(name: 'total_customers')  int totalCustomers, @JsonKey(name: 'total_technicians')  int totalTechnicians, @JsonKey(name: 'total_revenue')  double totalRevenue, @JsonKey(name: 'monthly_revenue')  double monthlyRevenue, @JsonKey(name: 'active_sessions')  int activeSessions)  $default,) {final _that = this;
switch (_that) {
case _AdminStats():
return $default(_that.totalTickets,_that.openTickets,_that.completedTickets,_that.totalCustomers,_that.totalTechnicians,_that.totalRevenue,_that.monthlyRevenue,_that.activeSessions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'total_tickets')  int totalTickets, @JsonKey(name: 'open_tickets')  int openTickets, @JsonKey(name: 'completed_tickets')  int completedTickets, @JsonKey(name: 'total_customers')  int totalCustomers, @JsonKey(name: 'total_technicians')  int totalTechnicians, @JsonKey(name: 'total_revenue')  double totalRevenue, @JsonKey(name: 'monthly_revenue')  double monthlyRevenue, @JsonKey(name: 'active_sessions')  int activeSessions)?  $default,) {final _that = this;
switch (_that) {
case _AdminStats() when $default != null:
return $default(_that.totalTickets,_that.openTickets,_that.completedTickets,_that.totalCustomers,_that.totalTechnicians,_that.totalRevenue,_that.monthlyRevenue,_that.activeSessions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminStats implements AdminStats {
  const _AdminStats({@JsonKey(name: 'total_tickets') this.totalTickets = 0, @JsonKey(name: 'open_tickets') this.openTickets = 0, @JsonKey(name: 'completed_tickets') this.completedTickets = 0, @JsonKey(name: 'total_customers') this.totalCustomers = 0, @JsonKey(name: 'total_technicians') this.totalTechnicians = 0, @JsonKey(name: 'total_revenue') this.totalRevenue = 0.0, @JsonKey(name: 'monthly_revenue') this.monthlyRevenue = 0.0, @JsonKey(name: 'active_sessions') this.activeSessions = 0});
  factory _AdminStats.fromJson(Map<String, dynamic> json) => _$AdminStatsFromJson(json);

@override@JsonKey(name: 'total_tickets') final  int totalTickets;
@override@JsonKey(name: 'open_tickets') final  int openTickets;
@override@JsonKey(name: 'completed_tickets') final  int completedTickets;
@override@JsonKey(name: 'total_customers') final  int totalCustomers;
@override@JsonKey(name: 'total_technicians') final  int totalTechnicians;
@override@JsonKey(name: 'total_revenue') final  double totalRevenue;
@override@JsonKey(name: 'monthly_revenue') final  double monthlyRevenue;
@override@JsonKey(name: 'active_sessions') final  int activeSessions;

/// Create a copy of AdminStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminStatsCopyWith<_AdminStats> get copyWith => __$AdminStatsCopyWithImpl<_AdminStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminStatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminStats&&(identical(other.totalTickets, totalTickets) || other.totalTickets == totalTickets)&&(identical(other.openTickets, openTickets) || other.openTickets == openTickets)&&(identical(other.completedTickets, completedTickets) || other.completedTickets == completedTickets)&&(identical(other.totalCustomers, totalCustomers) || other.totalCustomers == totalCustomers)&&(identical(other.totalTechnicians, totalTechnicians) || other.totalTechnicians == totalTechnicians)&&(identical(other.totalRevenue, totalRevenue) || other.totalRevenue == totalRevenue)&&(identical(other.monthlyRevenue, monthlyRevenue) || other.monthlyRevenue == monthlyRevenue)&&(identical(other.activeSessions, activeSessions) || other.activeSessions == activeSessions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalTickets,openTickets,completedTickets,totalCustomers,totalTechnicians,totalRevenue,monthlyRevenue,activeSessions);

@override
String toString() {
  return 'AdminStats(totalTickets: $totalTickets, openTickets: $openTickets, completedTickets: $completedTickets, totalCustomers: $totalCustomers, totalTechnicians: $totalTechnicians, totalRevenue: $totalRevenue, monthlyRevenue: $monthlyRevenue, activeSessions: $activeSessions)';
}


}

/// @nodoc
abstract mixin class _$AdminStatsCopyWith<$Res> implements $AdminStatsCopyWith<$Res> {
  factory _$AdminStatsCopyWith(_AdminStats value, $Res Function(_AdminStats) _then) = __$AdminStatsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'total_tickets') int totalTickets,@JsonKey(name: 'open_tickets') int openTickets,@JsonKey(name: 'completed_tickets') int completedTickets,@JsonKey(name: 'total_customers') int totalCustomers,@JsonKey(name: 'total_technicians') int totalTechnicians,@JsonKey(name: 'total_revenue') double totalRevenue,@JsonKey(name: 'monthly_revenue') double monthlyRevenue,@JsonKey(name: 'active_sessions') int activeSessions
});




}
/// @nodoc
class __$AdminStatsCopyWithImpl<$Res>
    implements _$AdminStatsCopyWith<$Res> {
  __$AdminStatsCopyWithImpl(this._self, this._then);

  final _AdminStats _self;
  final $Res Function(_AdminStats) _then;

/// Create a copy of AdminStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalTickets = null,Object? openTickets = null,Object? completedTickets = null,Object? totalCustomers = null,Object? totalTechnicians = null,Object? totalRevenue = null,Object? monthlyRevenue = null,Object? activeSessions = null,}) {
  return _then(_AdminStats(
totalTickets: null == totalTickets ? _self.totalTickets : totalTickets // ignore: cast_nullable_to_non_nullable
as int,openTickets: null == openTickets ? _self.openTickets : openTickets // ignore: cast_nullable_to_non_nullable
as int,completedTickets: null == completedTickets ? _self.completedTickets : completedTickets // ignore: cast_nullable_to_non_nullable
as int,totalCustomers: null == totalCustomers ? _self.totalCustomers : totalCustomers // ignore: cast_nullable_to_non_nullable
as int,totalTechnicians: null == totalTechnicians ? _self.totalTechnicians : totalTechnicians // ignore: cast_nullable_to_non_nullable
as int,totalRevenue: null == totalRevenue ? _self.totalRevenue : totalRevenue // ignore: cast_nullable_to_non_nullable
as double,monthlyRevenue: null == monthlyRevenue ? _self.monthlyRevenue : monthlyRevenue // ignore: cast_nullable_to_non_nullable
as double,activeSessions: null == activeSessions ? _self.activeSessions : activeSessions // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
