import 'package:appwrite/appwrite.dart';
import 'package:gym_management/config/appwrite_config.dart';
import 'package:gym_management/providers/providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/admin_stats.dart';

part 'admin_stats_provider.g.dart';

@riverpod
class AdminStatsP extends _$AdminStatsP {
  @override
  Future<AdminStats> build() async {
    final databases = ref.read(appwriteDatabaseProvider);
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0, 23, 59, 59);

    // Parallel queries for better performance using Tables API
    final futures = await Future.wait([
      // Total tickets count
      databases.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.serviceTicketsCollectionId,
        queries: [Query.limit(1)], // We only need the total count
      ),

      // Open tickets count
      databases.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.serviceTicketsCollectionId,
        queries: [Query.equal('status', 'open'), Query.limit(1)],
      ),

      // Completed tickets count
      databases.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.serviceTicketsCollectionId,
        queries: [Query.equal('status', 'completed'), Query.limit(1)],
      ),

      // Total customers count
      databases.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.profileCollectionId,
        queries: [Query.equal('role', 'CUSTOMER'), Query.limit(1)],
      ),

      // Total technicians count
      databases.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.profileCollectionId,
        queries: [Query.equal('role', 'TECHNICIAN'), Query.limit(1)],
      ),

      // Monthly completed tickets for revenue calculation
      databases.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.serviceTicketsCollectionId,
        queries: [
          Query.equal('status', 'completed'),
          Query.greaterThanEqual('\$createdAt', startOfMonth.toIso8601String()),
          Query.lessThanEqual('\$createdAt', endOfMonth.toIso8601String()),
        ],
      ),

      // Recent tickets for active sessions (tickets updated in last 24 hours)
      databases.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.serviceTicketsCollectionId,
        queries: [
          Query.greaterThanEqual(
            '\$updatedAt',
            DateTime.now()
                .subtract(const Duration(hours: 24))
                .toIso8601String(),
          ),
        ],
      ),

      // Get all completed tickets to calculate actual revenue
      databases.listRows(
        databaseId: AppwriteConfig.databaseId,
        tableId: AppwriteConfig.serviceTicketsCollectionId,
        queries: [Query.equal('status', 'completed')],
      ),
    ]);

    // Extract counts from the results
    final totalTickets = futures[0].total;
    final openTickets = futures[1].total;
    final completedTickets = futures[2].total;
    final totalCustomers = futures[3].total;
    final totalTechnicians = futures[4].total;
    final monthlyCompletedTickets = futures[5].rows;
    final recentTickets = futures[6].rows;
    final allCompletedTickets = futures[7].rows;

    // Calculate revenue based on ticket priority (more realistic approach)
    // Priority-based pricing: low=50, medium=100, high=200, urgent=300, critical=500
    double calculateTicketValue(String priority) {
      switch (priority) {
        case 'low':
          return 50.0;
        case 'medium':
          return 100.0;
        case 'high':
          return 200.0;
        case 'urgent':
          return 300.0;
        case 'critical':
          return 500.0;
        default:
          return 100.0; // Default to medium priority
      }
    }

    // Calculate total revenue from all completed tickets
    double totalRevenue = 0.0;
    for (final ticket in allCompletedTickets) {
      final priority = ticket.data['priority'] as String? ?? 'medium';
      totalRevenue += calculateTicketValue(priority);
    }

    // Calculate monthly revenue from monthly completed tickets
    double monthlyRevenue = 0.0;
    for (final ticket in monthlyCompletedTickets) {
      final priority = ticket.data['priority'] as String? ?? 'medium';
      monthlyRevenue += calculateTicketValue(priority);
    }

    // Calculate active sessions (tickets updated in last 24 hours)
    // This gives us an indication of system activity
    final activeSessions = recentTickets.length;

    return AdminStats(
      totalTickets: totalTickets,
      openTickets: openTickets,
      completedTickets: completedTickets,
      totalCustomers: totalCustomers,
      totalTechnicians: totalTechnicians,
      totalRevenue: totalRevenue,
      monthlyRevenue: monthlyRevenue,
      activeSessions: activeSessions,
    );
  }
}
