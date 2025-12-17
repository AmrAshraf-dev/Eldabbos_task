import 'package:eldabbos_task/presentation/widgets/filter_sheet.dart';
import 'package:eldabbos_task/presentation/widgets/follow_up_list.dart';
import 'package:eldabbos_task/presentation/widgets/search_widget.dart';
import 'package:flutter/material.dart';

class FollowUpView extends StatelessWidget {
  const FollowUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Follow Ups')),
      body: Column(
        children: const [
          SearchBarWidget(),
          Expanded(child: FollowUpList()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFilter(context),
        child: const Icon(Icons.filter_list),
      ),
    );
  }

  void _showFilter(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => FilterSheet(),
    );
  }
}
