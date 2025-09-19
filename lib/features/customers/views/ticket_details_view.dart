// import 'package:flutter/material.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:timeago/timeago.dart' as timeago;
// import '../models/customer_ticket.dart';
// import '../providers/providers.dart' as providers;
// import '../widgets/priority_chip.dart';
// import '../widgets/status_chip.dart';

// class TicketDetailsView extends HookConsumerWidget {
//   final String ticketId;

//   const TicketDetailsView({super.key, required this.ticketId});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final ticketAsync = ref.watch(providers.ticketDetailsProvider(ticketId));
//     final mediaAsync = ref.watch(
//       providers.ticketMediaProviderProvider(ticketId),
//     );
//     final workLogsAsync = ref.watch(
//       providers.ticketWorkLogsProviderProvider(ticketId),
//     );

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Ticket Details'),
//         backgroundColor: Theme.of(context).colorScheme.primary,
//         foregroundColor: Theme.of(context).colorScheme.onPrimary,
//         actions: [
//           IconButton(onPressed: () {}, icon: const Icon(Icons.refresh)),
//         ],
//       ),
//       body: ticketAsync.when(
//         data: (ticket) => ticket == null
//             ? const Center(child: Text('Ticket not found'))
//             : _buildTicketDetails(
//                 context,
//                 ref,
//                 ticket,
//                 mediaAsync,
//                 workLogsAsync,
//               ),
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (error, stack) => Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Icon(Icons.error, size: 64, color: Colors.red),
//               const SizedBox(height: 16),
//               Text('Error loading ticket: $error'),
//               const SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: () => ref
//                     .read(providers.ticketDetailsProvider(ticketId).notifier)
//                     .refreshTicket(),
//                 child: const Text('Retry'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTicketDetails(
//     BuildContext context,
//     WidgetRef ref,
//     ServiceTicket ticket,
//     AsyncValue<List<TicketMedia>> mediaAsync,
//     AsyncValue<List<WorkLog>> workLogsAsync,
//   ) {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Ticket Header
//           Card(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         'Ticket #${ticket.ticketNumber}',
//                         style: const TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       StatusChip(status: ticket.status),
//                     ],
//                   ),
//                   const SizedBox(height: 16),
//                   Row(
//                     children: [
//                       const Text('Priority: '),
//                       PriorityChip(priority: ticket.priority),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     'Created: ${timeago.format(ticket.createdAt)}',
//                     style: const TextStyle(color: Colors.grey),
//                   ),
//                   if (ticket.updatedAt != ticket.createdAt)
//                     Text(
//                       'Updated: ${timeago.format(ticket.updatedAt)}',
//                       style: const TextStyle(color: Colors.grey),
//                     ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),

//           // Issue Description
//           Card(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Issue Description',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(ticket.issueDescription),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),

//           // Location
//           Card(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Location',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 8),
//                   Row(
//                     children: [
//                       const Icon(Icons.location_on, color: Colors.grey),
//                       const SizedBox(width: 8),
//                       Expanded(child: Text(ticket.location)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),

//           // Scheduled Date
//           if (ticket.scheduledDate != null) ...[
//             Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Scheduled Service',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Row(
//                       children: [
//                         const Icon(Icons.schedule, color: Colors.grey),
//                         const SizedBox(width: 8),
//                         Text(_formatDate(ticket.scheduledDate!)),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 16),
//           ],

//           // Media Attachments
//           Card(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Attachments',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 8),
//                   mediaAsync.when(
//                     data: (media) => media.isEmpty
//                         ? const Text('No attachments')
//                         : Wrap(
//                             spacing: 8,
//                             runSpacing: 8,
//                             children: media
//                                 .map((m) => _buildMediaChip(m))
//                                 .toList(),
//                           ),
//                     loading: () => const CircularProgressIndicator(),
//                     error: (error, stack) =>
//                         Text('Error loading media: $error'),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 16),

//           // Work Logs
//           Card(
//             child: Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Activity Log',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 8),
//                   workLogsAsync.when(
//                     data: (workLogs) => workLogs.isEmpty
//                         ? const Text('No activity yet')
//                         : Column(
//                             children: workLogs
//                                 .map((log) => _buildWorkLogItem(log))
//                                 .toList(),
//                           ),
//                     loading: () => const CircularProgressIndicator(),
//                     error: (error, stack) =>
//                         Text('Error loading work logs: $error'),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildMediaChip(TicketMedia media) {
//     return Chip(
//       avatar: Icon(
//         media.fileType.startsWith('image/') ? Icons.image : Icons.video_file,
//         size: 16,
//       ),
//       label: Text(media.fileType.split('/').last),
//     );
//   }

//   Widget _buildWorkLogItem(WorkLog log) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: 8,
//             height: 8,
//             decoration: const BoxDecoration(
//               shape: BoxShape.circle,
//               color: Colors.blue,
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   _formatAction(log.action),
//                   style: const TextStyle(fontWeight: FontWeight.bold),
//                 ),
//                 if (log.notes != null) ...[
//                   const SizedBox(height: 4),
//                   Text(log.notes!, style: const TextStyle(color: Colors.grey)),
//                 ],
//                 const SizedBox(height: 4),
//                 Text(
//                   timeago.format(log.createdAt),
//                   style: const TextStyle(fontSize: 12, color: Colors.grey),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _formatAction(String action) {
//     switch (action) {
//       case 'check_in':
//         return 'Technician checked in';
//       case 'check_out':
//         return 'Technician checked out';
//       case 'start_work':
//         return 'Work started';
//       case 'pause_work':
//         return 'Work paused';
//       case 'resume_work':
//         return 'Work resumed';
//       case 'complete_work':
//         return 'Work completed';
//       case 'add_note':
//         return 'Note added';
//       default:
//         return action.replaceAll('_', ' ').toUpperCase();
//     }
//   }

//   String _formatDate(DateTime date) {
//     return '${date.day}/${date.month}/${date.year} at ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
//   }
// }
