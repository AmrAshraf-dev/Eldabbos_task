import 'package:eldabbos_task/data/datasources/follow_up_fake_service.dart';
import 'package:eldabbos_task/data/models/follow_up_model.dart.dart';
import 'package:eldabbos_task/domain/repositories/follow_up_repository.dart';

class FollowUpRepositoryImpl implements FollowUpRepository {
  final FollowUpFakeService service;

  FollowUpRepositoryImpl(this.service);

  @override
  List<FollowUp> getFollowUps() => service.fetchFollowUps();
}
