import 'package:dio/dio.dart';

class ApiService {
  Dio dio = Dio(BaseOptions(
    baseUrl: "https://jsonplaceholder.typicode.com",
  ));

  Future<List< dynamic>> get({required String endPoint}) async {
    final response = await dio.get(endPoint);
    return response.data;
  }
}

