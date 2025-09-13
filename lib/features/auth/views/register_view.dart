import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:gym_management/config/utils.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import '../../../providers/location_provider.dart';
import '../models/models.dart';
import '../providers/providers.dart';
import '../models/customer_register_body.dart';

class RegisterView extends HookConsumerWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = useTextFieldGlobalKey();
    final isLoading = useState(false);

    // Watch location provider
    final locationState = ref.watch(locationProvider);
    final authState = ref.read(authProvider);

    useEffect(() {
      if (locationState.value != null) {
        final address =
            "${locationState.value?.locality ?? ""}, ${locationState.value?.administrativeArea ?? ""}, ${locationState.value?.country ?? ""},${locationState.value?.postalCode ?? ""}";
        formKey.currentState?.fields['address']?.didChange(address);
      }
      if (authState.value != null) {
        formKey.currentState?.fields['name']?.didChange(
          authState.value?.name ?? "",
        );
      }
      return null;
    }, [locationState, authState]);
    // Registration function
    Future<void> handleRegistration() async {
      if (formKey.currentState?.saveAndValidate() ?? false) {
        isLoading.value = true;
        try {
          final formData = formKey.currentState!.value;

          if (authState.value?.labels.contains('TECHNICIAN') ?? false) {
            // Handle technician registration
            final technicianData = CustomerRegisterBody(
              userId: authState.value?.$id ?? "",
              name: formData['name'],
              email: formData['email'],
              phone: formData['phone'],
              address: formData['address'],
              latitude: locationState.value?.latitude?.toString(),
              longitude: locationState.value?.longitude?.toString(),
            );

            final success = await ref
                .read(authProvider.notifier)
                .updateProfile(technicianData);

            if (success && context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Technician profile updated successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
              Navigator.of(context).pop();
            }
          } else {
            // Handle customer registration
            final customerData = CustomerRegisterBody(
              userId: authState.value?.$id ?? "",
              name: formData['name'],
              email: formData['email'],
              phone: formData['phone'],
              address: formData['address'],
              latitude: locationState.value?.latitude?.toString(),
              longitude: locationState.value?.longitude?.toString(),
            );

            final success = await ref
                .read(authProvider.notifier)
                .registerCustomer(customerData);

            if (success && context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Registration successful! Please check your email.',
                  ),
                  backgroundColor: Colors.green,
                ),
              );
              Navigator.of(context).pop();
            }
          }
        } catch (e) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Registration failed: ${e.toString()}'),
                backgroundColor: Colors.red,
              ),
            );
          }
        } finally {
          isLoading.value = false;
        }
      }
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: FormBuilder(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Logo or Header
              Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.person_add_rounded,
                      size: 64,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Create ${authState.value?.labels.contains('TECHNICIAN') ?? false ? 'Technician' : 'Customer'} Account',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Join us to manage your gym equipment services',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Name Field
              FormBuilderTextField(
                name: 'name',
                enabled: authState.value == null,
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  hintText: 'Enter your full name',
                  prefixIcon: const Icon(Icons.person_outline),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Theme.of(
                    context,
                  ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                ),
                validator: FormBuilderValidators.compose([
                  FormBuilderValidators.required(errorText: 'Name is required'),
                  FormBuilderValidators.minLength(
                    2,
                    errorText: 'Name must be at least 2 characters',
                  ),
                ]),
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),

              // Email Field
              FormBuilderTextField(
                name: 'email',
                initialValue: authState.value?.email ?? "",
                readOnly: true,
                enabled: false,
                decoration: InputDecoration(
                  labelText: 'Email Address',

                  hintText: 'Enter your email address',
                  prefixIcon: const Icon(Icons.email_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Theme.of(
                    context,
                  ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                ),
                validator: FormBuilderValidators.compose([
                  FormBuilderValidators.required(
                    errorText: 'Email is required',
                  ),
                  FormBuilderValidators.email(
                    errorText: 'Please enter a valid email',
                  ),
                ]),
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),

              // Phone Field
              FormBuilderTextField(
                name: 'phone',
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  hintText: 'Enter your phone number',
                  prefixIcon: const Icon(Icons.phone_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Theme.of(
                    context,
                  ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                ),
                validator: FormBuilderValidators.compose([
                  FormBuilderValidators.required(
                    errorText: 'Phone number is required',
                  ),
                  FormBuilderValidators.match(
                    RegExp(r'^\+?[\d\s\-\(\)]+$'),
                    errorText: 'Please enter a valid phone number',
                  ),
                ]),
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),

              // Location Field with Auto-fetch
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FormBuilderTextField(
                    name: 'address',

                    decoration: InputDecoration(
                      labelText: 'Address',
                      hintText: 'Enter your address or use current location',
                      prefixIcon: const Icon(Icons.location_on_outlined),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Theme.of(context)
                          .colorScheme
                          .surfaceContainerHighest
                          .withValues(alpha: 0.3),
                    ),
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(
                        errorText: 'Address is required',
                      ),
                      FormBuilderValidators.minLength(
                        2,
                        errorText: 'Address must be at least 2 characters',
                      ),
                    ]),
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 8),
                ],
              ),
              const SizedBox(height: 24),

              // Submit Button
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: isLoading.value
                      ? null
                      : () => handleRegistration(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                  child: isLoading.value
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : const Text(
                          'Create Account',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 24),

              // Login Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account? ',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      'Sign In',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
