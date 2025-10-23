import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../providers/technician_tickets_provider.dart';
import '../../models/models.dart';
import 'package:intl/intl.dart';

/// View for displaying all tickets assigned to the current technician
class TechnicianTicketsView extends HookWidget {
  const TechnicianTicketsView({super.key});

  @override
  Widget build(BuildContext context) {
    final searchQuery = useState('');
    final selectedStatus = useState<TicketStatus?>(null);
    final selectedPriority = useState<TicketPriority?>(null);

    return Consumer(
      builder: (context, ref, child) {
        final ticketsAsync = ref.watch(technicianTicketsProvider);

        return Scaffold(
          appBar: AppBar(
            title: const Text('My Tickets'),
            actions: [
              IconButton(
                onPressed: () => _showFilterDialog(
                  context,
                  selectedStatus,
                  selectedPriority,
                ),
                icon: const Icon(Icons.filter_list),
              ),
              IconButton(
                onPressed: () => ref
                    .read(technicianTicketsProvider.notifier)
                    .refreshTickets(),
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          body: Column(
            children: [
              // Search bar
              Padding(
                padding: EdgeInsets.all(context.r(16)),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search tickets...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: searchQuery.value.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              searchQuery.value = '';
                            },
                            icon: const Icon(Icons.clear),
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(context.r(12)),
                    ),
                  ),
                  onChanged: (value) {
                    searchQuery.value = value;
                  },
                ),
              ),
              // Tickets list
              Expanded(
                child: ticketsAsync.when(
                  data: (tickets) {
                    if (tickets.isEmpty) {
                      return const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.assignment_outlined,
                              size: 64,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'No tickets assigned',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              'You will see your assigned tickets here',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: context.r(16)),
                      itemCount: tickets.length,
                      itemBuilder: (context, index) {
                        final ticket = tickets[index];
                        return _buildTicketCard(context, ref, ticket);
                      },
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (error, stackTrace) => Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: context.r(64),
                          color: Colors.red,
                        ),
                        SizedBox(height: context.r(16)),
                        Text(
                          'Error loading tickets',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        SizedBox(height: context.r(8)),
                        Text(
                          error.toString(),
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey),
                        ),
                        SizedBox(height: context.r(16)),
                        ElevatedButton(
                          onPressed: () => ref
                              .read(technicianTicketsProvider.notifier)
                              .refreshTickets(),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTicketCard(
    BuildContext context,
    WidgetRef ref,
    CustomerTicket ticket,
  ) {
    return Card(
      margin: EdgeInsets.only(bottom: context.r(12)),
      child: InkWell(
        onTap: () => _showTicketDetails(context, ref, ticket),
        borderRadius: BorderRadius.circular(context.r(12)),
        child: Padding(
          padding: EdgeInsets.all(context.r(16)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      ticket.ticketNumber,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  _buildStatusChip(context, ticket.status),
                ],
              ),
              SizedBox(height: context.r(8)),
              // Priority and customer info
              Row(
                children: [
                  _buildPriorityChip(context, ticket.priority),
                  SizedBox(width: context.r(8)),
                  if (ticket.profile != null)
                    Text(
                      ticket.profile!.name,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                    ),
                ],
              ),
              SizedBox(height: context.r(8)),
              // Issue description
              Text(
                ticket.issueDescription,
                style: Theme.of(context).textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: context.r(8)),
              // Location and date
              Row(
                children: [
                  Icon(
                    Icons.location_on,
                    size: context.r(16),
                    color: Colors.grey[600],
                  ),
                  SizedBox(width: context.r(4)),
                  Expanded(
                    child: Text(
                      ticket.location,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                    ),
                  ),
                  Text(
                    DateFormat('MMM dd, yyyy').format(ticket.createdAt),
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip(BuildContext context, TicketStatus status) {
    Color color;
    switch (status) {
      case TicketStatus.open:
        color = Colors.orange;
        break;
      case TicketStatus.assigned:
        color = Colors.blue;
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
        color = Colors.grey;
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.r(8),
        vertical: context.r(4),
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(context.r(12)),
        border: Border.all(color: color),
      ),
      child: Text(
        status.name.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: context.sp(12),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildPriorityChip(BuildContext context, TicketPriority priority) {
    Color color;
    switch (priority) {
      case TicketPriority.low:
        color = Colors.green;
        break;
      case TicketPriority.medium:
        color = Colors.blue;
        break;
      case TicketPriority.high:
        color = Colors.orange;
        break;
      case TicketPriority.urgent:
        color = Colors.red;
        break;
      case TicketPriority.critical:
        color = Colors.purple;
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.r(8),
        vertical: context.r(4),
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(context.r(8)),
        border: Border.all(color: color),
      ),
      child: Text(
        priority.name.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: context.sp(10),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _showTicketDetails(
    BuildContext context,
    WidgetRef ref,
    CustomerTicket ticket,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Ticket ${ticket.ticketNumber}'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailRow('Status', ticket.status.name),
              _buildDetailRow('Priority', ticket.priority.name),
              _buildDetailRow('Customer', ticket.profile?.name ?? 'Unknown'),
              _buildDetailRow('Location', ticket.location),
              _buildDetailRow(
                'Created',
                DateFormat('MMM dd, yyyy').format(ticket.createdAt),
              ),
              if (ticket.scheduledDate != null)
                _buildDetailRow(
                  'Scheduled',
                  DateFormat('MMM dd, yyyy').format(ticket.scheduledDate!),
                ),
              const SizedBox(height: 16),
              const Text(
                'Issue Description:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(ticket.issueDescription),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
          if (ticket.status != TicketStatus.completed)
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _updateTicketStatus(context, ref, ticket);
              },
              child: const Text('Update Status'),
            ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  void _updateTicketStatus(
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
          children: TicketStatus.values.map((status) {
            return ListTile(
              title: Text(status.name.toUpperCase()),
              onTap: () {
                Navigator.of(context).pop();
                ref
                    .read(technicianTicketsProvider.notifier)
                    .updateTicketStatus(ticket.id, status);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showFilterDialog(
    BuildContext context,
    ValueNotifier<TicketStatus?> selectedStatus,
    ValueNotifier<TicketPriority?> selectedPriority,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Tickets'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<TicketStatus?>(
              initialValue: selectedStatus.value,
              decoration: const InputDecoration(labelText: 'Status'),
              items: [
                const DropdownMenuItem(
                  value: null,
                  child: Text('All Statuses'),
                ),
                ...TicketStatus.values.map(
                  (status) => DropdownMenuItem(
                    value: status,
                    child: Text(status.name.toUpperCase()),
                  ),
                ),
              ],
              onChanged: (value) {
                selectedStatus.value = value;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<TicketPriority?>(
              initialValue: selectedPriority.value,
              decoration: const InputDecoration(labelText: 'Priority'),
              items: [
                const DropdownMenuItem(
                  value: null,
                  child: Text('All Priorities'),
                ),
                ...TicketPriority.values.map(
                  (priority) => DropdownMenuItem(
                    value: priority,
                    child: Text(priority.name.toUpperCase()),
                  ),
                ),
              ],
              onChanged: (value) {
                selectedPriority.value = value;
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              selectedStatus.value = null;
              selectedPriority.value = null;
              Navigator.of(context).pop();
            },
            child: const Text('Clear'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
