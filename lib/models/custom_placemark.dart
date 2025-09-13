import 'package:freezed_annotation/freezed_annotation.dart';

part 'custom_placemark.freezed.dart';
part 'custom_placemark.g.dart';

/// Custom Placemark model that extends the geocoding package with coordinates
@freezed
abstract class CustomPlacemark with _$CustomPlacemark {
  const factory CustomPlacemark({
    String? name,
    String? street,
    String? isoCountryCode,
    String? country,
    String? postalCode,
    String? administrativeArea,
    String? subAdministrativeArea,
    String? locality,
    String? subLocality,
    String? thoroughfare,
    String? subThoroughfare,
    @JsonKey(name: 'latitude') double? latitude,
    @JsonKey(name: 'longitude') double? longitude,
  }) = _CustomPlacemark;

  factory CustomPlacemark.fromJson(Map<String, dynamic> json) =>
      _$CustomPlacemarkFromJson(json);

  /// Creates a CustomPlacemark from the geocoding package Placemark
  factory CustomPlacemark.fromGeocodingPlacemark(
    dynamic geocodingPlacemark, {
    double? latitude,
    double? longitude,
  }) {
    return CustomPlacemark(
      name: geocodingPlacemark.name,
      street: geocodingPlacemark.street,
      isoCountryCode: geocodingPlacemark.isoCountryCode,
      country: geocodingPlacemark.country,
      postalCode: geocodingPlacemark.postalCode,
      administrativeArea: geocodingPlacemark.administrativeArea,
      subAdministrativeArea: geocodingPlacemark.subAdministrativeArea,
      locality: geocodingPlacemark.locality,
      subLocality: geocodingPlacemark.subLocality,
      thoroughfare: geocodingPlacemark.thoroughfare,
      subThoroughfare: geocodingPlacemark.subThoroughfare,
      latitude: latitude,
      longitude: longitude,
    );
  }
}

/// Extension methods for the geocoding Placemark
extension PlacemarkExtension on dynamic {
  /// Converts to our custom Placemark with coordinates
  CustomPlacemark toCustomPlacemark({double? latitude, double? longitude}) {
    return CustomPlacemark.fromGeocodingPlacemark(
      this,
      latitude: latitude,
      longitude: longitude,
    );
  }
}
