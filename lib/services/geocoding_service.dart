import 'dart:math';
import 'package:geocoding/geocoding.dart' hide Placemark;
import '../models/custom_placemark.dart';

/// Service for handling geocoding operations with enhanced CustomPlacemark support
class GeocodingService {
  /// Get placemarks from coordinates (reverse geocoding)
  static Future<List<CustomPlacemark>> getPlacemarksFromCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      final List<dynamic> placemarks = await placemarkFromCoordinates(
        latitude,
        longitude,
      );

      // Convert to our custom CustomPlacemark model with coordinates
      return placemarks
          .map(
            (placemark) => CustomPlacemark.fromGeocodingPlacemark(
              placemark,
              latitude: latitude,
              longitude: longitude,
            ),
          )
          .toList();
    } catch (e) {
      throw Exception('Failed to get placemarks from coordinates: $e');
    }
  }

  /// Get coordinates from address (forward geocoding)
  static Future<List<CustomPlacemark>> getPlacemarksFromAddress(
    String address,
  ) async {
    try {
      final List<Location> locations = await locationFromAddress(address);

      // Convert locations to our custom CustomPlacemark model
      return locations
          .map(
            (location) => CustomPlacemark(
              name: address,
              latitude: location.latitude,
              longitude: location.longitude,
            ),
          )
          .toList();
    } catch (e) {
      throw Exception('Failed to get coordinates from address: $e');
    }
  }

  /// Get a formatted address string from coordinates
  static Future<String> getFormattedAddress(
    double latitude,
    double longitude,
  ) async {
    try {
      final placemarks = await getPlacemarksFromCoordinates(
        latitude,
        longitude,
      );
      if (placemarks.isNotEmpty) {
        final placemark = placemarks.first;
        return _formatAddress(placemark);
      }
      return 'Unknown location';
    } catch (e) {
      return 'Error getting address';
    }
  }

  /// Format a CustomPlacemark into a readable address string
  static String _formatAddress(CustomPlacemark placemark) {
    final parts = <String>[];

    if (placemark.street?.isNotEmpty == true) {
      parts.add(placemark.street!);
    }
    if (placemark.locality?.isNotEmpty == true) {
      parts.add(placemark.locality!);
    }
    if (placemark.administrativeArea?.isNotEmpty == true) {
      parts.add(placemark.administrativeArea!);
    }
    if (placemark.country?.isNotEmpty == true) {
      parts.add(placemark.country!);
    }

    return parts.isEmpty ? 'Unknown location' : parts.join(', ');
  }

  /// Get distance between two coordinates in kilometers
  static double calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const double earthRadius = 6371; // Earth's radius in kilometers

    final double dLat = _degreesToRadians(lat2 - lat1);
    final double dLon = _degreesToRadians(lon2 - lon1);

    final double a =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(_degreesToRadians(lat1)) *
            cos(_degreesToRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    final double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadius * c;
  }

  /// Convert degrees to radians
  static double _degreesToRadians(double degrees) {
    return degrees * (pi / 180);
  }
}
