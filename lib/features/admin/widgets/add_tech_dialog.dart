import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:gym_management/config/utils.dart';

import '../providers/providers.dart';

class AddTechDialog extends HookConsumerWidget {
  const AddTechDialog({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final formKey = useTextFieldGlobalKey();
    final isLoading = useState(false);
    final techNotifier = ref.read(techniciansProvider.notifier);

    Future<void> onSubmit() async {
      if (formKey.currentState?.saveAndValidate() ?? false) {
        try {
          isLoading.value = true;

          final formData = formKey.currentState?.value;
          final email = formData?['email'] as String?;
          final name = formData?['name'] as String?;

          if (email != null && name != null) {
            await techNotifier.registerTechnician(email, name);
            Utils.toast('Technician created successfully!', true);
            // Navigate back or refresh the technician list
            if (context.mounted) {
              Navigator.of(context).pop();
            }
          }
        } catch (e) {
          Utils.toast('Error: ${e.toString()}', false);
        } finally {
          isLoading.value = false;
        }
      }
    }

    return AlertDialog(
      //  title: const Text('Add Technician'),
      content: FormBuilder(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.primaryContainer.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.engineering,
                    size: 48,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Create New Technician',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Add a new technician to your team. They will receive login credentials via email.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Name Field
            FormBuilderTextField(
              name: 'name',
              decoration: const InputDecoration(
                labelText: 'Full Name',
                hintText: 'Enter technician\'s full name',
                prefixIcon: Icon(Icons.person),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
              validator: FormBuilderValidators.compose([
                FormBuilderValidators.required(errorText: 'Name is required'),
                FormBuilderValidators.minLength(
                  2,
                  errorText: 'Name must be at least 2 characters',
                ),
                FormBuilderValidators.maxLength(
                  50,
                  errorText: 'Name cannot exceed 50 characters',
                ),
              ]),
              textInputAction: TextInputAction.next,
            ),

            const SizedBox(height: 20),

            // Email Field
            FormBuilderTextField(
              name: 'email',
              decoration: const InputDecoration(
                labelText: 'Email Address',
                hintText: 'Enter technician\'s email address',
                prefixIcon: Icon(Icons.email),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
              validator: FormBuilderValidators.compose([
                FormBuilderValidators.required(errorText: 'Email is required'),
                FormBuilderValidators.email(
                  errorText: 'Please enter a valid email address',
                ),
                FormBuilderValidators.maxLength(
                  100,
                  errorText: 'Email cannot exceed 100 characters',
                ),
              ]),
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              onEditingComplete: () => onSubmit(),
            ),

            const SizedBox(height: 32),

            // Info Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.secondaryContainer.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Theme.of(
                    context,
                  ).colorScheme.secondaryContainer.withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Theme.of(context).colorScheme.secondary,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Default password will be set to "Emp786786". The technician can change this after first login.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // Submit Button
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: isLoading.value ? null : onSubmit,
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
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.add),
                          const SizedBox(width: 8),
                          Text(
                            'Create Technician',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),

      actions: [
        TextButton(
          onPressed: () {
            context.pop();
          },
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}
