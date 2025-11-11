import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../api/api_service.dart';

part 'data_grid_state.dart';

class DataGridCubit extends Cubit<DataGridState> {
  DataGridCubit() : super(DataGridInitial(

  )) {
    // TODO: implement DataGridCubit
    getDataGridData();  }
  ApiService dio = ApiService();

  List<Map<String, dynamic>> result = [];

  Future<List<Map<String,dynamic>>> getDataGridData() async {
    emit(DataGridLoading());
    try {
      emit(DataGridSuccess());
      print("suce $state");

      final response = await dio.get(endPoint: "/users");
      print(response.toString());

      result = List<Map<String,dynamic>>.from(response);

    } on Exception catch (e) {
      emit(DataGridErrors());
      print(e.toString());
    }
    return [];

  }
}
