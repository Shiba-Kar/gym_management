class AdminDashboardData {
  final DashboardStats stats;
  final List<RecentTicket> recentTickets;
  final List<TechnicianStatus> technicianStatuses;
  final List<SystemAlert> systemAlerts;
  final List<RevenueData> revenueData;

  const AdminDashboardData({
    required this.stats,
    required this.recentTickets,
    required this.technicianStatuses,
    required this.systemAlerts,
    required this.revenueData,
  });
}

class DashboardStats {
  final int totalTickets;
  final int openTickets;
  final int completedTickets;
  final int totalCustomers;
  final int totalTechnicians;
  final double totalRevenue;
  final double monthlyRevenue;
  final int activeSessions;

  const DashboardStats({
    required this.totalTickets,
    required this.openTickets,
    required this.completedTickets,
    required this.totalCustomers,
    required this.totalTechnicians,
    required this.totalRevenue,
    required this.monthlyRevenue,
    required this.activeSessions,
  });
}

class RecentTicket {
  final String id;
  final String title;
  final String status;
  final String priority;
  final String customerName;
  final DateTime createdAt;
  final String? technicianName;

  const RecentTicket({
    required this.id,
    required this.title,
    required this.status,
    required this.priority,
    required this.customerName,
    required this.createdAt,
    this.technicianName,
  });
}

class TechnicianStatus {
  final String id;
  final String name;
  final String status;
  final int activeTickets;
  final DateTime lastSeen;
  final bool isOnline;

  const TechnicianStatus({
    required this.id,
    required this.name,
    required this.status,
    required this.activeTickets,
    required this.lastSeen,
    required this.isOnline,
  });
}

class SystemAlert {
  final String id;
  final String title;
  final String message;
  final String severity;
  final DateTime timestamp;
  final bool isRead;

  const SystemAlert({
    required this.id,
    required this.title,
    required this.message,
    required this.severity,
    required this.timestamp,
    required this.isRead,
  });
}

class RevenueData {
  final String period;
  final double amount;
  final int ticketCount;

  const RevenueData({
    required this.period,
    required this.amount,
    required this.ticketCount,
  });
}
