import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/admin_dashboard_data.dart';

part 'admin_dashboard_provider.g.dart';

@riverpod
class AdminDashboardNotifier extends _$AdminDashboardNotifier {
  @override
  Future<AdminDashboardData> build() async {
    // TODO: Replace with actual API call
    return await _getMockData();
  }

  Future<void> refreshData() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _getMockData());
  }

  Future<AdminDashboardData> _getMockData() async {
    return AdminDashboardData(
      stats: DashboardStats(
        totalTickets: 156,
        openTickets: 23,
        completedTickets: 98,
        totalCustomers: 89,
        totalTechnicians: 12,
        totalRevenue: 45600.0,
        monthlyRevenue: 8900.0,
        activeSessions: 8,
      ),
      recentTickets: [
        RecentTicket(
          id: '1',
          title: 'Equipment Maintenance Required',
          status: 'open',
          priority: 'high',
          customerName: 'John Smith',
          createdAt: DateTime.now().subtract(const Duration(hours: 2)),
          technicianName: null,
        ),
        RecentTicket(
          id: '2',
          title: 'Membership Renewal Issue',
          status: 'assigned',
          priority: 'medium',
          customerName: 'Sarah Johnson',
          createdAt: DateTime.now().subtract(const Duration(hours: 4)),
          technicianName: 'Mike Wilson',
        ),
        RecentTicket(
          id: '3',
          title: 'Payment Processing Error',
          status: 'in_progress',
          priority: 'urgent',
          customerName: 'David Brown',
          createdAt: DateTime.now().subtract(const Duration(hours: 6)),
          technicianName: 'Lisa Chen',
        ),
      ],
      technicianStatuses: [
        TechnicianStatus(
          id: '1',
          name: 'Mike Wilson',
          status: 'available',
          activeTickets: 3,
          lastSeen: DateTime.now().subtract(const Duration(minutes: 15)),
          isOnline: true,
        ),
        TechnicianStatus(
          id: '2',
          name: 'Lisa Chen',
          status: 'busy',
          activeTickets: 5,
          lastSeen: DateTime.now().subtract(const Duration(minutes: 5)),
          isOnline: true,
        ),
        TechnicianStatus(
          id: '3',
          name: 'Alex Rodriguez',
          status: 'offline',
          activeTickets: 0,
          lastSeen: DateTime.now().subtract(const Duration(hours: 2)),
          isOnline: false,
        ),
      ],
      systemAlerts: [
        SystemAlert(
          id: '1',
          title: 'High CPU Usage',
          message: 'Server CPU usage is above 80%',
          severity: 'warning',
          timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
          isRead: false,
        ),
        SystemAlert(
          id: '2',
          title: 'Database Backup Completed',
          message: 'Daily backup completed successfully',
          severity: 'info',
          timestamp: DateTime.now().subtract(const Duration(hours: 1)),
          isRead: true,
        ),
      ],
      revenueData: [
        RevenueData(
          period: 'Jan',
          amount: 7200.0,
          ticketCount: 45,
        ),
        RevenueData(
          period: 'Feb',
          amount: 8100.0,
          ticketCount: 52,
        ),
        RevenueData(
          period: 'Mar',
          amount: 8900.0,
          ticketCount: 59,
        ),
      ],
    );
  }
}
