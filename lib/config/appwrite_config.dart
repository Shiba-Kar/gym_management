class AppwriteConfig {
  // Project Configuration
  static const String projectId = '693ead8c863c4f16ac8f';
  static const String projectName = 'Equipment Management System';

  // Database Configuration
  static const String databaseId = '689e339500081bcd7a32';
  static const String databaseName = 'DEVELOPMENT';

  // Collection IDs
  static const String profileCollectionId = 'profile';
  static const String serviceTicketsCollectionId = 'service_tickets';
  static const String notificationsCollectionId = 'notifications';

  // Storage Bucket IDs (to be created)
  static const String mediaBucketId = 'media_bucket';

  // Function IDs (to be created)
  static const String notificationFunctionId = 'send_notification';
  static const String ticketAssignmentFunctionId = 'assign_ticket';

  // API Endpoints (replace with your Appwrite instance URL)
  static const String endpoint = 'https://api.karsmiths.com/v1';
  static const String tracesEndpoint =
      'https://otel.signoz.karsmiths.com/v1/traces';

  // Auth Configuration
  static const int sessionDuration = 31536000; // 1 year in seconds
  static const int sessionsLimit = 10;

  // File Upload Limits
  static const int maxImageSize = 10 * 1024 * 1024; // 10MB
  static const int maxVideoSize = 100 * 1024 * 1024; // 100MB

  // Supported File Types
  static const List<String> supportedImageTypes = [
    'image/jpeg',
    'image/png',
    'image/gif',
    'image/webp',
  ];

  static const List<String> supportedVideoTypes = [
    'video/mp4',
    'video/avi',
    'video/mov',
    'video/wmv',
  ];
}
