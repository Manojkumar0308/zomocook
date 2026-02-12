import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import 'city_list_service.dart';
import 'city_list_states.dart';
import 'model/city_model.dart';
import 'model/multi_city_model.dart';

class CityListCubit extends Cubit<CityListState> {
  CityListCubit() : super(CityListInitial());

  int _page = 1;
  bool _isFetching = false;
  bool _hasMore = true;
  List<CityModel> _cities = [];

  /// Initial load / search
  Future<void> fetchCities({
    required BuildContext context,
    required String stateId,
    required String keyword,
    required bool type
  }) async {
    if (_isFetching) return;

    _isFetching = true;
    _page = 1;
    _hasMore = true;
    _cities.clear();

    emit(CityListLoading());

    try {
      final response = await CityListService.fetchCityList(
        context: context,
        stateId: stateId,
        keyword: keyword,
        type: type,
        pageNo: _page,
      );

      _cities = response;
      _hasMore = response.isNotEmpty;
      _page++;

      emit(CityListLoaded(cities: _cities));
    } catch (e) {
      emit(CityListError('Failed to load cities'));
    } finally {
      _isFetching = false;
    }
  }

  /// Pagination
  Future<void> loadMoreCities({
    required BuildContext context,
    required String stateId,
    required String keyword,
    required bool type
  }) async {
    if (_isFetching || !_hasMore) return;

    _isFetching = true;
    emit(CityListLoaded(cities: _cities, isLoadingMore: true));

    try {
      final response = await CityListService.fetchCityList(
        context: context,
        stateId: stateId,
        keyword: keyword,
        type: type,
        pageNo: _page,
      );

      if (response.isEmpty) {
        _hasMore = false;
      } else {
        _cities.addAll(response);
        _page++;
      }

      emit(CityListLoaded(cities: _cities));
    } catch (e) {
      emit(CityListError('Failed to load cities'));
    } finally {
      _isFetching = false;
    }
  }
}
class CityMultiCubit extends Cubit<List<CityModel>> {
  CityMultiCubit() : super([]);

  void toggle(CityModel city) {
    if (isSelected(city.id ?? 0)) {
      removeById(city.id ?? 0);
    } else {
      add(city);
    }
  }

  void add(CityModel city) {
    if (!isSelected(city.id ?? 0)) {
      emit([...state, city]);
    }
  }

  void removeById(int id) {
    emit(state.where((e) => e.id != id).toList());
  }

  bool isSelected(int id) {
    return state.any((e) => e.id == id);
  }

  void clear() => emit([]);
}
