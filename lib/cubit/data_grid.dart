import 'package:data_grid_app/cubit/data_grid_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class DataGrid extends StatelessWidget {
  const DataGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DataGridCubit()..getDataGridData(),
      child: BlocBuilder<DataGridCubit, DataGridState>(
        builder: (context, state) {
          final cubit = context.watch<DataGridCubit>();

          if (state is DataGridLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is DataGridSuccess && cubit.result.isNotEmpty) {
            return Scaffold(
              body: Column(
                children: [
                  Expanded(
                    child: SfDataGrid(
                      source: DataGridDummy(result: cubit.result),
                      columns: cubit.result.first.keys
                          .map((e) => GridColumn(
                        columnName: e,
                        label: Container(
                          padding: const EdgeInsets.all(8),
                          alignment: Alignment.centerLeft,
                          child: Text(e),
                        ),
                      ))
                          .toList(),
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is DataGridErrors) {
            return const Center(child: Text("Error loading data"));
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
late List<DataGridRow> employees;

class DataGridDummy extends DataGridSource {
  DataGridDummy({required List<Map<String, dynamic>> result}) {
    employees = result
        .map<DataGridRow>(
          (employees) => DataGridRow(
            cells: employees.entries
                .map((e) => DataGridCell(columnName: e.key, value: e.value))
                .toList(),
          ),
        )
        .toList();
  }

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    return DataGridRowAdapter(
      cells: row.getCells().map<Widget>((cell) {
        return Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.all(8.0),
          child: Text(cell.value.toString()),
        );
      }).toList(),
    );
  }
}
