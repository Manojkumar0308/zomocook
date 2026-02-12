import 'model/city_model.dart';

abstract class CityListState {}

class CityListInitial extends CityListState {}

class CityListLoading extends CityListState {}

class CityListLoaded extends CityListState {
  final List<CityModel> cities;
  final bool isLoadingMore;

  CityListLoaded({required this.cities, this.isLoadingMore = false});
}

class CityListError extends CityListState {
  final String message;
  CityListError(this.message);
}
