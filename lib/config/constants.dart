import '../features/auth/models/profile.dart';

class AppConstants {
  // App Information
  static const String appName = 'Gym Management';
  static const String appVersion = '1.0.0';

  // Ticket Statuses
  static const String statusOpen = 'open';
  static const String statusAssigned = 'assigned';
  static const String statusInProgress = 'in_progress';
  static const String statusCompleted = 'completed';
  static const String statusCancelled = 'cancelled';
  static const String statusOnHold = 'on_hold';

  // Ticket Priorities
  static const String priorityLow = 'low';
  static const String priorityMedium = 'medium';
  static const String priorityHigh = 'high';
  static const String priorityUrgent = 'urgent';
  static const String priorityCritical = 'critical';

  // User Roles - Using enums from Profile model
  static const UserRole roleAdmin = UserRole.admin;
  static const UserRole roleTechnician = UserRole.technician;
  static const UserRole roleCustomer = UserRole.customer;

  // User Statuses - Using enums from Profile model
  static const UserStatus statusActive = UserStatus.active;
  static const UserStatus statusInactive = UserStatus.inactive;
  static const UserStatus statusSuspended = UserStatus.suspended;
  static const UserStatus statusPending = UserStatus.pending;

  // Work Log Actions
  static const String actionCheckIn = 'check_in';
  static const String actionCheckOut = 'check_out';
  static const String actionStartWork = 'start_work';
  static const String actionPauseWork = 'pause_work';
  static const String actionResumeWork = 'resume_work';
  static const String actionCompleteWork = 'complete_work';
  static const String actionAddNote = 'add_note';

  // Notification Types
  static const String notificationTicketAssigned = 'ticket_assigned';
  static const String notificationTicketUpdated = 'ticket_updated';
  static const String notificationTicketCompleted = 'ticket_completed';
  static const String notificationWorkStarted = 'work_started';
  static const String notificationWorkCompleted = 'work_completed';
  static const String notificationSystemAlert = 'system_alert';
  static const String notificationReminder = 'reminder';

  // Validation Rules
  static const int minPasswordLength = 8;
  static const int maxTicketDescriptionLength = 2000;
  static const int maxNoteLength = 2000;
  static const int maxCompanyNameLength = 255;
  static const int maxAddressLength = 1000;

  // Time Constants
  static const int defaultSessionTimeout = 30; // minutes
  static const int autoLogoutDelay = 5; // minutes
  static const int refreshTokenThreshold = 5; // minutes

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Cache Duration
  static const Duration cacheDuration = Duration(minutes: 15);
  static const Duration userDataCacheDuration = Duration(hours: 1);

  // Error Messages
  static const String genericErrorMessage =
      'Something went wrong. Please try again.';
  static const String networkErrorMessage =
      'Network error. Please check your connection.';
  static const String unauthorizedMessage =
      'You are not authorized to perform this action.';
  static const String notFoundMessage = 'The requested resource was not found.';

  // Success Messages
  static const String ticketCreatedMessage =
      'Service ticket created successfully.';
  static const String ticketUpdatedMessage =
      'Service ticket updated successfully.';
  static const String technicianAssignedMessage =
      'Technician assigned successfully.';
  static const String workCompletedMessage = 'Work completed successfully.';

  // File Upload
  static const int maxFileCount = 10;
  static const int maxImageDimension = 4096; // pixels

  // Date Formats
  static const String dateFormat = 'MMM dd, yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'MMM dd, yyyy HH:mm';
  static const String apiDateFormat = 'yyyy-MM-dd';
  static const String apiDateTimeFormat = 'yyyy-MM-ddTHH:mm:ss.SSSZ';
  static const String password = 'Emp786786';
}
