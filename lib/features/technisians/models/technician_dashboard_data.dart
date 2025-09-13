class TechnicianDashboardData {
  final TechnicianStats stats;
  final List<AssignedTicket> assignedTickets;
  final List<WorkLog> recentWorkLogs;
  final List<UpcomingSchedule> upcomingSchedules;
  final List<PerformanceMetric> performanceMetrics;

  const TechnicianDashboardData({
    required this.stats,
    required this.assignedTickets,
    required this.recentWorkLogs,
    required this.upcomingSchedules,
    required this.performanceMetrics,
  });
}

class TechnicianStats {
  final int totalAssignedTickets;
  final int openTickets;
  final int inProgressTickets;
  final int completedTickets;
  final int totalWorkHours;
  final double averageResolutionTime;
  final int customerSatisfactionScore;
  final bool isAvailable;

  const TechnicianStats({
    required this.totalAssignedTickets,
    required this.openTickets,
    required this.inProgressTickets,
    required this.completedTickets,
    required this.totalWorkHours,
    required this.averageResolutionTime,
    required this.customerSatisfactionScore,
    required this.isAvailable,
  });
}

class AssignedTicket {
  final String id;
  final String ticketNumber;
  final String title;
  final String status;
  final String priority;
  final String customerName;
  final String customerPhone;
  final String location;
  final DateTime scheduledDate;
  final DateTime createdAt;
  final String? issueDescription;
  final String? equipmentDetails;

  const AssignedTicket({
    required this.id,
    required this.ticketNumber,
    required this.title,
    required this.status,
    required this.priority,
    required this.customerName,
    required this.customerPhone,
    required this.location,
    required this.scheduledDate,
    required this.createdAt,
    this.issueDescription,
    this.equipmentDetails,
  });
}

class WorkLog {
  final String id;
  final String ticketId;
  final String action;
  final String notes;
  final DateTime timestamp;
  final String? location;
  final int? durationMinutes;

  const WorkLog({
    required this.id,
    required this.ticketId,
    required this.action,
    required this.notes,
    required this.timestamp,
    this.location,
    this.durationMinutes,
  });
}

class UpcomingSchedule {
  final String id;
  final String ticketNumber;
  final String customerName;
  final String location;
  final DateTime scheduledTime;
  final String priority;
  final String? notes;

  const UpcomingSchedule({
    required this.id,
    required this.ticketNumber,
    required this.customerName,
    required this.location,
    required this.scheduledTime,
    required this.priority,
    this.notes,
  });
}

class PerformanceMetric {
  final String metricName;
  final double value;
  final String unit;
  final String trend; // 'up', 'down', 'stable'
  final double? previousValue;

  const PerformanceMetric({
    required this.metricName,
    required this.value,
    required this.unit,
    required this.trend,
    this.previousValue,
  });
}
