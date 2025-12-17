import 'package:eldabbos_task/core/enums.dart';
import 'package:eldabbos_task/data/models/follow_up_model.dart.dart';

class FollowUpFakeService {
  List<FollowUp> fetchFollowUps() {
    return [
      FollowUp(
        id: '1',
        title: 'Call Client',
        description: 'Discuss contract details',
        type: FollowUpType.call,
        status: FollowUpStatus.completed,
        customerName: 'Ahmed',
      ),
      FollowUp(
        id: '2',
        title: 'Office Meeting',
        description: 'Quarter planning',
        type: FollowUpType.meeting,
        status: FollowUpStatus.scheduled,
      ),
      FollowUp(
        id: '3',
        title: 'Interview visit',
        description: 'Discuss job role',
        type: FollowUpType.visit,
        status: FollowUpStatus.none,
      ),
    ];
  }
}
