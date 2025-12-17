import 'package:eldabbos_task/data/models/follow_up_model.dart.dart';
import 'package:eldabbos_task/domain/repositories/follow_up_repository.dart';

class GetFollowUps {
  final FollowUpRepository repository;

  GetFollowUps(this.repository);

  List<FollowUp> call() => repository.getFollowUps();
}
