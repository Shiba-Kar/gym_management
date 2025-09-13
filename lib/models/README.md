# CustomPlacemark Model

This is an enhanced version of the standard Placemark model that includes **latitude and longitude coordinates** along with all the standard address information.

## Features

### ✅ **Enhanced Properties**
- **Coordinates**: `latitude` and `longitude` (double values)
- **Address Fields**: All standard Placemark properties (name, street, city, state, country, etc.)
- **Type Safety**: Uses Freezed for immutability and code generation
- **JSON Support**: Full serialization/deserialization support

### ✅ **Conversion Methods**
- Convert from standard geocoding Placemark to CustomPlacemark
- Easy integration with existing geocoding packages
- Extension methods for seamless conversion

## Usage Examples

### 1. **Create CustomPlacemark with Coordinates**

```dart
final placemark = CustomPlacemark(
  name: 'Empower Fitness Gym',
  street: '123 Main Street',
  locality: 'New York',
  administrativeArea: 'NY',
  country: 'USA',
  latitude: 40.7128,
  longitude: -74.0060,
);
```

### 2. **Convert from Geocoding Package**

```dart
import 'package:geocoding/geocoding.dart';

// Get placemarks from coordinates
final List<dynamic> placemarks = await placemarkFromCoordinates(lat, lng);

// Convert to CustomPlacemark with coordinates
final customPlacemarks = placemarks.map((placemark) => 
  CustomPlacemark.fromGeocodingPlacemark(
    placemark,
    latitude: lat,
    longitude: lng,
  )
).toList();
```

### 3. **Use Extension Methods**

```dart
// Using the extension method
final customPlacemark = geocodingPlacemark.toCustomPlacemark(
  latitude: 40.7128,
  longitude: -74.0060,
);
```

### 4. **JSON Serialization**

```dart
// Convert to JSON
final json = placemark.toJson();

// Create from JSON
final placemark = CustomPlacemark.fromJson(json);
```

## GeocodingService

The `GeocodingService` provides utility methods for working with coordinates:

### **Reverse Geocoding** (Coordinates → Address)
```dart
final placemarks = await GeocodingService.getPlacemarksFromCoordinates(
  40.7128,  // latitude
  -74.0060, // longitude
);
```

### **Forward Geocoding** (Address → Coordinates)
```dart
final placemarks = await GeocodingService.getPlacemarksFromAddress(
  '123 Main Street, New York, NY',
);
```

### **Address Formatting**
```dart
final formattedAddress = await GeocodingService.getFormattedAddress(
  40.7128,  // latitude
  -74.0060, // longitude
);
// Returns: "123 Main Street, New York, NY, USA"
```

### **Distance Calculation**
```dart
final distance = GeocodingService.calculateDistance(
  40.7128, -74.0060, // NYC coordinates
  34.0522, -118.2437, // LA coordinates
);
// Returns distance in kilometers
```

## Model Structure

```dart
@freezed
abstract class CustomPlacemark with _$CustomPlacemark {
  const factory CustomPlacemark({
    // Standard address fields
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
    
    // Enhanced coordinates
    @JsonKey(name: 'latitude') double? latitude,
    @JsonKey(name: 'longitude') double? longitude,
  }) = _CustomPlacemark;
}
```

## Integration with Existing Code

### **Replace Standard Placemark**
```dart
// Before
import 'package:geocoding/geocoding.dart';
Placemark placemark;

// After
import '../models/custom_placemark.dart';
CustomPlacemark placemark;
```

### **Database Storage**
```dart
// Store coordinates with address data
final placemarkData = {
  'name': placemark.name,
  'street': placemark.street,
  'city': placemark.locality,
  'state': placemark.administrativeArea,
  'country': placemark.country,
  'latitude': placemark.latitude,
  'longitude': placemark.longitude,
};
```

## Benefits

1. **📍 Coordinates**: Access to precise location data
2. **🔄 Compatibility**: Easy conversion from standard Placemark
3. **📱 Mobile Ready**: Perfect for location-based features
4. **🗄️ Database Friendly**: Full JSON serialization support
5. **🔒 Type Safe**: Freezed ensures immutability and type safety
6. **📏 Distance Calculations**: Built-in geographic utilities

## Use Cases

- **Gym Location Management**: Store gym locations with coordinates
- **Service Area Mapping**: Define technician service areas
- **Distance Calculations**: Find nearest gyms or technicians
- **Address Validation**: Verify addresses with coordinate data
- **Map Integration**: Display locations on maps
- **Proximity Search**: Find services within a certain radius

## Dependencies

- `freezed_annotation`: For code generation
- `json_annotation`: For JSON serialization
- `geocoding`: For geocoding operations

## Code Generation

After making changes to the model, run:
```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

This will generate the necessary `.freezed.dart` and `.g.dart` files.
