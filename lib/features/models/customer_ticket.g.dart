// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_ticket.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CustomerTicket _$CustomerTicketFromJson(Map<String, dynamic> json) =>
    _CustomerTicket(
      id: json[r'$id'] as String,
      ticketNumber: json['ticket_number'] as String,
      equipmentId: json['equipment_id'] as String?,
      customerId: json['customer_id'] as String,
      assignedTechnicianId: json['assigned_technician_id'] as String?,
      assignedByAdminId: json['assigned_by_admin_id'] as String?,
      status: $enumDecode(_$TicketStatusEnumMap, json['status']),
      priority: $enumDecode(_$TicketPriorityEnumMap, json['priority']),
      issueDescription: json['issue_description'] as String,
      location: json['location'] as String,
      scheduledDate: json['scheduled_date'] == null
          ? null
          : DateTime.parse(json['scheduled_date'] as String),
      createdAt: DateTime.parse(json[r'$createdAt'] as String),
      updatedAt: DateTime.parse(json[r'$updatedAt'] as String),
      media: (json['media'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$CustomerTicketToJson(_CustomerTicket instance) =>
    <String, dynamic>{
      r'$id': instance.id,
      'ticket_number': instance.ticketNumber,
      'equipment_id': ?instance.equipmentId,
      'customer_id': instance.customerId,
      'assigned_technician_id': ?instance.assignedTechnicianId,
      'assigned_by_admin_id': ?instance.assignedByAdminId,
      'status': _$TicketStatusEnumMap[instance.status]!,
      'priority': _$TicketPriorityEnumMap[instance.priority]!,
      'issue_description': instance.issueDescription,
      'location': instance.location,
      'scheduled_date': ?instance.scheduledDate?.toIso8601String(),
      r'$createdAt': instance.createdAt.toIso8601String(),
      r'$updatedAt': instance.updatedAt.toIso8601String(),
      'media': instance.media,
    };

const _$TicketStatusEnumMap = {
  TicketStatus.open: 'open',
  TicketStatus.assigned: 'assigned',
  TicketStatus.in_progress: 'in_progress',
  TicketStatus.completed: 'completed',
  TicketStatus.cancelled: 'cancelled',
  TicketStatus.on_hold: 'on_hold',
};

const _$TicketPriorityEnumMap = {
  TicketPriority.low: 'low',
  TicketPriority.medium: 'medium',
  TicketPriority.high: 'high',
  TicketPriority.urgent: 'urgent',
  TicketPriority.critical: 'critical',
};
