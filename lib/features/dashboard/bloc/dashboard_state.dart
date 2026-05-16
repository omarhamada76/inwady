part of 'dashboard_bloc.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();
  
  @override
  List<Object> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final String userName;
  final double currentWeight;
  final double targetWeight;
  final double startWeight;
  final int streakDays;
  final int nextDoseDays;

  const DashboardLoaded({
    required this.userName,
    required this.currentWeight,
    required this.targetWeight,
    required this.startWeight,
    required this.streakDays,
    required this.nextDoseDays,
  });

  double get totalLost => startWeight - currentWeight;
  double get progressPercentage => (startWeight - currentWeight) / (startWeight - targetWeight);

  @override
  List<Object> get props => [userName, currentWeight, targetWeight, startWeight, streakDays, nextDoseDays];
}
