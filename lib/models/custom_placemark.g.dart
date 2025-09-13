// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'custom_placemark.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CustomPlacemark _$CustomPlacemarkFromJson(Map<String, dynamic> json) =>
    _CustomPlacemark(
      name: json['name'] as String?,
      street: json['street'] as String?,
      isoCountryCode: json['isoCountryCode'] as String?,
      country: json['country'] as String?,
      postalCode: json['postalCode'] as String?,
      administrativeArea: json['administrativeArea'] as String?,
      subAdministrativeArea: json['subAdministrativeArea'] as String?,
      locality: json['locality'] as String?,
      subLocality: json['subLocality'] as String?,
      thoroughfare: json['thoroughfare'] as String?,
      subThoroughfare: json['subThoroughfare'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$CustomPlacemarkToJson(_CustomPlacemark instance) =>
    <String, dynamic>{
      'name': ?instance.name,
      'street': ?instance.street,
      'isoCountryCode': ?instance.isoCountryCode,
      'country': ?instance.country,
      'postalCode': ?instance.postalCode,
      'administrativeArea': ?instance.administrativeArea,
      'subAdministrativeArea': ?instance.subAdministrativeArea,
      'locality': ?instance.locality,
      'subLocality': ?instance.subLocality,
      'thoroughfare': ?instance.thoroughfare,
      'subThoroughfare': ?instance.subThoroughfare,
      'latitude': ?instance.latitude,
      'longitude': ?instance.longitude,
    };
