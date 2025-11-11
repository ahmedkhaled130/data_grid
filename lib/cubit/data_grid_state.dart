part of 'data_grid_cubit.dart';

@immutable
sealed class DataGridState {}

final class DataGridInitial extends DataGridState {}
final class DataGridLoading extends DataGridState {}
final class DataGridSuccess extends DataGridState {}
final class DataGridErrors extends DataGridState {}
