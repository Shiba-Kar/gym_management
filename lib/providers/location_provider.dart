import 'package:geocoding/geocoding.dart' hide Placemark;
import 'package:gym_management/config/utils.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../services/location_service.dart';
import '../models/custom_placemark.dart';

part 'location_provider.g.dart';

@Riverpod(keepAlive: true)
class Location extends _$Location {
  late LocationService _locationService;

  @override
  Future<CustomPlacemark> build() async {
    _locationService = LocationService();
    return await _init();
  }

  Future<CustomPlacemark> _init() async {
    try {
      // Initialize location service and automatically fetch location if permission granted
      final success = await _locationService.init();

      if (success) {
        Utils.debLog('Location service initialized successfully');
        // Location is automatically fetched during init if permission granted
        return await _locationService.getPlacemark();
      } else {
        Utils.debLog(
          'Location service initialization failed - no permission or service disabled',
        );
        return const CustomPlacemark();
      }
    } catch (e) {
      Utils.debLog('Error initializing location service: $e');
      return const CustomPlacemark();
    }
  }

  /// Refresh the current location and placemark
  Future<void> refresh() async {
    state = const AsyncLoading();
    try {
      final newPlacemark = await _locationService.refreshLocation();
      state = AsyncData(newPlacemark);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }

  /// Get placemark from specific coordinates
  Future<CustomPlacemark> getPlacemarkFromCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      final List<dynamic> placemarks = await placemarkFromCoordinates(
        latitude,
        longitude,
      );

      if (placemarks.isNotEmpty) {
        return CustomPlacemark.fromGeocodingPlacemark(
          placemarks.first,
          latitude: latitude,
          longitude: longitude,
        );
      }

      throw Exception('No placemark found for coordinates');
    } catch (e) {
      Utils.debLog('Error getting placemark from coordinates: $e');
      rethrow;
    }
  }

  /// Get current coordinates
  Future<Map<String, double>?> getCurrentCoordinates() async {
    try {
      return await _locationService.getCurrentCoordinates();
    } catch (e) {
      Utils.debLog('Error getting current coordinates: $e');
      return null;
    }
  }

  /// Check if location has valid coordinates
  bool hasValidCoordinates() {
    final placemark = state.value;
    if (placemark == null) return false;

    return placemark.latitude != null &&
        placemark.longitude != null &&
        placemark.latitude != 0.0 &&
        placemark.longitude != 0.0;
  }

  /// Request location permission and initialize
  Future<bool> requestPermission() async {
    try {
      final success = await _locationService.init();
      if (success) {
        // Refresh state with new location data
        await refresh();
      }
      return success;
    } catch (e) {
      Utils.debLog('Error requesting location permission: $e');
      return false;
    }
  }
}
