import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'onboarding_event.dart';
part 'onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc() : super(const OnboardingState()) {
    on<NextPageEvent>((event, emit) {
      if (state.currentPage < 2) {
        emit(state.copyWith(currentPage: state.currentPage + 1));
      } else {
        emit(state.copyWith(isCompleted: true));
      }
    });

    on<PreviousPageEvent>((event, emit) {
      if (state.currentPage > 0) {
        emit(state.copyWith(currentPage: state.currentPage - 1));
      }
    });

    on<MedicationSelectedEvent>((event, emit) {
      emit(state.copyWith(selectedMedication: event.medication));
    });

    on<GoalSetEvent>((event, emit) {
      emit(state.copyWith(
        currentWeight: event.currentWeight,
        targetWeight: event.targetWeight,
      ));
    });
  }
}
