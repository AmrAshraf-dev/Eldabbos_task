import 'package:eldabbos_task/core/enums.dart';
import 'package:eldabbos_task/data/models/follow_up_model.dart.dart';
import 'package:flutter/material.dart';

class FollowUpCard extends StatelessWidget {
  final FollowUp followUp;
  const FollowUpCard({super.key, required this.followUp});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        title: Text(followUp.title ?? ''),
        subtitle: Text(followUp.description ?? ''),
        trailing: Chip(
          label: Text(
            followUp.status?.name ?? '',
            style: const TextStyle(color: Colors.black),
          ),
          backgroundColor: followUp.status == FollowUpStatus.completed
              ? Colors.green.shade100
              : followUp.status == FollowUpStatus.scheduled
                  ? Colors.orange.shade100
                  : Colors.red.shade100,
        ),
      ),
    );
  }
}
