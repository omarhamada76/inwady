import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DashboardInitial()) {
    on<LoadDashboardEvent>((event, emit) {
      emit(DashboardLoaded(
        userName: "عمر",
        currentWeight: 77.1, // Resulting in 86% progress (90 - 77.1 = 12.9; 12.9/15 = 0.86)
        targetWeight: 75.0,
        startWeight: 90.0,
        streakDays: 12,
        nextDoseDays: 3,
      ));
    });
  }
}
