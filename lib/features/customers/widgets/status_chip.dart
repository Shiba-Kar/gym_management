import 'package:flutter/material.dart';
import '../../models/models.dart';

class StatusChip extends StatelessWidget {
  final TicketStatus status;

  const StatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _getStatusColor(status),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_getStatusIcon(status), size: 16, color: Colors.white),
          const SizedBox(width: 4),
          Text(
            _getStatusText(status),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(TicketStatus status) {
    switch (status) {
      case TicketStatus.open:
        return Colors.blue;
      case TicketStatus.assigned:
        return Colors.orange;
      case TicketStatus.in_progress:
        return Colors.purple;
      case TicketStatus.completed:
        return Colors.green;
      case TicketStatus.cancelled:
        return Colors.red;
      case TicketStatus.on_hold:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(TicketStatus status) {
    switch (status) {
      case TicketStatus.open:
        return Icons.new_releases;
      case TicketStatus.assigned:
        return Icons.person_add;
      case TicketStatus.in_progress:
        return Icons.work;
      case TicketStatus.completed:
        return Icons.check_circle;
      case TicketStatus.cancelled:
        return Icons.cancel;
      case TicketStatus.on_hold:
        return Icons.pause;
    }
  }

  String _getStatusText(TicketStatus status) {
    switch (status) {
      case TicketStatus.open:
        return 'OPEN';
      case TicketStatus.assigned:
        return 'ASSIGNED';
      case TicketStatus.in_progress:
        return 'IN PROGRESS';
      case TicketStatus.completed:
        return 'COMPLETED';
      case TicketStatus.cancelled:
        return 'CANCELLED';
      case TicketStatus.on_hold:
        return 'ON HOLD';
    }
  }
}
