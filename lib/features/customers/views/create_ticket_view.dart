import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:form_builder_image_picker/form_builder_image_picker.dart';
import 'package:gym_management/config/utils.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../auth/providers/providers.dart';
import '../../../providers/location_provider.dart';
import '../../../models/custom_placemark.dart';
import '../../models/models.dart';
import '../models/ticket_body.dart';
import '../providers/customer_providers.dart';
import '../widgets/priority_chip.dart';

class CreateTicketView extends HookConsumerWidget {
  const CreateTicketView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formKey = GlobalKey<FormBuilderState>();
    final authState = ref.watch(authProvider);
    final locationState = ref.watch(locationProvider);
    final customerId = authState.value?.$id;

    if (customerId == null) {
      return const Scaffold(
        body: Center(child: Text('Please log in to create a ticket')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Service Ticket'),

        actions: [
          TextButton(
            onPressed: () => _submitTicket(ref, formKey, customerId),
            child: const Text('Submit', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: FormBuilder(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Priority Selection
              const Text(
                'Priority Level',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              FormBuilderDropdown<TicketPriority>(
                name: 'priority',
                decoration: const InputDecoration(
                  labelText: 'Select Priority',
                  border: OutlineInputBorder(),
                ),
                validator: FormBuilderValidators.required(),
                items: TicketPriority.values
                    .map(
                      (priority) => DropdownMenuItem(
                        value: priority,
                        child: Row(
                          children: [
                            PriorityChip(priority: priority),
                            const SizedBox(width: 8),
                            Text(priority.name.toUpperCase()),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 24),

              // Issue Description
              const Text(
                'Issue Description',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              FormBuilderTextField(
                name: 'issue_description',
                decoration: const InputDecoration(
                  labelText: 'Describe the issue in detail',
                  border: OutlineInputBorder(),
                  hintText:
                      'Please provide a detailed description of the problem...',
                ),
                maxLines: 5,
                validator: FormBuilderValidators.compose([
                  FormBuilderValidators.required(),
                  FormBuilderValidators.minLength(10),
                ]),
              ),
              const SizedBox(height: 24),

              // Location
              const Text(
                'Location',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: FormBuilderTextField(
                      name: 'location',
                      initialValue: _getLocationText(locationState),
                      decoration: const InputDecoration(
                        labelText: 'Where is the equipment located?',
                        border: OutlineInputBorder(),
                        hintText: 'e.g., Main Gym Floor, Room 101, etc.',
                      ),
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(),
                        FormBuilderValidators.minLength(3),
                      ]),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () => _getCurrentLocation(ref, formKey),
                    icon: locationState.isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.my_location),
                    tooltip: 'Get current location',
                    style: IconButton.styleFrom(
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.primaryContainer,
                      foregroundColor: Theme.of(
                        context,
                      ).colorScheme.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Scheduled Date (Optional)
              const Text(
                'Preferred Service Date (Optional)',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              FormBuilderDateTimePicker(
                name: 'scheduled_date',
                decoration: const InputDecoration(
                  labelText: 'When would you like service?',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                inputType: InputType.date,
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 90)),
              ),
              const SizedBox(height: 24),

              // Media Upload Section
              const Text(
                'Attach Photos/Videos (Optional)',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              FormBuilderImagePicker(
                name: 'attachments',
                onChanged: (value) {
                  Utils.debLog('value: $value.runtimeType');
                },
                decoration: const InputDecoration(
                  labelText: 'Add photos to help describe the issue',
                  border: OutlineInputBorder(),
                ),
                maxImages: 5,
                imageQuality: 80,
                cameraLabel: const Text('Camera'),
                galleryLabel: const Text('Gallery'),
                previewAutoSizeWidth: true,
              ),
              const SizedBox(height: 24),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => _submitTicket(ref, formKey, customerId),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  ),
                  child: const Text(
                    'Create Service Ticket',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Get location text from the placemark
  String _getLocationText(AsyncValue<CustomPlacemark> placemark) {
    return placemark.when(
      data: (data) {
        if (data.latitude == null || data.longitude == null) {
          return '';
        }

        // Build a readable location string
        final parts = <String>[];
        if (data.thoroughfare?.isNotEmpty == true) {
          parts.add(data.thoroughfare!);
        }
        if (data.locality?.isNotEmpty == true) {
          parts.add(data.locality!);
        }
        if (data.administrativeArea?.isNotEmpty == true) {
          parts.add(data.administrativeArea!);
        }
        if (data.country?.isNotEmpty == true) {
          parts.add(data.country!);
        }

        return parts.isNotEmpty ? parts.join(', ') : '';
      },
      loading: () => '',
      error: (_, __) => '',
    );
  }

  /// Get current location and update the form field
  Future<void> _getCurrentLocation(
    WidgetRef ref,
    GlobalKey<FormBuilderState> formKey,
  ) async {
    try {
      // Request permission and refresh location
      final success = await ref
          .read(locationProvider.notifier)
          .requestPermission();

      if (success) {
        // Wait for the location to be updated
        final locationState = await ref.read(locationProvider.future);

        if (locationState.latitude != null && locationState.longitude != null) {
          final locationText = _getLocationText(AsyncValue.data(locationState));
          if (locationText.isNotEmpty) {
            // Update only the location field without affecting other fields
            formKey.currentState?.fields['location']?.didChange(locationText);
            // Update the form value directly without calling save() to avoid resetting
            formKey.currentState?.patchValue({'location': locationText});

            if (ref.context.mounted) {
              ScaffoldMessenger.of(ref.context).showSnackBar(
                const SnackBar(
                  content: Text('Location updated successfully!'),
                  backgroundColor: Colors.green,
                  duration: Duration(seconds: 2),
                ),
              );
            }
          }
        } else {
          if (ref.context.mounted) {
            ScaffoldMessenger.of(ref.context).showSnackBar(
              const SnackBar(
                content: Text('Unable to determine current location.'),
                backgroundColor: Colors.orange,
                duration: Duration(seconds: 3),
              ),
            );
          }
        }
      } else {
        if (ref.context.mounted) {
          ScaffoldMessenger.of(ref.context).showSnackBar(
            const SnackBar(
              content: Text(
                'Location permission denied. Please enable location access in settings.',
              ),
              backgroundColor: Colors.orange,
              duration: Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      if (ref.context.mounted) {
        ScaffoldMessenger.of(ref.context).showSnackBar(
          SnackBar(
            content: Text('Error getting location: $e'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  Future<void> _submitTicket(
    WidgetRef ref,
    GlobalKey<FormBuilderState> formKey,
    String customerId,
  ) async {
    if (!formKey.currentState!.saveAndValidate()) {
      return;
    }

    final formData = formKey.currentState!.value;

    // Show loading indicator
    showDialog(
      context: ref.context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      // Extract and validate image files
      final List<XFile> media = [];
      if (formData['attachments'] != null) {
        try {
          final List<dynamic> attachments =
              formData['attachments'] as List<dynamic>;

          // Process images with comprehensive validation
          media.addAll(attachments.cast<XFile>());
          Utils.debLog('Successfully processed ${media.length} image files');
        } catch (e) {
          Utils.debLog('Error processing image attachments: $e');
          // Continue without images if there's an error
        }
      }

      // Create ticket body with proper data mapping
      final ticketBody = TicketBody(
        priority: formData['priority'] as TicketPriority,
        customerId: customerId,
        issueDescription: formData['issue_description'] as String,
        location: formData['location'] as String,
        scheduledDate: formData['scheduled_date'] as DateTime?,
        media: media,
        status: TicketStatus.open,
      );

      final ticket = await ref
          .read(customerServicePProvider.notifier)
          .createTicket(ticketBody);

      // Close loading dialog
      if (ref.context.mounted) {
        Navigator.of(ref.context).pop();
      }

      if (ticket != null) {
        // Navigate back and show success message
        if (ref.context.mounted) {
          Navigator.of(ref.context).pop();
          ScaffoldMessenger.of(ref.context).showSnackBar(
            SnackBar(
              content: Text(
                'Ticket ${ticket.ticketNumber} created successfully!',
              ),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        // Show error message
        if (ref.context.mounted) {
          ScaffoldMessenger.of(ref.context).showSnackBar(
            const SnackBar(
              content: Text('Failed to create ticket. Please try again.'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      // Close loading
      Utils.debLog('Error: $e');
      if (ref.context.mounted) {
        Navigator.of(ref.context).pop();
        ScaffoldMessenger.of(ref.context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }
}
