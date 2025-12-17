import 'package:eldabbos_task/core/enums.dart';

abstract class FollowUpEvent {}

class LoadFollowUps extends FollowUpEvent {}

class SearchFollowUps extends FollowUpEvent {
  final String query;
  SearchFollowUps(this.query);
}

class FilterFollowUps extends FollowUpEvent {
  final FollowUpStatus? status;
  FilterFollowUps(this.status);
}
