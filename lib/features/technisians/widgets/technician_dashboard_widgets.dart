import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../models/technician_dashboard_data.dart';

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
        Icon(
          icon,
          size: context.r(24),
          color: color,
        ),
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

class AssignedTicketsCard extends StatelessWidget {
  final List<AssignedTicket> tickets;
  final Function(AssignedTicket)? onTicketTap;

  const AssignedTicketsCard({
    super.key,
    required this.tickets,
    this.onTicketTap,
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
                  'Assigned Tickets',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: context.sp(18),
                  ),
                ),
                Text(
                  '${tickets.length} total',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: context.sp(14),
                  ),
                ),
              ],
            ),
            SizedBox(height: context.r(16)),
            if (tickets.isEmpty)
              Center(
                child: Padding(
                  padding: EdgeInsets.all(context.r(32)),
                  child: Column(
                    children: [
                      Icon(
                        Icons.assignment_outlined,
                        size: context.r(48),
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      SizedBox(height: context.r(16)),
                      Text(
                        'No tickets assigned',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: tickets.length,
                separatorBuilder: (context, index) => Divider(
                  height: context.r(16),
                  thickness: 1,
                ),
                itemBuilder: (context, index) {
                  final ticket = tickets[index];
                  return _buildTicketItem(context, ticket);
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketItem(BuildContext context, AssignedTicket ticket) {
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
                    ticket.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: context.sp(16),
                    ),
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
                    ticket.customerName,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: context.sp(14),
                    ),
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
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: context.sp(14),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: context.r(8)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Scheduled: ${_formatDate(ticket.scheduledDate)}',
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

  Widget _buildStatusChip(BuildContext context, String status) {
    Color color;
    String label;
    
    switch (status) {
      case 'open':
        color = Colors.orange;
        label = 'Open';
        break;
      case 'assigned':
        color = Colors.blue;
        label = 'Assigned';
        break;
      case 'in_progress':
        color = Colors.purple;
        label = 'In Progress';
        break;
      case 'completed':
        color = Colors.green;
        label = 'Completed';
        break;
      default:
        color = Colors.grey;
        label = status;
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

  Widget _buildPriorityBadge(BuildContext context, String priority) {
    Color color;
    String label;
    
    switch (priority) {
      case 'low':
        color = Colors.green;
        label = 'L';
        break;
      case 'medium':
        color = Colors.orange;
        label = 'M';
        break;
      case 'high':
        color = Colors.red;
        label = 'H';
        break;
      case 'urgent':
        color = Colors.purple;
        label = 'U';
        break;
      default:
        color = Colors.grey;
        label = priority[0].toUpperCase();
    }

    return Container(
      width: context.r(20),
      height: context.r(20),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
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

class WorkLogsCard extends StatelessWidget {
  final List<WorkLog> workLogs;

  const WorkLogsCard({
    super.key,
    required this.workLogs,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(context.r(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Recent Work Logs',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: context.sp(18),
              ),
            ),
            SizedBox(height: context.r(16)),
            if (workLogs.isEmpty)
              Center(
                child: Padding(
                  padding: EdgeInsets.all(context.r(32)),
                  child: Column(
                    children: [
                      Icon(
                        Icons.work_outline,
                        size: context.r(48),
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      SizedBox(height: context.r(16)),
                      Text(
                        'No work logs yet',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: workLogs.length,
                separatorBuilder: (context, index) => Divider(
                  height: context.r(12),
                  thickness: 1,
                ),
                itemBuilder: (context, index) {
                  final workLog = workLogs[index];
                  return _buildWorkLogItem(context, workLog);
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkLogItem(BuildContext context, WorkLog workLog) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: context.r(8),
          height: context.r(8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: context.r(12)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _formatAction(workLog.action),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: context.sp(14),
                    ),
                  ),
                  Text(
                    timeago.format(workLog.timestamp),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: context.sp(11),
                    ),
                  ),
                ],
              ),
              if (workLog.notes.isNotEmpty) ...[
                SizedBox(height: context.r(4)),
                Text(
                  workLog.notes,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: context.sp(13),
                  ),
                ),
              ],
              if (workLog.location != null) ...[
                SizedBox(height: context.r(4)),
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      size: context.r(12),
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    SizedBox(width: context.r(4)),
                    Expanded(
                      child: Text(
                        workLog.location!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          fontSize: context.sp(11),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  String _formatAction(String action) {
    switch (action) {
      case 'check_in':
        return 'Checked In';
      case 'check_out':
        return 'Checked Out';
      case 'start_work':
        return 'Started Work';
      case 'pause_work':
        return 'Paused Work';
      case 'resume_work':
        return 'Resumed Work';
      case 'complete_work':
        return 'Completed Work';
      case 'add_note':
        return 'Added Note';
      default:
        return action.replaceAll('_', ' ').toUpperCase();
    }
  }
}

class PerformanceMetricsCard extends StatelessWidget {
  final List<PerformanceMetric> metrics;

  const PerformanceMetricsCard({
    super.key,
    required this.metrics,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(context.r(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Performance Metrics',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: context.sp(18),
              ),
            ),
            SizedBox(height: context.r(16)),
            if (metrics.isEmpty)
              Center(
                child: Padding(
                  padding: EdgeInsets.all(context.r(32)),
                  child: Column(
                    children: [
                      Icon(
                        Icons.analytics_outlined,
                        size: context.r(48),
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      SizedBox(height: context.r(16)),
                      Text(
                        'No metrics available',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: metrics.length,
                separatorBuilder: (context, index) => Divider(
                  height: context.r(16),
                  thickness: 1,
                ),
                itemBuilder: (context, index) {
                  final metric = metrics[index];
                  return _buildMetricItem(context, metric);
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricItem(BuildContext context, PerformanceMetric metric) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            metric.metricName,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: context.sp(14),
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                '${metric.value} ${metric.unit}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: context.sp(16),
                ),
              ),
              SizedBox(width: context.r(8)),
              _buildTrendIcon(metric.trend),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTrendIcon(String trend) {
    IconData icon;
    Color color;
    
    switch (trend) {
      case 'up':
        icon = Icons.trending_up;
        color = Colors.green;
        break;
      case 'down':
        icon = Icons.trending_down;
        color = Colors.red;
        break;
      default:
        icon = Icons.trending_flat;
        color = Colors.grey;
    }

    return Icon(
      icon,
      size: 16,
      color: color,
    );
  }
}
