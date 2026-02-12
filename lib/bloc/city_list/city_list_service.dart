import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../login/login_cubit.dart';
import 'model/city_model.dart';

class CityListService {
  static final ApiServiceDio _api = ApiServiceDio();

  static Future<List<CityModel>> fetchCityList({
    required BuildContext context,
    required String stateId,
    required String keyword,
    required bool type,
    int pageNo = 1,
    int perPageRecord = 10,
  }) async {
    final token = context.read<LoginCubit>().bearerToken;
    final url = ApiEndpoints.baseUrl + ApiEndpoints.cityList;
final body={
  "type":type,
    "state_id": stateId,
    "keyword": keyword,
    "page_no": pageNo.toString(),
    "per_page_record": perPageRecord.toString(),

    };
    final response = await _api.post(
      url,
      context,
      headers: {'Authorization': 'Bearer $token'},
      body: body
    );
print('body $body');
print(response);
    if (response != null && response['status'] == true) {
      final List list = response['data'];
      return list.map((e) => CityModel.fromJson(e)).toList();
    }

    return [];
  }
}
