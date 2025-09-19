import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../auth/providers/auth_provider.dart';
import '../../technisians/widgets/widgets.dart' show TechnicianSection;
import '../models/admin_dashboard_data.dart';
import '../providers/admin_dashboard_provider.dart';
import '../widgets/stat_card.dart';
import '../widgets/recent_tickets_section.dart';

/// Main admin dashboard view
class AdminView extends ConsumerWidget {
  const AdminView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final adminDashboard = ref.watch(adminDashboardNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => ref.read(authProvider.notifier).logout(),
            icon: const Icon(Icons.logout),
          ),
        ],
        title: Text(
          'Admin Dashboard',
          style: TextStyle(
            fontSize: context.sp(18),
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
      ),
      body: adminDashboard.when(
        data: (data) => _buildDashboard(context, data),
        error: (error, stackTrace) => _buildError(
          context,
          error,
          () => ref.invalidate(adminDashboardNotifierProvider),
        ),
        loading: () => _buildLoading(context),
      ),
    );
  }

  Widget _buildDashboard(BuildContext context, AdminDashboardData data) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(context.r(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildWelcomeSection(context),
          SizedBox(height: context.r(24)),
          _buildStatsGrid(context, data.stats),
          SizedBox(height: context.r(24)),
          _buildMainContent(context, data),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(context.r(20)),
        child: Row(
          children: [
            CircleAvatar(
              radius: context.r(30),
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Icon(
                Icons.admin_panel_settings,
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
                    'Welcome back, Admin!',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: context.sp(20),
                    ),
                  ),
                  SizedBox(height: context.r(8)),
                  Text(
                    'Here\'s what\'s happening with your gym management system today.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: context.sp(14),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context, DashboardStats stats) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: context.r(1),
      mainAxisSpacing: context.r(1),
      childAspectRatio: 1.0,
      children: [
        StatCard(
          title: 'Total Tickets',
          value: stats.totalTickets.toString(),
          icon: Icons.assignment,
          color: Colors.blue,
          subtitle: '${stats.openTickets} open',
        ),
        StatCard(
          title: 'Total Revenue',
          value: '\$${stats.totalRevenue.toStringAsFixed(0)}',
          icon: Icons.attach_money,
          color: Colors.green,
          subtitle: 'This month: \$${stats.monthlyRevenue.toStringAsFixed(0)}',
        ),
        StatCard(
          title: 'Customers',
          value: stats.totalCustomers.toString(),
          icon: Icons.people,
          color: Colors.orange,
          subtitle: 'Active members',
        ),
        StatCard(
          title: 'Technicians',
          value: stats.totalTechnicians.toString(),
          icon: Icons.engineering,
          color: Colors.purple,
          subtitle: '${stats.activeSessions} active',
        ),
      ],
    );
  }

  Widget _buildMainContent(BuildContext context, AdminDashboardData data) {
    return Column(
      children: [
        const RecentTicketsSection(),
        SizedBox(height: context.r(24)),
        TechnicianSection(),
      ],
    );
  }

  Widget _buildError(BuildContext context, Object error, VoidCallback onRetry) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              'Something went wrong',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Unable to load dashboard data',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoading(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Loading dashboard...'),
        ],
      ),
    );
  }
}
