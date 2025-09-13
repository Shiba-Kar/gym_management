# Admin Dashboard

A comprehensive admin dashboard for the Gym Management System built with Flutter and following the project's architecture patterns.

## Features

### 📊 Dashboard Overview
- **Welcome Section**: Personalized greeting with admin avatar and trending indicator
- **Statistics Grid**: Key metrics displayed in responsive cards
  - Total Tickets (with open count)
  - Total Revenue (with monthly breakdown)
  - Customer Count
  - Technician Count (with active sessions)

### 🎫 Recent Tickets Management
- **Ticket List**: Shows recent service tickets with status and priority
- **Status Indicators**: Color-coded status chips (Open, Assigned, In Progress, Completed)
- **Priority Badges**: Visual priority indicators (Low, Medium, High, Urgent, Critical)
- **Customer & Technician Info**: Quick access to ticket details
- **Time Tracking**: Relative timestamps using timeago

### 👨‍🔧 Technician Status Monitoring
- **Real-time Status**: Online/offline indicators with last seen timestamps
- **Workload Tracking**: Active ticket counts per technician
- **Status Management**: Available, Busy, Offline status tracking
- **Quick Actions**: Manage technicians directly from dashboard

### ⚠️ System Alerts
- **Alert Management**: System notifications with severity levels
- **Read/Unread Status**: Visual indicators for unread alerts
- **Severity Classification**: Critical, Error, Warning, Info, Success levels
- **Timestamp Tracking**: When alerts were generated

### 📈 Revenue Analytics
- **Bar Chart Visualization**: Monthly revenue trends
- **Summary Statistics**: Total revenue, ticket counts, and averages
- **Period Comparison**: Month-over-month revenue analysis
- **Interactive Elements**: Hover effects and detailed breakdowns

## Architecture

### 🏗️ Project Structure
```
lib/features/admin/
├── models/
│   ├── admin_dashboard_data.dart      # Data models
│   └── models.dart                    # Barrel export
├── providers/
│   ├── admin_dashboard_provider.dart  # Riverpod state management
│   └── providers.dart                 # Barrel export
├── views/
│   ├── admin_view.dart                # Main dashboard view
│   └── views.dart                     # Barrel export
├── widgets/
│   ├── stat_card.dart                 # Statistics display cards
│   ├── recent_tickets_card.dart       # Recent tickets widget
│   ├── technician_status_card.dart    # Technician status widget
│   ├── system_alerts_card.dart        # System alerts widget
│   ├── revenue_chart_card.dart        # Revenue chart widget
│   └── widgets.dart                   # Barrel export
└── README.md                          # This documentation
```

### 🔄 State Management
- **Riverpod**: Modern state management with code generation
- **AsyncValue**: Proper loading, error, and data states
- **Provider Pattern**: Clean separation of concerns
- **Mock Data**: Ready-to-use sample data for development

### 🎨 UI/UX Design
- **Material 3**: Latest Material Design components
- **Responsive Layout**: Adapts to different screen sizes
- **Color Scheme**: Consistent with app theme
- **Interactive Elements**: Hover effects, animations, and feedback

## Usage

### 🚀 Getting Started
1. **Import the Dashboard**: Add to your navigation/routing
2. **Provider Setup**: Ensure `AdminDashboardNotifier` is available
3. **Data Integration**: Replace mock data with real API calls
4. **Customization**: Modify widgets and layouts as needed

### 📱 Responsive Design
- **Desktop (>1200px)**: Side-by-side layout with larger charts
- **Tablet (800-1200px)**: Optimized grid layout
- **Mobile (<800px)**: Stacked layout for better mobile experience

### 🔧 Customization
- **Theme Integration**: Uses app's color scheme and typography
- **Widget Composition**: Modular design for easy modifications
- **Data Models**: Extensible structure for additional features
- **Navigation**: Built-in navigation hooks for expansion

## Data Models

### 📊 AdminDashboardData
```dart
class AdminDashboardData {
  final DashboardStats stats;
  final List<RecentTicket> recentTickets;
  final List<TechnicianStatus> technicianStatuses;
  final List<SystemAlert> systemAlerts;
  final List<RevenueData> revenueData;
}
```

### 📈 DashboardStats
```dart
class DashboardStats {
  final int totalTickets;
  final int openTickets;
  final int completedTickets;
  final int totalCustomers;
  final int totalTechnicians;
  final double totalRevenue;
  final double monthlyRevenue;
  final int activeSessions;
}
```

### 🎫 RecentTicket
```dart
class RecentTicket {
  final String id;
  final String title;
  final String status;
  final String priority;
  final String customerName;
  final DateTime createdAt;
  final String? technicianName;
}
```

## Future Enhancements

### 🔮 Planned Features
- **Real-time Updates**: WebSocket integration for live data
- **Advanced Filtering**: Date ranges, status filters, search
- **Export Functionality**: PDF reports, CSV data export
- **Notification System**: Push notifications for critical alerts
- **User Management**: Admin user roles and permissions
- **Audit Logging**: Track all admin actions and changes

### 🛠️ Technical Improvements
- **Performance Optimization**: Lazy loading and pagination
- **Caching Strategy**: Intelligent data caching
- **Error Handling**: Comprehensive error boundaries
- **Testing**: Unit and widget tests
- **Accessibility**: Screen reader support and keyboard navigation

## Dependencies

### 📦 Required Packages
- `flutter_riverpod`: State management
- `timeago`: Relative time formatting
- `flutter`: Core Flutter framework

### 🔌 Integration Points
- **Appwrite**: Backend data services
- **Firebase**: Push notifications and analytics
- **Hive**: Local data caching
- **GoRouter**: Navigation and routing

## Contributing

### 📝 Development Guidelines
1. **Follow Architecture**: Use the established feature-based structure
2. **State Management**: Use Riverpod for all state operations
3. **Widget Composition**: Build reusable, composable widgets
4. **Error Handling**: Implement proper error boundaries
5. **Testing**: Write tests for new functionality
6. **Documentation**: Update this README for new features

### 🧪 Testing
```bash
# Run tests for admin feature
flutter test lib/features/admin/

# Run analysis
flutter analyze lib/features/admin/

# Generate code
flutter packages pub run build_runner build
```

## Support

For questions or issues related to the admin dashboard:
1. Check the project's main documentation
2. Review the code examples in this README
3. Consult the Flutter and Riverpod documentation
4. Create an issue in the project repository

---

**Built with ❤️ using Flutter and Riverpod**
