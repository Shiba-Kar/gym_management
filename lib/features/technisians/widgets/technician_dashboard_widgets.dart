import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_management/router/routes.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../models/technician_dashboard_data.dart';
import '../providers/providers.dart';
import '../../models/models.dart';

class TechnicianStatsCard extends StatelessWidget {
  final TechnicianStats stats;
  final VoidCallback? onAvailabilityToggle;

  const TechnicianStatsCard({
    super.key,
    required this.stats,
    this.onAvailabilityToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(context.r(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Work Overview',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: context.sp(18),
                  ),
                ),
                Switch(
                  value: stats.isAvailable,
                  onChanged: (value) => onAvailabilityToggle?.call(),
                  activeThumbColor: Colors.green,
                ),
              ],
            ),
            SizedBox(height: context.r(16)),
            Row(
              children: [
                Expanded(
                  child: _buildStatItem(
                    context,
                    'Total Tickets',
                    stats.totalAssignedTickets.toString(),
                    Icons.assignment,
                    Colors.blue,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    context,
                    'In Progress',
                    stats.inProgressTickets.toString(),
                    Icons.engineering,
                    Colors.orange,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    context,
                    'Completed',
                    stats.completedTickets.toString(),
                    Icons.check_circle,
                    Colors.green,
                  ),
                ),
                Expanded(
                  child: _buildStatItem(
                    context,
                    'Work Hours',
                    '${stats.totalWorkHours}h',
                    Icons.access_time,
                    Colors.purple,
                  ),
                ),
              ],
            ),
            SizedBox(height: context.r(16)),
            Row(
              children: [
                Expanded(
                  child: _buildMetricItem(
                    context,
                    'Avg Resolution',
                    '${stats.averageResolutionTime}h',
                    Icons.timer,
                  ),
                ),
                Expanded(
                  child: _buildMetricItem(
                    context,
                    'Customer Rating',
                    '${stats.customerSatisfactionScore}/5',
                    Icons.star,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, size: context.r(24), color: color),
        SizedBox(height: context.r(8)),
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: color,
            fontSize: context.sp(20),
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontSize: context.sp(12),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildMetricItem(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Column(
      children: [
        Icon(
          icon,
          size: context.r(20),
          color: Theme.of(context).colorScheme.primary,
        ),
        SizedBox(height: context.r(4)),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: context.sp(16),
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
            fontSize: context.sp(11),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class AssignedTicketsCard extends ConsumerWidget {
  final Function(CustomerTicket)? onTicketTap;

  const AssignedTicketsCard({super.key, this.onTicketTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ticketsAsync = ref.watch(technicianTicketsProvider);

    return Card(
      child: Padding(
        padding: EdgeInsets.all(context.r(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Assigned Tickets',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: context.sp(18),
                  ),
                ),
                ticketsAsync.when(
                  data: (tickets) {
                    return Row(
                      children: [
                        Text(
                          '${tickets.length} total',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                                fontSize: context.sp(14),
                              ),
                        ),
                        TextButton(
                          onPressed: () =>
                              context.push(TechnicianTicketsRoute().location),
                          child: Text('View All'),
                        ),
                      ],
                    );
                  },
                  loading: () => const SizedBox.shrink(),
                  error: (_, __) => const SizedBox.shrink(),
                ),
              ],
            ),
            SizedBox(height: context.r(16)),
            ticketsAsync.when(
              data: (tickets) {
                if (tickets.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(context.r(32)),
                      child: Column(
                        children: [
                          Icon(
                            Icons.assignment_outlined,
                            size: context.r(48),
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurfaceVariant,
                          ),
                          SizedBox(height: context.r(16)),
                          Text(
                            'No tickets assigned',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurfaceVariant,
                                ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: tickets.length,
                  separatorBuilder: (context, index) =>
                      Divider(height: context.r(16), thickness: 1),
                  itemBuilder: (context, index) {
                    final ticket = tickets[index];
                    return _buildTicketItem(context, ticket);
                  },
                );
              },
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: CircularProgressIndicator(),
                ),
              ),
              error: (error, stackTrace) => Center(
                child: Padding(
                  padding: EdgeInsets.all(context.r(32)),
                  child: Column(
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: context.r(48),
                        color: Colors.red,
                      ),
                      SizedBox(height: context.r(16)),
                      Text(
                        'Error loading tickets',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyLarge?.copyWith(color: Colors.red),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketItem(BuildContext context, CustomerTicket ticket) {
    return InkWell(
      onTap: () => onTicketTap?.call(ticket),
      borderRadius: BorderRadius.circular(context.r(8)),
      child: Padding(
        padding: EdgeInsets.all(context.r(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    ticket.issueDescription,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: context.sp(16),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                _buildStatusChip(context, ticket.status),
              ],
            ),
            SizedBox(height: context.r(8)),
            Row(
              children: [
                _buildPriorityBadge(context, ticket.priority),
                SizedBox(width: context.r(8)),
                Text(
                  ticket.ticketNumber,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: context.sp(12),
                  ),
                ),
              ],
            ),
            SizedBox(height: context.r(8)),
            Row(
              children: [
                Icon(
                  Icons.person,
                  size: context.r(16),
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                SizedBox(width: context.r(4)),
                Expanded(
                  child: Text(
                    ticket.profile?.name ?? 'Unknown Customer',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(fontSize: context.sp(14)),
                  ),
                ),
              ],
            ),
            SizedBox(height: context.r(4)),
            Row(
              children: [
                Icon(
                  Icons.location_on,
                  size: context.r(16),
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                SizedBox(width: context.r(4)),
                Expanded(
                  child: Text(
                    ticket.location,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(fontSize: context.sp(14)),
                  ),
                ),
              ],
            ),
            SizedBox(height: context.r(8)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  ticket.scheduledDate != null
                      ? 'Scheduled: ${_formatDate(ticket.scheduledDate!)}'
                      : 'No schedule',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: context.sp(12),
                  ),
                ),
                Text(
                  timeago.format(ticket.createdAt),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: context.sp(12),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(BuildContext context, TicketStatus status) {
    Color color;
    String label;

    switch (status) {
      case TicketStatus.open:
        color = Colors.orange;
        label = 'Open';
        break;
      case TicketStatus.assigned:
        color = Colors.blue;
        label = 'Assigned';
        break;
      case TicketStatus.in_progress:
        color = Colors.purple;
        label = 'In Progress';
        break;
      case TicketStatus.completed:
        color = Colors.green;
        label = 'Completed';
        break;
      case TicketStatus.cancelled:
        color = Colors.red;
        label = 'Cancelled';
        break;
      case TicketStatus.on_hold:
        color = Colors.grey;
        label = 'On Hold';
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
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: context.sp(11),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildPriorityBadge(BuildContext context, TicketPriority priority) {
    Color color;
    String label;

    switch (priority) {
      case TicketPriority.low:
        color = Colors.green;
        label = 'L';
        break;
      case TicketPriority.medium:
        color = Colors.orange;
        label = 'M';
        break;
      case TicketPriority.high:
        color = Colors.red;
        label = 'H';
        break;
      case TicketPriority.urgent:
        color = Colors.purple;
        label = 'U';
        break;
      case TicketPriority.critical:
        color = Colors.red.shade800;
        label = 'C';
        break;
    }

    return Container(
      width: context.r(20),
      height: context.r(20),
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontSize: context.sp(10),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
