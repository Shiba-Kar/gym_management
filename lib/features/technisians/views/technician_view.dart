import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../auth/models/profile.dart';
import '../../auth/providers/auth_provider.dart';
import '../../models/customer_ticket.dart';
import '../providers/providers.dart';
import '../widgets/widgets.dart';

class TechnicianView extends ConsumerWidget {
  const TechnicianView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final techTickets = ref.watch(technicianTicketsProvider);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => _showLogoutDialog(context, ref),
            icon: const Icon(Icons.logout),
          ),
          IconButton(
            onPressed: () => context.push('/profile'),
            icon: const Icon(Icons.person),
          ),
        ],
        title: Text(
          'Technician Dashboard',
          style: TextStyle(
            fontSize: context.sp(18),
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
      ),
      body: techTickets.when(
        data: (data) => _buildDashboard(context, ref),
        error: (error, stackTrace) => _buildErrorView(context, error),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }

  Widget _buildDashboard(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(context.r(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildWelcomeSection(context, ref),

          SizedBox(height: context.r(24)),
          _buildMainContent(context, ref),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection(BuildContext context, WidgetRef ref) {
    final technician = ref.watch(authProvider);
    final technicianP = ref.read(authProvider.notifier);
    final isOnline = technician.value?.profile?.status == UserStatus.AVAILABLE;
    return Card(
      child: Padding(
        padding: EdgeInsets.all(context.r(20)),
        child: Row(
          children: [
            CircleAvatar(
              radius: context.r(30),
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Icon(
                Icons.person,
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
                    'Welcome back, ${technician.value?.name}!',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: context.sp(20),
                    ),
                  ),
                  SizedBox(height: context.r(8)),
                  Row(
                    children: [
                      Icon(
                        isOnline ? Icons.circle : Icons.circle_outlined,
                        size: context.r(12),
                        color: isOnline
                            ? Colors.green
                            : Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                      SizedBox(width: context.r(6)),
                      Text(
                        isOnline ? 'Online' : 'Offline',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isOnline
                              ? Colors.green
                              : Theme.of(context).colorScheme.onSurfaceVariant,
                          fontSize: context.sp(14),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            OnlineStatusSlideButton(
              isOnline: isOnline,
              onChanged: (v) {
                technicianP.updateUserStatus(
                  v ? UserStatus.AVAILABLE : UserStatus.OFFLINE,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainContent(BuildContext context, WidgetRef ref) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.of(context).size.width;

        if (screenWidth > 1200) {
          // Desktop layout
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    AssignedTicketsCard(
                      onTicketTap: (t) => _showTicketDetails(context, ref, t),
                    ),
                    SizedBox(height: context.r(24)),
                  ],
                ),
              ),
              SizedBox(width: context.r(24)),
              Expanded(
                flex: 1,
                child: Column(children: [SizedBox(height: context.r(24))]),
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
                    AssignedTicketsCard(
                      onTicketTap: (t) => _showTicketDetails(context, ref, t),
                    ),
                    SizedBox(height: context.r(24)),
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
              AssignedTicketsCard(
                onTicketTap: (t) => _showTicketDetails(context, ref, t),
              ),

              SizedBox(height: context.r(24)),
            ],
          );
        }
      },
    );
  }

  Widget _buildErrorView(BuildContext context, Object error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: context.r(64),
            color: Theme.of(context).colorScheme.error,
          ),
          SizedBox(height: context.r(16)),
          Text(
            'Something went wrong',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Theme.of(context).colorScheme.error,
            ),
          ),
          SizedBox(height: context.r(8)),
          Text(
            error.toString(),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, WidgetRef ref) {
    showDialog<bool?>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => context.pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              context.pop(true);
              ref.read(authProvider.notifier).logout();
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _showTicketDetails(
    BuildContext context,
    WidgetRef ref,
    CustomerTicket ticket,
  ) {
    // Show ticket details dialog or navigate to ticket detail page
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Ticket: ${ticket.ticketNumber}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Title: ${ticket.issueDescription}'),
            Text('Customer: ${ticket.profile?.name}'),
            Text('Location: ${ticket.location}'),
            Text('Status: ${ticket.status}'),
            Text('Priority: ${ticket.priority}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
