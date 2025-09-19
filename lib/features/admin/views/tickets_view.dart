import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_management/config/utils.dart';
import 'package:gym_management/router/routes.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../auth/providers/auth_provider.dart';
import '../../models/models.dart';
import '../providers/admin_tickets_provider.dart';
import '../../technisians/providers/tec_providers.dart';
import '../../auth/models/profile.dart';

class TicketsView extends HookConsumerWidget {
  const TicketsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ticketsAsync = ref.watch(adminTicketsNotifierProvider);
    final techniciansAsync = ref.watch(techProvider);
    final authNotifier = ref.read(authProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Service Tickets'),
        actions: [
          IconButton(
            onPressed: () => ref
                .read(adminTicketsNotifierProvider.notifier)
                .refreshTickets(),
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
          ),
          IconButton(
            onPressed: () => authNotifier.logout(),
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: ticketsAsync.when(
        data: (tickets) => tickets.isEmpty
            ? _buildEmptyState(context)
            : _buildTicketsList(context, ref, tickets, techniciansAsync),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error loading tickets: $error'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref
                    .read(adminTicketsNotifierProvider.notifier)
                    .refreshTickets(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.support_agent, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'No service tickets found',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            'Tickets will appear here when customers create them',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketsList(
    BuildContext context,
    WidgetRef ref,
    List<CustomerTicket> tickets,
    AsyncValue<List<Profile>> techniciansAsync,
  ) {
    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(adminTicketsNotifierProvider.notifier).refreshTickets();
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tickets.length,
        itemBuilder: (context, index) {
          final ticket = tickets[index];
          return _buildTicketCard(context, ref, ticket, techniciansAsync);
        },
      ),
    );
  }

  Widget _buildTicketCard(
    BuildContext context,
    WidgetRef ref,
    CustomerTicket ticket,
    AsyncValue<List<Profile>> techniciansAsync,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () =>
            context.push(AdminTicketsDetailsRoute().location, extra: ticket),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with ticket number and status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Ticket #${ticket.ticketNumber}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  _buildStatusChip(ticket.status),
                ],
              ),
              const SizedBox(height: 8),

              // Priority
              Row(
                children: [
                  const Text('Priority: '),
                  _buildPriorityChip(ticket.priority),
                ],
              ),
              const SizedBox(height: 8),

              // Customer info
              Row(
                children: [
                  const Icon(Icons.person, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    'Customer Name: ${ticket.profile?.name}',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 4),

              // Issue description (truncated)
              Text(
                ticket.issueDescription,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 8),

              // Location
              Row(
                children: [
                  const Icon(Icons.location_on, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      ticket.location,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Assigned technician if any
              if (ticket.assignedTechnicianId != null) ...[
                Row(
                  children: [
                    const Icon(Icons.engineering, size: 16, color: Colors.blue),
                    const SizedBox(width: 4),
                    Text(
                      'Assigned to: ${ticket.assignedTechnicianId}',
                      style: const TextStyle(fontSize: 14, color: Colors.blue),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],

              // Scheduled date if available
              if (ticket.scheduledDate != null) ...[
                Row(
                  children: [
                    const Icon(Icons.schedule, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      'Scheduled: ${_formatDate(ticket.scheduledDate!)}',
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],

              // Created date
              Row(
                children: [
                  const Icon(Icons.access_time, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    'Created ${timeago.format(ticket.createdAt)}',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),

              // Action buttons
              const SizedBox(height: 12),
              _buildActionButtons(context, ref, ticket, techniciansAsync),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(
    BuildContext context,
    WidgetRef ref,
    CustomerTicket ticket,
    AsyncValue<List<Profile>> techniciansAsync,
  ) {
    return Row(
      children: [
        // Assign button
        Expanded(
          child: ElevatedButton.icon(
            onPressed: ticket.assignedTechnicianId == null
                ? () =>
                      _showAssignDialog(context, ref, ticket, techniciansAsync)
                : null,
            icon: const Icon(Icons.person_add, size: 16),
            label: Text(
              ticket.assignedTechnicianId == null ? 'Assign' : 'Reassign',
            ),
          ),
        ),
        const SizedBox(width: 8),

        // Status update button
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => _showStatusUpdateDialog(context, ref, ticket),
            icon: const Icon(Icons.update, size: 16),
            label: const Text('Status'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 8),

        // Delete button
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => _showDeleteDialog(context, ref, ticket),
            //     icon: const Icon(Icons.delete, size: 16),
            label: const Text('Delete'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusChip(TicketStatus status) {
    Color color;
    IconData icon;
    String text;

    switch (status) {
      case TicketStatus.open:
        color = Colors.blue;
        icon = Icons.new_releases;
        text = 'OPEN';
        break;
      case TicketStatus.assigned:
        color = Colors.orange;
        icon = Icons.person_add;
        text = 'ASSIGNED';
        break;
      case TicketStatus.in_progress:
        color = Colors.purple;
        icon = Icons.work;
        text = 'IN PROGRESS';
        break;
      case TicketStatus.completed:
        color = Colors.green;
        icon = Icons.check_circle;
        text = 'COMPLETED';
        break;
      case TicketStatus.cancelled:
        color = Colors.red;
        icon = Icons.cancel;
        text = 'CANCELLED';
        break;
      case TicketStatus.on_hold:
        color = Colors.grey;
        icon = Icons.pause;
        text = 'ON HOLD';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.white),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriorityChip(TicketPriority priority) {
    Color color;
    String text;

    switch (priority) {
      case TicketPriority.low:
        color = Colors.green;
        text = 'LOW';
        break;
      case TicketPriority.medium:
        color = Colors.orange;
        text = 'MEDIUM';
        break;
      case TicketPriority.high:
        color = Colors.red;
        text = 'HIGH';
        break;
      case TicketPriority.urgent:
        color = Colors.purple;
        text = 'URGENT';
        break;
      case TicketPriority.critical:
        color = Colors.black;
        text = 'CRITICAL';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  void _showAssignDialog(
    BuildContext context,
    WidgetRef ref,
    CustomerTicket ticket,
    AsyncValue<List<Profile>> techniciansAsync,
  ) {
    techniciansAsync.when(
      data: (technicians) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Assign Technician'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Select a technician to assign this ticket to:'),
                const SizedBox(height: 16),
                ...technicians.map(
                  (tech) => ListTile(
                    leading: const Icon(Icons.engineering),
                    title: Text(tech.name),
                    subtitle: Text(tech.email),
                    onTap: () async {
                      Navigator.of(context).pop();
                      final success = await ref
                          .read(adminTicketsNotifierProvider.notifier)
                          .assignTicketToTechnician(
                            ticket.id,
                            tech.id,
                            ref.read(authProvider).value?.$id ?? '',
                          );
                      if (success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Ticket assigned successfully'),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
            ],
          ),
        );
      },
      loading: () => showDialog(
        context: context,
        builder: (context) => const AlertDialog(
          content: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 16),
              Text('Loading technicians...'),
            ],
          ),
        ),
      ),
      error: (error, stack) => showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Error'),
          content: Text('Failed to load technicians: $error'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      ),
    );
  }

  void _showStatusUpdateDialog(
    BuildContext context,
    WidgetRef ref,
    CustomerTicket ticket,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Status'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: TicketStatus.values
              .map(
                (status) => ListTile(
                  title: Text(_getStatusText(status)),
                  onTap: () async {
                    Navigator.of(context).pop();
                    final success = await ref
                        .read(adminTicketsNotifierProvider.notifier)
                        .updateTicketStatus(ticket.id, status);
                    if (success) {
                      Utils.toast(
                        'Status updated to ${_getStatusText(status)}',
                      );
                    }
                  },
                ),
              )
              .toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    WidgetRef ref,
    CustomerTicket ticket,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Ticket'),
        content: Text(
          'Are you sure you want to delete ticket #${ticket.ticketNumber}? This action cannot be undone.',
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
                  .read(adminTicketsNotifierProvider.notifier)
                  .deleteTicket(ticket.id);
              if (success) {
                Utils.toast('Ticket deleted successfully');
              }
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  String _getStatusText(TicketStatus status) {
    switch (status) {
      case TicketStatus.open:
        return 'Open';
      case TicketStatus.assigned:
        return 'Assigned';
      case TicketStatus.in_progress:
        return 'In Progress';
      case TicketStatus.completed:
        return 'Completed';
      case TicketStatus.cancelled:
        return 'Cancelled';
      case TicketStatus.on_hold:
        return 'On Hold';
    }
  }
}
