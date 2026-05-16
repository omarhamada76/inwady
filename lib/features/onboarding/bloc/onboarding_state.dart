part of 'onboarding_bloc.dart';

class OnboardingState extends Equatable {
  final int currentPage;
  final String selectedMedication;
  final double currentWeight;
  final double targetWeight;
  final bool isCompleted;

  const OnboardingState({
    this.currentPage = 0,
    this.selectedMedication = '',
    this.currentWeight = 0,
    this.targetWeight = 0,
    this.isCompleted = false,
  });

  OnboardingState copyWith({
    int? currentPage,
    String? selectedMedication,
    double? currentWeight,
    double? targetWeight,
    bool? isCompleted,
  }) {
    return OnboardingState(
      currentPage: currentPage ?? this.currentPage,
      selectedMedication: selectedMedication ?? this.selectedMedication,
      currentWeight: currentWeight ?? this.currentWeight,
      targetWeight: targetWeight ?? this.targetWeight,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  List<Object> get props => [currentPage, selectedMedication, currentWeight, targetWeight, isCompleted];
}
