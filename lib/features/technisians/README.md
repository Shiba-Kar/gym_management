# Technician Dashboard

A comprehensive dashboard for technicians in the Gym Management System, built with Flutter and following the project's architecture patterns.

## Features

### 📊 Dashboard Overview
- **Welcome Section**: Personalized greeting with technician avatar and availability status
- **Work Statistics**: Key metrics displayed in responsive cards
  - Total Assigned Tickets
  - In Progress Tickets
  - Completed Tickets
  - Total Work Hours
  - Average Resolution Time
  - Customer Satisfaction Score

### 🎫 Assigned Tickets Management
- **Ticket List**: Shows all tickets assigned to the technician
- **Status Indicators**: Color-coded status chips (Open, Assigned, In Progress, Completed)
- **Priority Badges**: Visual priority indicators (Low, Medium, High, Urgent, Critical)
- **Customer & Location Info**: Quick access to ticket details
- **Scheduling**: Shows scheduled dates and creation timestamps
- **Interactive**: Tap tickets to view detailed information

### 📝 Work Logs
- **Activity Tracking**: Records all work activities and timestamps
- **Action Types**: Check-in, Check-out, Start Work, Pause, Resume, Complete
- **Location Tracking**: Records where work was performed
- **Notes**: Detailed notes for each work action
- **Duration**: Time tracking for work sessions

### 📈 Performance Metrics
- **Response Time**: Average time to respond to tickets
- **Resolution Rate**: Percentage of tickets successfully resolved
- **Customer Rating**: Average customer satisfaction score
- **Trend Indicators**: Visual indicators showing performance trends (up, down, stable)

### ⚡ Quick Actions
- **Add Work Log**: Record new work activities
- **Check In/Out**: Mark arrival and departure from work locations
- **Update Status**: Change ticket statuses
- **Easy Access**: One-tap access to common technician tasks

## Architecture

### 🏗️ Project Structure
```
lib/features/technisians/
├── models/
│   ├── technician_dashboard_data.dart      # Data models for dashboard
│   └── models.dart                         # Barrel export
├── providers/
│   ├── technician_dashboard_provider.dart  # Riverpod state management
│   ├── tec_providers.dart                  # Existing technician providers
│   └── providers.dart                      # Barrel export
├── services/
│   └── tec_service.dart                    # Business logic & API calls
├── views/
│   ├── technician_dashboard_view.dart      # Main dashboard view
│   └── views.dart                          # Barrel export
├── widgets/
│   ├── technician_dashboard_widgets.dart   # Dashboard UI components
│   └── widgets.dart                        # Barrel export
└── technisians.dart                        # Main feature export
```

### 🔧 Key Components

#### Models
- **TechnicianDashboardData**: Main dashboard data container
- **TechnicianStats**: Work statistics and metrics
- **AssignedTicket**: Ticket information assigned to technician
- **WorkLog**: Work activity records
- **UpcomingSchedule**: Future scheduled work
- **PerformanceMetric**: Performance indicators with trends

#### Widgets
- **TechnicianStatsCard**: Overview statistics with availability toggle
- **AssignedTicketsCard**: List of assigned tickets with status indicators
- **WorkLogsCard**: Recent work activity timeline
- **PerformanceMetricsCard**: Performance metrics with trend indicators

#### Provider
- **TechnicianDashboardNotifier**: Manages dashboard state and data
- **Real-time Updates**: Subscribes to ticket and work log changes
- **Mock Data**: Development data for testing and development

### 📱 Responsive Design
- **Desktop Layout**: Multi-column layout with side-by-side cards
- **Tablet Layout**: Optimized for medium screens
- **Mobile Layout**: Single-column stack for small screens
- **ScreenUtil**: Consistent sizing across different devices

## Usage

### Basic Implementation
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_management/features/technisians/technisians.dart';

class MyApp extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return TechnicianDashboardView();
  }
}
```

### Provider Access
```dart
// Watch dashboard data
final dashboardData = ref.watch(technicianDashboardNotifierProvider);

// Update availability
ref.read(technicianDashboardNotifierProvider.notifier)
   .updateAvailability(true);

// Update ticket status
ref.read(technicianDashboardNotifierProvider.notifier)
   .updateTicketStatus('ticket_id', 'in_progress');
```

## Development Notes

### 🔄 State Management
- Uses Riverpod for reactive state management
- AsyncValue for loading, error, and data states
- Real-time updates through Appwrite subscriptions

### 🎨 UI/UX Features
- Material 3 design system
- Consistent color coding for statuses and priorities
- Interactive elements with proper feedback
- Accessibility considerations

### 📊 Data Flow
1. Provider initializes and fetches dashboard data
2. UI watches provider state changes
3. User interactions trigger provider methods
4. Provider updates state and refreshes UI
5. Real-time updates maintain data freshness

### 🚀 Future Enhancements
- **Work Log Forms**: Rich text and media uploads
- **GPS Integration**: Automatic location tracking
- **Push Notifications**: Real-time ticket updates
- **Offline Support**: Local data caching
- **Analytics**: Detailed performance reports
- **Team Collaboration**: Technician-to-technician communication

## Dependencies

- **flutter_riverpod**: State management
- **flutter_screenutil**: Responsive design
- **timeago**: Human-readable timestamps
- **go_router**: Navigation
- **appwrite**: Backend services

## Testing

The dashboard includes comprehensive error handling and loading states:
- **Loading State**: Circular progress indicator
- **Error State**: User-friendly error messages
- **Empty States**: Helpful messages when no data is available
- **Mock Data**: Development data for testing UI components

