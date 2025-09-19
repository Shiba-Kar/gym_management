// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TicketBody _$TicketBodyFromJson(Map<String, dynamic> json) => _TicketBody(
  ticketNumber: json['ticket_number'] as String?,
  priority: $enumDecode(_$TicketPriorityEnumMap, json['priority']),
  status: $enumDecode(_$TicketStatusEnumMap, json['status']),
  customerId: json['customer_id'] as String,
  issueDescription: json['issue_description'] as String,
  location: json['location'] as String,
  scheduledDate: json['scheduled_date'] == null
      ? null
      : DateTime.parse(json['scheduled_date'] as String),
);

Map<String, dynamic> _$TicketBodyToJson(_TicketBody instance) =>
    <String, dynamic>{
      'ticket_number': ?instance.ticketNumber,
      'priority': _$TicketPriorityEnumMap[instance.priority]!,
      'status': _$TicketStatusEnumMap[instance.status]!,
      'customer_id': instance.customerId,
      'issue_description': instance.issueDescription,
      'location': instance.location,
      'scheduled_date': ?instance.scheduledDate?.toIso8601String(),
    };

const _$TicketPriorityEnumMap = {
  TicketPriority.low: 'low',
  TicketPriority.medium: 'medium',
  TicketPriority.high: 'high',
  TicketPriority.urgent: 'urgent',
  TicketPriority.critical: 'critical',
};

const _$TicketStatusEnumMap = {
  TicketStatus.open: 'open',
  TicketStatus.assigned: 'assigned',
  TicketStatus.in_progress: 'in_progress',
  TicketStatus.completed: 'completed',
  TicketStatus.cancelled: 'cancelled',
  TicketStatus.on_hold: 'on_hold',
};
