import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_stats.freezed.dart';
part 'admin_stats.g.dart';

@freezed
abstract class AdminStats with _$AdminStats {
  const factory AdminStats({
    @JsonKey(name: 'total_tickets') @Default(0) int totalTickets,
    @JsonKey(name: 'open_tickets') @Default(0) int openTickets,
    @JsonKey(name: 'completed_tickets') @Default(0) int completedTickets,
    @JsonKey(name: 'total_customers') @Default(0) int totalCustomers,
    @JsonKey(name: 'total_technicians') @Default(0) int totalTechnicians,
    @JsonKey(name: 'total_revenue') @Default(0.0) double totalRevenue,
    @JsonKey(name: 'monthly_revenue') @Default(0.0) double monthlyRevenue,
    @JsonKey(name: 'active_sessions') @Default(0) int activeSessions,
  }) = _AdminStats;

  factory AdminStats.fromJson(Map<String, dynamic> json) =>
      _$AdminStatsFromJson(json);
}
