import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import 'model/state_model.dart';
import 'state_list_states.dart';
import 'state_service.dart';

class StateListCubit extends Cubit<StateListState> {
  StateListCubit() : super(StateListInitial());

  int _page = 1;
  bool _isFetching = false;
  bool _hasMore = true;
  List<StateModel> _states = [];

  Future<void> fetchStates({
    required BuildContext context,
    required String keyword,
    bool loadMore = false,
  }) async {
    if (_isFetching || (!_hasMore && loadMore)) return;

    _isFetching = true;

    if (!loadMore) {
      _page = 1;
      _hasMore = true;
      _states.clear();
      emit(StateListLoading());
    } else {
      emit(StateListLoaded(states: _states, isLoadingMore: true));
    }

    try {
      final response = await StateListService.fetchStateList(
        context: context,
        keyword: keyword,
        pageNo: _page,
      );

      if (response.isEmpty) {
        _hasMore = false;
      } else {
        _states.addAll(response);
        _page++;
      }

      emit(StateListLoaded(states: _states));
    } catch (e) {
      emit(StateListError('Failed to load states'));
    } finally {
      _isFetching = false;
    }
  }

  Future<void> loadMoreStates({
    required BuildContext context,
    required String keyword,
  }) async {
    if (_isFetching || !_hasMore) return;

    _isFetching = true;
    emit(StateListLoaded(states: _states, isLoadingMore: true));

    try {
      final response = await StateListService.fetchStateList(
        context: context,
        keyword: keyword,
        pageNo: _page,
      );

      if (response.isEmpty) {
        _hasMore = false;
      } else {
        _states.addAll(response);
        _page++;
      }

      emit(StateListLoaded(states: _states, isLoadingMore: false));
    } catch (e) {
      emit(StateListError('Failed to load states'));
    } finally {
      _isFetching = false;
    }
  }
}
