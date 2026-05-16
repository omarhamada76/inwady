part of 'progress_bloc.dart';

abstract class ProgressState extends Equatable {
  const ProgressState();
  
  @override
  List<Object> get props => [];
}

class ProgressInitial extends ProgressState {}

class ProgressLoaded extends ProgressState {
  final List<WeightData> weights;

  const ProgressLoaded({required this.weights});

  @override
  List<Object> get props => [weights];
}
