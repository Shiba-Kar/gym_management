import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../auth/providers/auth_provider.dart';
import '../../technisians/widgets/widgets.dart' show TechnicianSection;
import '../providers/admin_dashboard_provider.dart';
import '../widgets/widgets.dart';

class AdminView extends ConsumerWidget {
  const AdminView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardAsync = ref.watch(adminDashboardNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              ref.read(authProvider.notifier).logout();
            },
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
      body: dashboardAsync.when(
        data: (data) => _buildDashboard(context, data),
        error: (error, stackTrace) => const Center(child: Text('Error')),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }

  Widget _buildDashboard(BuildContext context, dynamic dashboardData) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(context.r(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildWelcomeSection(context),
          SizedBox(height: context.r(24)),
          _buildStatsGrid(context, dashboardData.stats),
          SizedBox(height: context.r(24)),
          _buildMainContent(context, dashboardData),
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

  Widget _buildStatsGrid(BuildContext context, dynamic stats) {
    // Mobile-only grid layout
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

  Widget _buildMainContent(BuildContext context, dynamic dashboardData) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Use ScreenUtil for responsive breakpoints
        final screenWidth = MediaQuery.of(context).size.width;

        if (screenWidth > 1200) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    RecentTicketsCard(tickets: dashboardData.recentTickets),
                  ],
                ),
              ),
              SizedBox(width: context.r(24)),
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    TechnicianSection(),
                    SizedBox(height: context.r(24)),
                    RevenueChartCard(revenueData: dashboardData.revenueData),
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
                    RecentTicketsCard(tickets: dashboardData.recentTickets),
                    SizedBox(height: context.r(24)),
                    TechnicianSection(),
                  ],
                ),
              ),
              SizedBox(width: context.r(24)),
              Expanded(
                child: Column(children: [SizedBox(height: context.r(24))]),
              ),
            ],
          );
        } else {
          // Mobile layout
          return Column(
            children: [
              RecentTicketsCard(tickets: dashboardData.recentTickets),
              SizedBox(height: context.r(24)),
              TechnicianSection(),
              SizedBox(height: context.r(24)),
            ],
          );
        }
      },
    );
  }
}
