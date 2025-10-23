// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminStats _$AdminStatsFromJson(Map<String, dynamic> json) => _AdminStats(
  totalTickets: (json['total_tickets'] as num?)?.toInt() ?? 0,
  openTickets: (json['open_tickets'] as num?)?.toInt() ?? 0,
  completedTickets: (json['completed_tickets'] as num?)?.toInt() ?? 0,
  totalCustomers: (json['total_customers'] as num?)?.toInt() ?? 0,
  totalTechnicians: (json['total_technicians'] as num?)?.toInt() ?? 0,
  totalRevenue: (json['total_revenue'] as num?)?.toDouble() ?? 0.0,
  monthlyRevenue: (json['monthly_revenue'] as num?)?.toDouble() ?? 0.0,
  activeSessions: (json['active_sessions'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$AdminStatsToJson(_AdminStats instance) =>
    <String, dynamic>{
      'total_tickets': instance.totalTickets,
      'open_tickets': instance.openTickets,
      'completed_tickets': instance.completedTickets,
      'total_customers': instance.totalCustomers,
      'total_technicians': instance.totalTechnicians,
      'total_revenue': instance.totalRevenue,
      'monthly_revenue': instance.monthlyRevenue,
      'active_sessions': instance.activeSessions,
    };
