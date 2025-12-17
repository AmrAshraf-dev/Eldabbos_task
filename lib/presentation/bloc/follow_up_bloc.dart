import 'dart:async';

import 'package:eldabbos_task/data/datasources/follow_up_fake_service.dart';
import 'package:eldabbos_task/presentation/bloc/follow_up_event.dart';
import 'package:eldabbos_task/presentation/bloc/follow_up_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FollowUpBloc extends Bloc<FollowUpEvent, FollowUpState> {
  final FollowUpFakeService service;

  FollowUpBloc(this.service) : super(FollowUpState.initial()) {
    on<LoadFollowUps>(_onLoad);
    on<SearchFollowUps>(_onSearch);
    on<FilterFollowUps>(_onFilter);
  }

  Future<void> _onLoad(LoadFollowUps event, Emitter emit) async {
    final data = await service.fetchFollowUps();
    emit(FollowUpState(all: data, filtered: data, loading: false));
  }

  void _onSearch(SearchFollowUps event, Emitter emit) {
    final q = event.query.toLowerCase();
    final result = state.all.where((f) {
      return f.title?.toLowerCase().contains(q) ??
          false || (f.customerName?.toLowerCase().contains(q) ?? false);
    }).toList();
    emit(FollowUpState(all: state.all, filtered: result));
  }

  void _onFilter(FilterFollowUps event, Emitter emit) {
    if (event.status == null) {
      emit(FollowUpState(all: state.all, filtered: state.all));
    } else {
      emit(FollowUpState(
        all: state.all,
        filtered: state.all.where((f) => f.status == event.status).toList(),
      ));
    }
  }
}
