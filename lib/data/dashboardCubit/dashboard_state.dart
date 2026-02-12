part of 'dashboard_cubit.dart';

class DashboardState {
  final int selectedIndex;

  DashboardState({
    required this.selectedIndex,
  });

  DashboardState copyWith({
    int? selectedIndex,
    bool? isLoading,
    String? message,
  }) {
    return DashboardState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
    );
  }
}
