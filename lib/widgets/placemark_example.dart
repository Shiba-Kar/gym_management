import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../models/custom_placemark.dart';
import '../services/geocoding_service.dart';

/// Example widget demonstrating the enhanced CustomPlacemark with coordinates
class PlacemarkExample extends HookConsumerWidget {
  const PlacemarkExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CustomPlacemark Example'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Example 1: Create CustomPlacemark with coordinates
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Example 1: CustomPlacemark with Coordinates',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildPlacemarkInfo(
                      CustomPlacemark(
                        name: 'Empower Fitness Gym',
                        street: '123 Main Street',
                        locality: 'New York',
                        administrativeArea: 'NY',
                        country: 'USA',
                        latitude: 40.7128,
                        longitude: -74.0060,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Example 2: Convert from geocoding package
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Example 2: Convert from Geocoding Package',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'This shows how to convert the original Placemark to our CustomPlacemark with coordinates.',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Example 3: Distance calculation
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Example 3: Distance Calculation',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Distance between NYC and LA: ${GeocodingService.calculateDistance(40.7128, -74.0060, 34.0522, -118.2437).toStringAsFixed(2)} km',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Example 4: Address formatting
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Example 4: Address Formatting',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Use GeocodingService.getFormattedAddress(lat, lng) to get readable addresses from coordinates.',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlacemarkInfo(CustomPlacemark placemark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (placemark.name != null) Text('Name: ${placemark.name}'),
        if (placemark.street != null) Text('Street: ${placemark.street}'),
        if (placemark.locality != null) Text('City: ${placemark.locality}'),
        if (placemark.administrativeArea != null)
          Text('State: ${placemark.administrativeArea}'),
        if (placemark.country != null) Text('Country: ${placemark.country}'),
        if (placemark.latitude != null)
          Text('Latitude: ${placemark.latitude!.toStringAsFixed(4)}'),
        if (placemark.longitude != null)
          Text('Longitude: ${placemark.longitude!.toStringAsFixed(4)}'),
      ],
    );
  }
}
