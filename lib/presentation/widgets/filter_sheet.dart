import 'package:eldabbos_task/core/enums.dart';
import 'package:eldabbos_task/presentation/bloc/follow_up_bloc.dart';
import 'package:eldabbos_task/presentation/bloc/follow_up_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FilterSheet extends StatelessWidget {
  const FilterSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),
          const Text('Filter by Status',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.all_inbox),
            title: const Text('All'),
            onTap: () {
              context.read<FollowUpBloc>().add(FilterFollowUps(null));
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.check_circle, color: Colors.green),
            title: const Text('Completed'),
            onTap: () {
              context
                  .read<FollowUpBloc>()
                  .add(FilterFollowUps(FollowUpStatus.completed));
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.schedule, color: Colors.orange),
            title: const Text('Scheduled'),
            onTap: () {
              context
                  .read<FollowUpBloc>()
                  .add(FilterFollowUps(FollowUpStatus.scheduled));
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.remove_circle_outline, color: Colors.red),
            title: const Text('No Status'),
            onTap: () {
              context
                  .read<FollowUpBloc>()
                  .add(FilterFollowUps(FollowUpStatus.none));
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
