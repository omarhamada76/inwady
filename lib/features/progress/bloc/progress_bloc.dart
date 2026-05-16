import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'progress_event.dart';
part 'progress_state.dart';

class ProgressBloc extends Bloc<ProgressEvent, ProgressState> {
  ProgressBloc() : super(ProgressInitial()) {
    on<LoadProgressEvent>((event, emit) {
      // Mock data for progress
      final weights = [
        WeightData(DateTime.now().subtract(const Duration(days: 30)), 90.0),
        WeightData(DateTime.now().subtract(const Duration(days: 25)), 89.2),
        WeightData(DateTime.now().subtract(const Duration(days: 20)), 87.5),
        WeightData(DateTime.now().subtract(const Duration(days: 15)), 88.0), // A small fluctuation
        WeightData(DateTime.now().subtract(const Duration(days: 10)), 86.2),
        WeightData(DateTime.now().subtract(const Duration(days: 5)), 84.5),
        WeightData(DateTime.now(), 82.5),
      ];
      
      emit(ProgressLoaded(weights: weights));
    });
  }
}

class WeightData {
  final DateTime date;
  final double weight;
  WeightData(this.date, this.weight);
}
