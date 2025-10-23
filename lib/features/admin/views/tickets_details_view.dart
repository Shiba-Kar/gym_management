import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_image_picker/form_builder_image_picker.dart';
import 'package:gym_management/config/utils.dart';
import 'package:gym_management/features/admin/providers/technicians_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/customer_ticket.dart';
import '../providers/admin_tickets_provider.dart';
import '../../auth/models/profile.dart';
import '../../auth/providers/auth_provider.dart';

class TicketsDetailsView extends HookConsumerWidget {
  final CustomerTicket ticket;
  const TicketsDetailsView(this.ticket, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final techniciansAsync = ref.watch(techniciansProvider);
    final formKey = GlobalKey<FormBuilderState>();

    return Scaffold(
      appBar: AppBar(title: Text('Ticket Details - ${ticket.ticketNumber}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: FormBuilder(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

              // Priority Section
              const Text(
                'Priority Level',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              FormBuilderDropdown<TicketPriority>(
                name: 'priority',
                initialValue: ticket.priority,
                decoration: const InputDecoration(
                  labelText: 'Priority',
                  border: OutlineInputBorder(),
                ),
                enabled: true, // Editable
                items: TicketPriority.values
                    .map(
                      (priority) => DropdownMenuItem(
                        value: priority,
                        child: Row(
                          children: [
                            _buildPriorityChip(priority),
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
                initialValue: ticket.issueDescription,
                decoration: const InputDecoration(
                  labelText: 'Issue Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 5,
                enabled: true, // Editable
              ),
              const SizedBox(height: 24),

              // Location
              const Text(
                'Location',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              FormBuilderTextField(
                name: 'location',
                initialValue: ticket.location,
                decoration: const InputDecoration(
                  labelText: 'Equipment Location',
                  border: OutlineInputBorder(),
                ),
                enabled: true, // Editable
              ),
              const SizedBox(height: 24),

              // Scheduled Date
              const Text(
                'Scheduled Date',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              FormBuilderDateTimePicker(
                name: 'scheduled_date',
                initialValue: ticket.scheduledDate,
                decoration: const InputDecoration(
                  labelText: 'Preferred Service Date',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                inputType: InputType.date,
                enabled: true, // Editable
              ),
              const SizedBox(height: 24),

              // Customer Information
              if (ticket.profile != null) ...[
                const Text(
                  'Customer Information',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Card(
                  elevation: 2,
                  shadowColor: Colors.blue.shade100,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.person_rounded,
                                color: Colors.blue.shade700,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    ticket.profile!.name,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    ticket.profile!.email,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (ticket.profile?.phone?.isNotEmpty == true)
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.green.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: Colors.green.shade200,
                                    width: 1,
                                  ),
                                ),
                                child: IconButton(
                                  onPressed: () =>
                                      _makeCall(ticket.profile!.phone!),
                                  icon: Icon(
                                    Icons.phone_rounded,
                                    color: Colors.green.shade700,
                                    size: 20,
                                  ),
                                  tooltip: 'Call Customer',
                                  style: IconButton.styleFrom(
                                    padding: const EdgeInsets.all(8),
                                    minimumSize: const Size(40, 40),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        if (ticket.profile?.phone?.isNotEmpty == true) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Colors.grey.shade200,
                                width: 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.phone_rounded,
                                  size: 16,
                                  color: Colors.grey.shade600,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  ticket.profile!.phone!,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // Assigned Technician
              if (ticket.assignedTechnicianId != null) ...[
                const Text(
                  'Assigned Technician',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                techniciansAsync.when(
                  data: (technicians) {
                    final assignedTech = technicians.firstWhere(
                      (tech) => tech.id == ticket.assignedTechnicianId,
                      orElse: () => Profile(
                        id: ticket.assignedTechnicianId!,
                        name: 'Unknown Technician',
                        email: 'Unknown Email',
                        phone: null,
                        role: UserRole.technician,
                        status: UserStatus.OFFLINE,
                      ),
                    );

                    return Card(
                      elevation: 2,
                      shadowColor: Colors.blue.shade100,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.engineering_rounded,
                                color: Colors.blue.shade700,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    assignedTech.name,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    assignedTech.email,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.red.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: Colors.red.shade200,
                                  width: 1,
                                ),
                              ),
                              child: IconButton(
                                onPressed: () =>
                                    _showRemoveTechnicianDialog(context, ref),
                                icon: Icon(
                                  Icons.person_remove_rounded,
                                  color: Colors.red.shade700,
                                  size: 20,
                                ),
                                tooltip: 'Remove Technician',
                                style: IconButton.styleFrom(
                                  padding: const EdgeInsets.all(8),
                                  minimumSize: const Size(40, 40),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  loading: () => const CircularProgressIndicator(),
                  error: (_, __) => const Text('Error loading technician'),
                ),
                const SizedBox(height: 24),
              ],

              // Media Attachments
              if (ticket.media.isNotEmpty) ...[
                const Text(
                  'Attached Media',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                _buildMediaAttachments(context, ref),
                const SizedBox(height: 24),
              ],

              // Save Changes Button
              Container(
                width: double.infinity,
                height: 56,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ElevatedButton.icon(
                  onPressed: () => _saveChanges(context, ref, formKey),
                  icon: const Icon(Icons.save_rounded, size: 20),
                  label: const Text(
                    'Save Changes',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade600,
                    foregroundColor: Colors.white,
                    elevation: 2,
                    shadowColor: Colors.blue.shade200,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              // Action Buttons Row 1
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 48,
                      margin: const EdgeInsets.only(right: 8),
                      child: ElevatedButton.icon(
                        onPressed: () => _showStatusUpdateDialog(context, ref),
                        icon: const Icon(Icons.update_rounded, size: 18),
                        label: const Text(
                          'Update Status',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange.shade600,
                          foregroundColor: Colors.white,
                          elevation: 1,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 48,
                      margin: const EdgeInsets.only(left: 8),
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            _showAssignDialog(context, ref, techniciansAsync),
                        icon: const Icon(Icons.person_add_rounded, size: 18),
                        label: const Text(
                          'Assign Tech',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade600,
                          foregroundColor: Colors.white,
                          elevation: 1,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Call Customer Button
              if (ticket.profile?.phone?.isNotEmpty == true) ...[
                Container(
                  width: double.infinity,
                  height: 52,
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  child: ElevatedButton.icon(
                    onPressed: () => _makeCall(ticket.profile!.phone!),
                    icon: const Icon(Icons.phone_rounded, size: 20),
                    label: Text(
                      'Call Customer (${ticket.profile!.phone!})',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      shadowColor: Colors.green.shade200,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],

              // Action Buttons Row 2
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 48,
                      margin: const EdgeInsets.only(right: 8),
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            _showDeleteConfirmationDialog(context, ref),
                        icon: const Icon(Icons.delete_rounded, size: 18),
                        label: const Text(
                          'Delete Ticket',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red.shade600,
                          foregroundColor: Colors.white,
                          elevation: 1,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 48,
                      margin: const EdgeInsets.only(left: 8),
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back_rounded, size: 18),
                        label: const Text(
                          'Back to List',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade600,
                          foregroundColor: Colors.white,
                          elevation: 1,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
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

  Widget _buildStatusChip(TicketStatus status) {
    Color color;
    switch (status) {
      case TicketStatus.open:
        color = Colors.blue;
        break;
      case TicketStatus.assigned:
        color = Colors.orange;
        break;
      case TicketStatus.in_progress:
        color = Colors.purple;
        break;
      case TicketStatus.completed:
        color = Colors.green;
        break;
      case TicketStatus.cancelled:
        color = Colors.red;
        break;
      case TicketStatus.on_hold:
        color = Colors.amber;
        break;
    }

    return Chip(
      label: Text(
        status.name.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: color,
    );
  }

  Widget _buildPriorityChip(TicketPriority priority) {
    Color color;
    switch (priority) {
      case TicketPriority.critical:
        color = Colors.red;
        break;
      case TicketPriority.urgent:
        color = Colors.orange;
        break;
      case TicketPriority.high:
        color = Colors.amber;
        break;
      case TicketPriority.medium:
        color = Colors.blue;
        break;
      case TicketPriority.low:
        color = Colors.green;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        priority.name.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _showStatusUpdateDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Ticket Status'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: TicketStatus.values.map((status) {
            return ListTile(
              title: Text(status.name.toUpperCase()),
              leading: _buildStatusChip(status),
              onTap: () async {
                Navigator.of(context).pop();
                final success = await ref
                    .read(adminTicketsProvider.notifier)
                    .updateTicketStatus(ticket.id, status);
                if (success && context.mounted) {
                  Utils.toast('Ticket status updated successfully');
                }
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showAssignDialog(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<List<Profile>> techniciansAsync,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Assign Technician'),
        content: techniciansAsync.when(
          data: (technicians) => Column(
            mainAxisSize: MainAxisSize.min,
            children: technicians.map((tech) {
              return ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(tech.name),
                subtitle: Text(tech.email),
                onTap: () async {
                  Navigator.of(context).pop();
                  final success = await ref
                      .read(adminTicketsProvider.notifier)
                      .assignTicketToTechnician(
                        ticket.copyWith(assignedTechnicianId: tech.id),
                        ref.read(authProvider).value?.$id ?? '',
                      );
                  if (success && context.mounted) {
                    Utils.toast('Ticket assigned successfully');
                  }
                },
              );
            }).toList(),
          ),
          loading: () => const CircularProgressIndicator(),
          error: (_, __) => const Text('Error loading technicians'),
        ),
      ),
    );
  }

  void _showDeleteConfirmationDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Ticket'),
        content: const Text(
          'Are you sure you want to delete this ticket? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              final success = await ref
                  .read(adminTicketsProvider.notifier)
                  .deleteTicket(ticket.id);
              if (success && context.mounted) {
                Utils.toast('Ticket deleted successfully');
                Navigator.of(context).pop();
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showRemoveTechnicianDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove Technician'),
        content: const Text(
          'Are you sure you want to remove the assigned technician from this ticket?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              final success = await ref
                  .read(adminTicketsProvider.notifier)
                  .unassignTicket(ticket.id);
              if (success && context.mounted) {
                Utils.toast('Technician removed successfully');
              } else if (context.mounted) {
                Utils.toast('Failed to remove technician');
              }
            },
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }

  Future<void> _saveChanges(
    BuildContext context,
    WidgetRef ref,
    GlobalKey<FormBuilderState> formKey,
  ) async {
    if (!formKey.currentState!.saveAndValidate()) {
      return;
    }

    final formData = formKey.currentState!.value;

    // Show loading indicator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    try {
      // Update ticket with form data
      final success = await ref
          .read(adminTicketsProvider.notifier)
          .updateTicketDetails(
            ticket.id,
            priority: formData['priority'] as TicketPriority?,
            issueDescription: formData['issue_description'] as String?,
            location: formData['location'] as String?,
            scheduledDate: formData['scheduled_date'] as DateTime?,
            assignedTechnicianId: formData['assigned_technician'] as String?,
            media: formData['attachments'] as List<XFile>?,
          );

      // Close loading dialog
      if (context.mounted) {
        Navigator.of(context).pop();
      }

      if (success) {
        if (context.mounted) {
          Utils.toast('Ticket updated successfully');
        }
      } else {
        if (context.mounted) {
          Utils.toast('Failed to update ticket');
        }
      }
    } catch (e) {
      // Close loading dialog
      if (context.mounted) {
        Navigator.of(context).pop();
        Utils.toast('Error updating ticket: $e');
      }
    }
  }

  Future<void> _makeCall(String phoneNumber) async {
    try {
      final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);

      if (await canLaunchUrl(phoneUri)) {
        await launchUrl(phoneUri);
        Utils.toast('Calling $phoneNumber...');
      } else {
        Utils.toast('Unable to make call. Please check your device settings.');
      }
    } catch (e) {
      Utils.toast('Error making call: $e');
    }
  }

  /// Build media attachments section
  Widget _buildMediaAttachments(BuildContext context, WidgetRef ref) {
    return FutureBuilder<Map<String, Uint8List>>(
      future: ref.read(mediaImagesProvider(ticket.media).future),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Card(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Row(
                children: [
                  CircularProgressIndicator(),
                  SizedBox(width: 16),
                  Text('Loading media attachments...'),
                ],
              ),
            ),
          );
        }

        if (snapshot.hasError) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Icon(Icons.error, color: Colors.red, size: 32),
                  const SizedBox(height: 8),
                  Text('Error loading media: ${snapshot.error}'),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      ref.invalidate(mediaImagesProvider(ticket.media));
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        final mediaData = snapshot.data ?? {};

        if (mediaData.isEmpty) {
          return const Card(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Icon(Icons.image_not_supported, color: Colors.grey),
                  SizedBox(width: 16),
                  Text('No media available'),
                ],
              ),
            ),
          );
        }

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.attach_file, color: Colors.blue.shade700),
                    const SizedBox(width: 8),
                    Text(
                      '${mediaData.length} attachment(s)',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 1.2,
                  ),
                  itemCount: mediaData.length,
                  itemBuilder: (context, index) {
                    final mediaId = ticket.media[index];
                    final imageBytes = mediaData[mediaId];

                    if (imageBytes == null) {
                      return _buildMediaErrorCard(mediaId);
                    }

                    return _buildMediaItem(context, mediaId, imageBytes);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Build individual media item
  Widget _buildMediaItem(
    BuildContext context,
    String mediaId,
    Uint8List imageBytes,
  ) {
    return GestureDetector(
      onTap: () => _showImageDialog(context, imageBytes, mediaId),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Stack(
            children: [
              // Image
              Image.memory(
                imageBytes,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                errorBuilder: (context, error, stackTrace) {
                  return _buildMediaErrorCard(mediaId);
                },
              ),
              // Overlay with download icon
              Positioned(
                top: 4,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Icon(
                    Icons.download,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
              // Media ID overlay
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.7),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                    ),
                  ),
                  child: Text(
                    mediaId.substring(0, 8),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build error card for failed media
  Widget _buildMediaErrorCard(String mediaId) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.red.shade300),
        color: Colors.red.shade50,
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error, color: Colors.red, size: 24),
          SizedBox(height: 4),
          Text(
            'Failed to load',
            style: TextStyle(
              color: Colors.red,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  /// Show image in full screen dialog
  void _showImageDialog(
    BuildContext context,
    Uint8List imageBytes,
    String mediaId,
  ) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.black,
        child: Stack(
          children: [
            // Full screen image
            Center(
              child: InteractiveViewer(
                minScale: 0.5,
                maxScale: 3.0,
                child: Image.memory(imageBytes, fit: BoxFit.contain),
              ),
            ),
            // Close button
            Positioned(
              top: 40,
              right: 20,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close, color: Colors.white, size: 30),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black.withOpacity(0.5),
                  shape: const CircleBorder(),
                ),
              ),
            ),
            // Download button
            Positioned(
              top: 40,
              right: 80,
              child: IconButton(
                onPressed: () => _downloadImage(context, imageBytes, mediaId),
                icon: const Icon(Icons.download, color: Colors.white, size: 30),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black.withOpacity(0.5),
                  shape: const CircleBorder(),
                ),
              ),
            ),
            // Media ID info
            Positioned(
              bottom: 40,
              left: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Media ID: $mediaId',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Download image functionality
  void _downloadImage(
    BuildContext context,
    Uint8List imageBytes,
    String mediaId,
  ) {
    // For now, just show a toast. In a real app, you'd implement actual file download
    Utils.toast('Download functionality would be implemented here');
    Utils.debLog(
      'Download requested for media: $mediaId (${imageBytes.length} bytes)',
    );
  }
}
