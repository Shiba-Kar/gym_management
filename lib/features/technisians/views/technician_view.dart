import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/technician_dashboard_provider.dart';
import '../widgets/widgets.dart';

class TechnicianView extends ConsumerWidget {
  const TechnicianView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardAsync = ref.watch(technicianDashboardNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => _showLogoutDialog(context, ref),
            icon: const Icon(Icons.logout),
          ),
          IconButton(
            onPressed: () => context.push('/profile'),
            icon: const Icon(Icons.person),
          ),
        ],
        title: Text(
          'Technician Dashboard',
          style: TextStyle(
            fontSize: context.sp(18),
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
      ),
      body: dashboardAsync.when(
        data: (data) => _buildDashboard(context, ref, data),
        error: (error, stackTrace) => _buildErrorView(context, error),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }

  Widget _buildDashboard(
    BuildContext context,
    WidgetRef ref,
    dynamic dashboardData,
  ) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(context.r(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildWelcomeSection(context, dashboardData.stats),
          SizedBox(height: context.r(24)),
          _buildStatsCard(context, ref, dashboardData.stats),
          SizedBox(height: context.r(24)),
          _buildMainContent(context, ref, dashboardData),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection(BuildContext context, dynamic stats) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(context.r(20)),
        child: Row(
          children: [
            CircleAvatar(
              radius: context.r(30),
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Icon(
                Icons.engineering,
                size: context.r(30),
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
            SizedBox(width: context.r(20)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome back, Technician!',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: context.sp(20),
                    ),
                  ),
                  SizedBox(height: context.r(8)),
                  Text(
                    'You have ${stats.openTickets} open tickets and ${stats.inProgressTickets} in progress.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: context.sp(14),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: context.r(12),
                vertical: context.r(6),
              ),
              decoration: BoxDecoration(
                color: stats.isAvailable ? Colors.green : Colors.red,
                borderRadius: BorderRadius.circular(context.r(16)),
              ),
              child: Text(
                stats.isAvailable ? 'Available' : 'Busy',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: context.sp(12),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsCard(BuildContext context, WidgetRef ref, dynamic stats) {
    return TechnicianStatsCard(
      stats: stats,
      onAvailabilityToggle: () {
        ref
            .read(technicianDashboardNotifierProvider.notifier)
            .updateAvailability(!stats.isAvailable);
      },
    );
  }

  Widget _buildMainContent(
    BuildContext context,
    WidgetRef ref,
    dynamic dashboardData,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.of(context).size.width;

        if (screenWidth > 1200) {
          // Desktop layout
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    AssignedTicketsCard(
                      tickets: dashboardData.assignedTickets,
                      onTicketTap: (ticket) =>
                          _showTicketDetails(context, ref, ticket),
                    ),
                    SizedBox(height: context.r(24)),
                    WorkLogsCard(workLogs: dashboardData.recentWorkLogs),
                  ],
                ),
              ),
              SizedBox(width: context.r(24)),
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    PerformanceMetricsCard(
                      metrics: dashboardData.performanceMetrics,
                    ),
                    SizedBox(height: context.r(24)),
                    _buildQuickActionsCard(context, ref),
                  ],
                ),
              ),
            ],
          );
        } else if (screenWidth > 800) {
          // Tablet layout
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: [
                    AssignedTicketsCard(
                      tickets: dashboardData.assignedTickets,
                      onTicketTap: (ticket) =>
                          _showTicketDetails(context, ref, ticket),
                    ),
                    SizedBox(height: context.r(24)),
                    WorkLogsCard(workLogs: dashboardData.recentWorkLogs),
                  ],
                ),
              ),
              SizedBox(width: context.r(24)),
              Expanded(
                child: Column(
                  children: [
                    PerformanceMetricsCard(
                      metrics: dashboardData.performanceMetrics,
                    ),
                    SizedBox(height: context.r(24)),
                    _buildQuickActionsCard(context, ref),
                  ],
                ),
              ),
            ],
          );
        } else {
          // Mobile layout
          return Column(
            children: [
              AssignedTicketsCard(
                tickets: dashboardData.assignedTickets,
                onTicketTap: (ticket) =>
                    _showTicketDetails(context, ref, ticket),
              ),
              SizedBox(height: context.r(24)),
              WorkLogsCard(workLogs: dashboardData.recentWorkLogs),
              SizedBox(height: context.r(24)),
              PerformanceMetricsCard(metrics: dashboardData.performanceMetrics),
              SizedBox(height: context.r(24)),
              _buildQuickActionsCard(context, ref),
            ],
          );
        }
      },
    );
  }

  Widget _buildQuickActionsCard(BuildContext context, WidgetRef ref) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(context.r(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Actions',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: context.sp(18),
              ),
            ),
            SizedBox(height: context.r(16)),
            Wrap(
              spacing: context.r(12),
              runSpacing: context.r(12),
              children: [
                _buildActionButton(
                  context,
                  'Add Work Log',
                  Icons.add_task,
                  Colors.blue,
                  () => _showAddWorkLogDialog(context, ref),
                ),
                _buildActionButton(
                  context,
                  'Check In',
                  Icons.login,
                  Colors.green,
                  () => _showCheckInDialog(context, ref),
                ),
                _buildActionButton(
                  context,
                  'Check Out',
                  Icons.logout,
                  Colors.orange,
                  () => _showCheckOutDialog(context, ref),
                ),
                _buildActionButton(
                  context,
                  'Update Status',
                  Icons.update,
                  Colors.purple,
                  () => _showUpdateStatusDialog(context, ref),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    String label,
    IconData icon,
    Color color,
    VoidCallback onPressed,
  ) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(context.r(8)),
      child: Container(
        padding: EdgeInsets.all(context.r(16)),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(context.r(8)),
          border: Border.all(color: color, width: 1),
        ),
        child: Column(
          children: [
            Icon(icon, size: context.r(24), color: color),
            SizedBox(height: context.r(8)),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: context.sp(12),
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorView(BuildContext context, Object error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: context.r(64),
            color: Theme.of(context).colorScheme.error,
          ),
          SizedBox(height: context.r(16)),
          Text(
            'Something went wrong',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Theme.of(context).colorScheme.error,
            ),
          ),
          SizedBox(height: context.r(8)),
          Text(
            error.toString(),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog<bool?>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => context.pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.pop(true);
              ref.read(authProvider.notifier).logout();
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _showTicketDetails(BuildContext context, WidgetRef ref, dynamic ticket) {
    // Show ticket details dialog or navigate to ticket detail page
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Ticket: ${ticket.ticketNumber}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title: ${ticket.title}'),
            Text('Customer: ${ticket.customerName}'),
            Text('Location: ${ticket.location}'),
            Text('Status: ${ticket.status}'),
            Text('Priority: ${ticket.priority}'),
            if (ticket.issueDescription != null)
              Text('Issue: ${ticket.issueDescription}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showAddWorkLogDialog(BuildContext context, WidgetRef ref) {
    // Show add work log dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Work Log'),
        content: const Text('Work log functionality will be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showCheckInDialog(BuildContext context, WidgetRef ref) {
    // Show check-in dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Check In'),
        content: const Text('Check-in functionality will be implemented here.'),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showCheckOutDialog(BuildContext context, WidgetRef ref) {
    // Show check-out dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Check Out'),
        content: const Text(
          'Check-out functionality will be implemented here.',
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showUpdateStatusDialog(BuildContext context, WidgetRef ref) {
    // Show update status dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Status'),
        content: const Text(
          'Status update functionality will be implemented here.',
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
