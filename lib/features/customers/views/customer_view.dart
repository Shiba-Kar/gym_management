import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../auth/providers/auth_provider.dart';
import '../../models/models.dart';
import '../providers/providers.dart';
import '../widgets/priority_chip.dart';
import '../widgets/status_chip.dart';
import 'create_ticket_view.dart';

class CustomersView extends HookConsumerWidget {
  const CustomersView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final custTicketsP = ref.watch(customerServicePProvider);
    final authState = ref.read(authProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Service Tickets'),

        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.refresh)),
          IconButton(
            onPressed: () => authState.logout(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: custTicketsP.when(
        data: (tickets) => tickets.isEmpty
            ? _buildEmptyState(context)
            : _buildTicketsList(context, ref, tickets),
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
                onPressed: () {
                  // ref
                  //   .read(customerTicketsProvider(customerId).notifier)
                  //   .refreshTickets();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const CreateTicketView()),
        ),
        child: const Icon(Icons.add),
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
            'No service tickets yet',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            'Create your first service ticket to get started',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const CreateTicketView()),
            ),
            icon: const Icon(Icons.add),
            label: const Text('Create Ticket'),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketsList(
    BuildContext context,
    WidgetRef ref,
    List<CustomerTicket> tickets,
  ) {
    return RefreshIndicator(
      onRefresh: () async {
        // ref
        //     .read(
        //       customerTicketsProvider(
        //         ref
        //             .read(authStateProvider)
        //             .when(
        //               data: (user) => user?.id ?? '',
        //               loading: () => '',
        //               error: (_, __) => '',
        //             ),
        //       ).notifier,
        //     )
        //     .refreshTickets();
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tickets.length,
        itemBuilder: (context, index) {
          final ticket = tickets[index];
          return _buildTicketCard(context, ref, ticket);
        },
      ),
    );
  }

  Widget _buildTicketCard(
    BuildContext context,
    WidgetRef ref,
    CustomerTicket ticket,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          //   Navigator.of(context).push(
          //   MaterialPageRoute(
          //     builder: (context) => TicketDetailsView(ticketId: ticket.id),
          //   ),
          // );
        },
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
                  StatusChip(status: ticket.status),
                ],
              ),
              const SizedBox(height: 8),

              // Priority
              Row(
                children: [
                  const Text('Priority: '),
                  PriorityChip(priority: ticket.priority),
                ],
              ),
              const SizedBox(height: 8),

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

              // Progress indicator
              const SizedBox(height: 12),
              _buildProgressIndicator(ticket.status),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressIndicator(TicketStatus status) {
    final steps = [
      TicketStatus.open,
      TicketStatus.assigned,
      TicketStatus.in_progress,
      TicketStatus.completed,
    ];

    final currentStep = steps.indexOf(status);
    final isCompleted = status == TicketStatus.completed;

    return Row(
      children: steps.asMap().entries.map((entry) {
        final index = entry.key;
        final isActive = index <= currentStep;
        final isLast = index == steps.length - 1;

        return Expanded(
          child: Row(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive
                      ? (isCompleted ? Colors.green : Colors.blue)
                      : Colors.grey[300],
                ),
                child: Center(
                  child: isActive
                      ? Icon(
                          isCompleted ? Icons.check : Icons.circle,
                          size: 16,
                          color: Colors.white,
                        )
                      : Text(
                          '${index + 1}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    height: 2,
                    color: isActive ? Colors.blue : Colors.grey[300],
                  ),
                ),
            ],
          ),
        );
      }).toList(),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
