import 'package:geocoding/geocoding.dart' hide Placemark;
import 'package:geolocator/geolocator.dart';
import '../models/custom_placemark.dart';

class LocationService {
  LocationPermission? _permission;
  bool? _serviceEnabled;
  CustomPlacemark? _lastPlacemark;

  LocationService();

  /// Initialize location services and permissions
  Future<bool> init() async {
    try {
      // Check if location services are enabled
      _serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!_serviceEnabled!) {
        return false;
      }

      // Check current permission status
      _permission = await Geolocator.checkPermission();

      // Request permission if not granted
      if (_permission == LocationPermission.denied) {
        _permission = await Geolocator.requestPermission();
      }

      // Check if permission is permanently denied
      if (_permission == LocationPermission.deniedForever) {
        return false;
      }

      // If permission is granted, automatically fetch location
      if (_permission == LocationPermission.whileInUse ||
          _permission == LocationPermission.always) {
        await _fetchCurrentLocation();
        return true;
      }

      return false;
    } catch (e) {
      return false;
    }
  }

  /// Get current permission status
  LocationPermission? get permission => _permission;

  /// Check if location service is enabled
  bool? get serviceEnabled => _serviceEnabled;

  /// Check if we have location permission
  bool get hasPermission =>
      _permission == LocationPermission.whileInUse ||
      _permission == LocationPermission.always;

  /// Fetch current location and placemark
  Future<CustomPlacemark> _fetchCurrentLocation() async {
    try {
      var locationData = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );

      List<dynamic> placemarks = await placemarkFromCoordinates(
        locationData.latitude,
        locationData.longitude,
      );

      if (placemarks.isNotEmpty) {
        // Convert to CustomPlacemark with coordinates
        _lastPlacemark = CustomPlacemark.fromGeocodingPlacemark(
          placemarks.first,
          latitude: locationData.latitude,
          longitude: locationData.longitude,
        );
      } else {
        // Return CustomPlacemark with just coordinates if no placemark data
        _lastPlacemark = CustomPlacemark(
          latitude: locationData.latitude,
          longitude: locationData.longitude,
        );
      }

      return _lastPlacemark!;
    } catch (e) {
      // Return last known placemark or empty one
      return _lastPlacemark ?? const CustomPlacemark();
    }
  }

  /// Get the current placemark (cached or fetch new)
  Future<CustomPlacemark> getPlacemark() async {
    // If we have permission and no cached placemark, fetch it
    if (hasPermission && _lastPlacemark == null) {
      return await _fetchCurrentLocation();
    }

    // If we have a cached placemark, return it
    if (_lastPlacemark != null) {
      return _lastPlacemark!;
    }

    // If no permission, return empty placemark
    return const CustomPlacemark();
  }

  /// Force refresh of location data
  Future<CustomPlacemark> refreshLocation() async {
    if (hasPermission) {
      return await _fetchCurrentLocation();
    }
    return const CustomPlacemark();
  }

  /// Get current coordinates only
  Future<Map<String, double>?> getCurrentCoordinates() async {
    if (!hasPermission) return null;

    try {
      var locationData = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );

      return {
        'latitude': locationData.latitude,
        'longitude': locationData.longitude,
      };
    } catch (e) {
      return null;
    }
  }
}
