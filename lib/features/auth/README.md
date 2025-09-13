# Authentication Feature

This feature handles user authentication and registration for the Gym Management System.

## Features

### Customer Registration
- **Form Fields**: Name, Email, Phone, Address
- **Validation**: Required field validation, email format, phone number format
- **UI**: Modern Material 3 design with proper form validation
- **Backend**: Integrates with Appwrite for user creation and profile management

### User Types
- **Customer**: Regular users who can request gym equipment services
- **Technician**: Service providers who handle equipment repairs
- **Admin**: System administrators with full access

## Models

### CustomerRegisterBody
```dart
@freezed
abstract class CustomerRegisterBody with _$CustomerRegisterBody {
  const factory CustomerRegisterBody({
    required String name,
    required String email,
    required String phone,
    required String address,
    String? password,
    String? confirmPassword,
  }) = _CustomerRegisterBody;
}
```

### Profile
```dart
enum UserRole {
  @JsonValue('ADMIN') admin,
  @JsonValue('TECHNICIAN') technician,
  @JsonValue('CUSTOMER') customer,
}

enum UserStatus {
  @JsonValue('AVAILABLE') active,
  @JsonValue('BUSY') inactive,
  @JsonValue('DEACTIVATED') suspended,
  @JsonValue('OFFLINE') pending,
}
```

## Services

### AuthService
- `registerCustomer()`: Creates new customer accounts
- `getUser()`: Retrieves current user information
- `getProfile()`: Gets user profile from database
- `loginWithGoogle()`: OAuth authentication
- `logout()`: User logout

## Providers

### AuthProvider
- Manages authentication state using Riverpod
- Handles user registration, login, and logout
- Provides reactive authentication state

## Views

### RegisterView
- Customer registration form with validation
- Uses FormBuilder for form management
- Material 3 design with proper error handling
- Responsive layout with proper spacing

## Usage

### Registering a New Customer
```dart
// In your widget
final customerData = CustomerRegisterBody(
  name: 'John Doe',
  email: 'john@example.com',
  phone: '+1234567890',
  address: 'New York',
);

final success = await ref
    .read(authProvider.notifier)
    .registerCustomer(customerData);

if (success) {
  // Registration successful
  // Navigate to next screen
}
```

### Accessing Auth State
```dart
// Watch authentication state
final authState = ref.watch(authProvider);

authState.when(
  data: (user) => Text('Welcome ${user?.name}'),
  loading: () => CircularProgressIndicator(),
  error: (error, stack) => Text('Error: $error'),
);
```

## Dependencies

- `flutter_form_builder`: Form creation and validation
- `form_builder_validators`: Pre-built validation rules
- `hooks_riverpod`: State management
- `flutter_hooks`: React-like hooks for Flutter
- `appwrite`: Backend services

## Database Schema

### Users Collection (Appwrite)
- `$id`: Unique user identifier
- `name`: User's full name
- `email`: Email address
- `phone`: Phone number
- `status`: Account status
- `createdAt`: Account creation date

### Profiles Collection (Custom)
- `user_id`: Reference to user
- `role`: User role (CUSTOMER, TECHNICIAN, ADMIN)
- `status`: User status (PENDING, ACTIVE, etc.)
- `email`: Email address
- `name`: Full name
- `phone`: Phone number
- `address`: User's address

## Security

- Passwords are hashed using Appwrite's built-in security
- User roles are enforced at the database level
- Profile data is stored separately for better organization
- OAuth integration for secure third-party authentication

## Future Enhancements

- Email verification workflow
- Phone number verification via SMS
- Password reset functionality
- Multi-factor authentication
- Social login options (Facebook, Apple)
- Profile picture upload
- Address management
- Notification preferences
