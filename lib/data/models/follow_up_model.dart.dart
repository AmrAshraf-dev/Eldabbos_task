import 'package:eldabbos_task/core/enums.dart';

class FollowUp {
  final String? id;
  final String? title;
  final String? description;
  final FollowUpType? type;
  final FollowUpStatus? status;
  final String? customerName;

  FollowUp({
    this.id,
    this.title,
    this.description,
    this.type,
    this.status,
    this.customerName,
  });
}
