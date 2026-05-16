part of 'onboarding_bloc.dart';

abstract class OnboardingEvent extends Equatable {
  const OnboardingEvent();

  @override
  List<Object> get props => [];
}

class NextPageEvent extends OnboardingEvent {}

class PreviousPageEvent extends OnboardingEvent {}

class MedicationSelectedEvent extends OnboardingEvent {
  final String medication;
  const MedicationSelectedEvent(this.medication);

  @override
  List<Object> get props => [medication];
}

class GoalSetEvent extends OnboardingEvent {
  final double currentWeight;
  final double targetWeight;
  const GoalSetEvent(this.currentWeight, this.targetWeight);

  @override
  List<Object> get props => [currentWeight, targetWeight];
}

class CompleteOnboardingEvent extends OnboardingEvent {}
