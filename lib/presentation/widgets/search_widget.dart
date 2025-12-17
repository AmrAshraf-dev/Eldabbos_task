import 'package:eldabbos_task/presentation/bloc/follow_up_bloc.dart';
import 'package:eldabbos_task/presentation/bloc/follow_up_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search follow-ups...',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        ),
        onChanged: (v) => context.read<FollowUpBloc>().add(SearchFollowUps(v)),
      ),
    );
  }
}
