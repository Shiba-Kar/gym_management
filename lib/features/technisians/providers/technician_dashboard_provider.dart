import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../config/utils.dart';
import '../../../providers/providers.dart';
import '../models/technician_dashboard_data.dart';
import '../services/tec_service.dart';

part 'technician_dashboard_provider.g.dart';

@Riverpod(keepAlive: false)
class TechnicianDashboardNotifier extends _$TechnicianDashboardNotifier {
  late TecService _tecService;

  @override
  Future<TechnicianDashboardData> build() async {
    Utils.debLog("Technician dashboard provider initialized");
    _tecService = TecService(
      ref.read(appwriteDatabaseProvider),
      ref.read(appwriteStorageProvider),
      ref.read(appwriteFunctionProvider),
    );

    // Initialize real-time updates
    _initRealTime();

    // Return mock data for now - replace with actual API calls
    return _getMockDashboardData();
  }

  Future<void> _initRealTime() async {
    // Subscribe to real-time updates for assigned tickets
    // This will be implemented when the real-time service is ready
    Utils.debLog("Real-time updates initialized for technician dashboard");
  }

  Future<void> updateAvailability(bool isAvailable) async {
    try {
      // Update technician availability status
      await _tecService.updateTechnicianAvailability(isAvailable);

      // Refresh dashboard data
      ref.invalidateSelf();

      Utils.debLog("Technician availability updated: $isAvailable");
    } catch (e) {
      Utils.debLog("Error updating availability: $e");
      rethrow;
    }
  }

  Future<void> updateTicketStatus(String ticketId, String newStatus) async {
    try {
      // Update ticket status
      await _tecService.updateTicketStatus(ticketId, newStatus);

      // Refresh dashboard data
      ref.invalidateSelf();

      Utils.debLog("Ticket status updated: $ticketId -> $newStatus");
    } catch (e) {
      Utils.debLog("Error updating ticket status: $e");
      rethrow;
    }
  }

  Future<void> addWorkLog(String ticketId, String action, String notes) async {
    try {
      // Add work log entry
      await _tecService.addWorkLog(ticketId, action, notes);

      // Refresh dashboard data
      ref.invalidateSelf();

      Utils.debLog("Work log added for ticket: $ticketId");
    } catch (e) {
      Utils.debLog("Error adding work log: $e");
      rethrow;
    }
  }

  Future<void> checkInToTicket(String ticketId, String location) async {
    try {
      await _tecService.checkInToTicket(ticketId, location);
      ref.invalidateSelf();
      Utils.debLog("Checked in to ticket: $ticketId at $location");
    } catch (e) {
      Utils.debLog("Error checking in: $e");
      rethrow;
    }
  }

  Future<void> checkOutFromTicket(String ticketId) async {
    try {
      await _tecService.checkOutFromTicket(ticketId);
      ref.invalidateSelf();
      Utils.debLog("Checked out from ticket: $ticketId");
    } catch (e) {
      Utils.debLog("Error checking out: $e");
      rethrow;
    }
  }

  // Mock data for development - replace with actual API calls
  TechnicianDashboardData _getMockDashboardData() {
    return TechnicianDashboardData(
      stats: TechnicianStats(
        totalAssignedTickets: 8,
        openTickets: 3,
        inProgressTickets: 2,
        completedTickets: 3,
        totalWorkHours: 42,
        averageResolutionTime: 2.5,
        customerSatisfactionScore: 4,
        isAvailable: true,
      ),
      assignedTickets: [
        AssignedTicket(
          id: '1',
          ticketNumber: 'TKT-001',
          title: 'Treadmill Belt Replacement',
          status: 'in_progress',
          priority: 'high',
          customerName: 'John Smith',
          customerPhone: '+1-555-0123',
          location: '123 Main St, Gym A',
          scheduledDate: DateTime.now().add(const Duration(hours: 2)),
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          issueDescription: 'Treadmill belt is worn out and needs replacement',
          equipmentDetails: 'Life Fitness Treadmill - Model 95T',
        ),
        AssignedTicket(
          id: '2',
          ticketNumber: 'TKT-002',
          title: 'Elliptical Machine Repair',
          status: 'open',
          priority: 'medium',
          customerName: 'Sarah Johnson',
          customerPhone: '+1-555-0456',
          location: '456 Oak Ave, Gym B',
          scheduledDate: DateTime.now().add(Duration(days: 1)),
          createdAt: DateTime.now().subtract(Duration(hours: 6)),
          issueDescription: 'Elliptical machine making grinding noise',
          equipmentDetails: 'Precor Elliptical - Model EFX 835',
        ),
      ],
      recentWorkLogs: [
        WorkLog(
          id: '1',
          ticketId: '1',
          action: 'check_in',
          notes: 'Arrived at location and started assessment',
          timestamp: DateTime.now().subtract(const Duration(hours: 1)),
          location: '123 Main St, Gym A',
          durationMinutes: 30,
        ),
        WorkLog(
          id: '2',
          ticketId: '1',
          action: 'start_work',
          notes: 'Began disassembling treadmill to access belt',
          timestamp: DateTime.now().subtract(Duration(minutes: 45)),
          location: '123 Main St, Gym A',
          durationMinutes: 45,
        ),
      ],
      upcomingSchedules: [
        UpcomingSchedule(
          id: '1',
          ticketNumber: 'TKT-003',
          customerName: 'Mike Wilson',
          location: '789 Pine St, Gym C',
          scheduledTime: DateTime.now().add(const Duration(days: 2)),
          priority: 'low',
          notes: 'Regular maintenance check',
        ),
      ],
      performanceMetrics: const [
        PerformanceMetric(
          metricName: 'Response Time',
          value: 2.3,
          unit: 'hours',
          trend: 'up',
          previousValue: 2.8,
        ),
        PerformanceMetric(
          metricName: 'Resolution Rate',
          value: 94.5,
          unit: '%',
          trend: 'stable',
          previousValue: 94.2,
        ),
        PerformanceMetric(
          metricName: 'Customer Rating',
          value: 4.8,
          unit: 'stars',
          trend: 'up',
          previousValue: 4.6,
        ),
      ],
    );
  }
}
