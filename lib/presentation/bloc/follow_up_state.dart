import 'package:eldabbos_task/data/models/follow_up_model.dart.dart';

class FollowUpState {
  final List<FollowUp> all;
  final List<FollowUp> filtered;
  final bool loading;

  FollowUpState(
      {required this.all, required this.filtered, this.loading = false});

  factory FollowUpState.initial() =>
      FollowUpState(all: [], filtered: [], loading: true);
}
