import 'package:eldabbos_task/presentation/bloc/follow_up_bloc.dart';
import 'package:eldabbos_task/presentation/bloc/follow_up_state.dart';
import 'package:eldabbos_task/presentation/widgets/empty_state.dart';
import 'package:eldabbos_task/presentation/widgets/follow_up_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FollowUpList extends StatelessWidget {
  const FollowUpList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FollowUpBloc, FollowUpState>(
      builder: (context, state) {
        if (state.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.filtered.isEmpty) {
          return const EmptyStateWidget();
        }
        return ListView.builder(
          itemCount: state.filtered.length,
          itemBuilder: (_, i) => FollowUpCard(followUp: state.filtered[i]),
        );
      },
    );
  }
}
