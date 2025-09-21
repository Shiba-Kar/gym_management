import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../auth/models/profile.dart';

part 'customer_ticket.freezed.dart';
part 'customer_ticket.g.dart';

enum TicketStatus {
  @JsonValue('open')
  open,
  @JsonValue('assigned')
  assigned,
  @JsonValue('in_progress')
  in_progress,
  @JsonValue('completed')
  completed,
  @JsonValue('cancelled')
  cancelled,
  @JsonValue('on_hold')
  on_hold,
}

enum TicketPriority {
  @JsonValue('low')
  low,
  @JsonValue('medium')
  medium,
  @JsonValue('high')
  high,
  @JsonValue('urgent')
  urgent,
  @JsonValue('critical')
  critical,
}

@freezed
abstract class CustomerTicket with _$CustomerTicket {
  const factory CustomerTicket({
    @JsonKey(name: '\$id') required String id,
    @JsonKey(name: 'ticket_number') required String ticketNumber,
    @JsonKey(name: 'customer_id') required String customerId,
    @JsonKey(includeFromJson: false, includeToJson: false) Profile? profile,
    @JsonKey(name: 'assigned_technician_id') String? assignedTechnicianId,
    @JsonKey(includeFromJson: false, includeToJson: false)
    Profile? technicianProfile,
    @JsonKey(name: 'assigned_by_admin_id') String? assignedByAdminId,
    @JsonKey(name: 'status') required TicketStatus status,
    @JsonKey(name: 'priority') required TicketPriority priority,
    @JsonKey(name: 'issue_description') required String issueDescription,
    @JsonKey(name: 'location') required String location,
    @JsonKey(name: 'scheduled_date') DateTime? scheduledDate,
    @JsonKey(name: '\$createdAt') required DateTime createdAt,
    @JsonKey(name: '\$updatedAt') required DateTime updatedAt,
    @JsonKey(name: 'media') required List<String> media,
    @JsonKey(includeFromJson: false, includeToJson: false)
    List<Uint8List>? images,
  }) = _CustomerTicket;

  factory CustomerTicket.fromJson(Map<String, dynamic> json) =>
      _$CustomerTicketFromJson(json);
}
