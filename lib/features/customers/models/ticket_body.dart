import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart' show XFile;

import '../../models/models.dart';

part 'ticket_body.freezed.dart';
part 'ticket_body.g.dart';

@freezed
abstract class TicketBody with _$TicketBody {
  const factory TicketBody({
    @JsonKey(name: 'ticket_number') String? ticketNumber,
    @JsonKey(name: 'priority') required TicketPriority priority,
    @JsonKey(name: 'status') required TicketStatus status,
    @JsonKey(name: 'customer_id') required String customerId,
    @JsonKey(name: 'issue_description') required String issueDescription,
    @JsonKey(name: 'location') required String location,
    @JsonKey(name: 'scheduled_date') DateTime? scheduledDate,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default([])
    List<XFile> media,
  }) = _TicketBody;

  factory TicketBody.fromJson(Map<String, dynamic> json) =>
      _$TicketBodyFromJson(json);
}
