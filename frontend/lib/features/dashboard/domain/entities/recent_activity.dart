import 'package:dart_mappable/dart_mappable.dart';

import '../../../transactions/domain/entities/transaction.dart';

part 'recent_activity.mapper.dart';

@MappableClass()
class RecentActivity with RecentActivityMappable {
  final String productName;
  final TransactionType type;
  final String quantity;
  final String userName;
  final String timeAgo;

  RecentActivity({
    required this.productName,
    required this.type,
    required this.quantity,
    required this.userName,
    required this.timeAgo,
  });
}
